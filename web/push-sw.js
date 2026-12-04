// Service worker для push-уведомлений веб-версии (см. web/push.js).
// Показывает уведомление и по нажатию открывает/поднимает приложение.

self.addEventListener('install', function () {
  self.skipWaiting();
});

self.addEventListener('activate', function (event) {
  event.waitUntil(self.clients.claim());
});

function appUrl() {
  // Область этого worker'а — <приложение>/push/, само приложение уровнем выше.
  return new URL('../', self.registration.scope).href;
}

self.addEventListener('push', function (event) {
  var data = {};
  try {
    data = event.data ? event.data.json() : {};
  } catch (e) {
    data = { body: event.data ? event.data.text() : '' };
  }
  var tag = data.requestId ? data.type + '-' + data.requestId : 'fmg-' + Date.now();
  event.waitUntil(Promise.all([
    self.registration.showNotification(data.title || 'FixMyGastro', {
      body: data.body || '',
      icon: new URL('../icons/Icon-192.png', self.registration.scope).href,
      badge: new URL('../icons/Icon-192.png', self.registration.scope).href,
      tag: tag,
      // Данные для перехода по нажатию: чат или карточка заявки.
      data: { url: appUrl(), push: data },
    }),
    rememberPush(tag, data),
    swLog('push', tag),
  ]));
});

// Последние уведомления — запасной путь для iPhone, где нажатие на
// уведомление может не дойти до service worker'а: приложение при запуске
// смотрит, какое из недавних уведомлений исчезло из Центра уведомлений
// (значит, на него нажали), и открывает его экран. См. web/push.js.
var RECENT_KEY = 'recent-pushes';
function rememberPush(tag, data) {
  return caches.open('fmg-push-tap').then(function (cache) {
    return cache.match(RECENT_KEY)
      .then(function (r) { return r ? r.json() : []; })
      .catch(function () { return []; })
      .then(function (list) {
        list = list.filter(function (item) { return item.tag !== tag; });
        list.push({ id: Date.now() + '-' + Math.random().toString(36).slice(2), tag: tag, data: data, at: Date.now() });
        return cache.put(RECENT_KEY, new Response(JSON.stringify(list.slice(-15))));
      });
  }).catch(function () {});
}

// Нажатие на уведомление. Данные для перехода (чат / заявка) передаём
// приложению тремя путями — iPhone надёжно поддерживает не все:
//   1) запись в Cache Storage (общий для всего сайта) — приложение читает
//      её при запуске и каждый раз, когда снова становится видимым;
//   2) сообщение открытому окну (postMessage);
//   3) параметр ?fmg_push=… в адресе, если приложение запускается заново.
// У записи есть id, поэтому один и тот же переход не выполнится дважды.
var TAP_CACHE = 'fmg-push-tap';
var TAP_KEY = 'pending-tap';

// Журнал шагов service worker'а — приложение заберёт его из кэша.
function swLog(event, details) {
  return caches.open(TAP_CACHE).then(function (cache) {
    return cache.match('sw-log')
      .then(function (r) { return r ? r.json() : []; })
      .catch(function () { return []; })
      .then(function (entries) {
        entries.push({ event: event, details: details == null ? null : String(details) });
        return cache.put('sw-log', new Response(JSON.stringify(entries.slice(-30))));
      });
  }).catch(function () {});
}

self.addEventListener('notificationclick', function (event) {
  event.notification.close();
  swLog('click', event.notification.tag);
  var info = event.notification.data || {};
  var url = info.url || appUrl();
  var tap = { id: Date.now() + '-' + Math.random().toString(36).slice(2), data: info.push || {} };

  // Сначала сразу поднимаем/открываем приложение (браузер разрешает это
  // только в первые мгновения после нажатия), запись данных — параллельно.
  var saved = caches.open(TAP_CACHE)
    .then(function (cache) {
      return cache.put(TAP_KEY, new Response(JSON.stringify(tap), {
        headers: { 'Content-Type': 'application/json' },
      }));
    })
    .catch(function (e) { return swLog('cache-error', e); });

  var shown = self.clients.matchAll({ type: 'window', includeUncontrolled: true })
    .then(function (windows) {
      var urls = windows.map(function (w) { return w.url; }).join(' ; ');
      for (var i = 0; i < windows.length; i++) {
        var win = windows[i];
        if (win.url.indexOf(url) === 0 && 'focus' in win) {
          try { win.postMessage({ fmgPushTap: tap }); } catch (e) {}
          var focused = win.focus();
          swLog('click-focus', tap.id + ' type=' + (tap.data.type || '') + ' windows=' + urls);
          return focused;
        }
      }
      var opened = self.clients.openWindow(url + '?fmg_push=' + encodeURIComponent(JSON.stringify(tap)));
      swLog('click-open', tap.id + ' type=' + (tap.data.type || '') + ' windows=' + urls);
      return opened;
    })
    .catch(function (e) { return swLog('click-error', e); });

  event.waitUntil(Promise.all([saved, shown]));
});
