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
  event.waitUntil(
    self.registration.showNotification(data.title || 'FixMyGastro', {
      body: data.body || '',
      icon: new URL('../icons/Icon-192.png', self.registration.scope).href,
      badge: new URL('../icons/Icon-192.png', self.registration.scope).href,
      tag: data.requestId ? data.type + '-' + data.requestId : undefined,
      // Данные для перехода по нажатию: чат или карточка заявки.
      data: { url: appUrl(), push: data },
    })
  );
});

// Нажатие на уведомление. Данные для перехода (чат / заявка) передаём
// приложению тремя путями — iPhone надёжно поддерживает не все:
//   1) запись в Cache Storage (общий для всего сайта) — приложение читает
//      её при запуске и каждый раз, когда снова становится видимым;
//   2) сообщение открытому окну (postMessage);
//   3) параметр ?fmg_push=… в адресе, если приложение запускается заново.
// У записи есть id, поэтому один и тот же переход не выполнится дважды.
var TAP_CACHE = 'fmg-push-tap';
var TAP_KEY = 'pending-tap';

self.addEventListener('notificationclick', function (event) {
  event.notification.close();
  var info = event.notification.data || {};
  var url = info.url || appUrl();
  var tap = { id: Date.now() + '-' + Math.random().toString(36).slice(2), data: info.push || {} };

  event.waitUntil(
    caches.open(TAP_CACHE)
      .then(function (cache) {
        return cache.put(TAP_KEY, new Response(JSON.stringify(tap), {
          headers: { 'Content-Type': 'application/json' },
        }));
      })
      .catch(function () {})
      .then(function () {
        return self.clients.matchAll({ type: 'window', includeUncontrolled: true });
      })
      .then(function (windows) {
        for (var i = 0; i < windows.length; i++) {
          if (windows[i].url.indexOf(url) === 0 && 'focus' in windows[i]) {
            try { windows[i].postMessage({ fmgPushTap: tap }); } catch (e) {}
            return windows[i].focus();
          }
        }
        return self.clients.openWindow(url + '?fmg_push=' + encodeURIComponent(JSON.stringify(tap)));
      })
  );
});
