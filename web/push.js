// Web Push для веб-версии FixMyGastro. Вызывается из Dart
// (lib/services/web_push_bridge_web.dart) через window.fmgPush.
//
// Service worker с обработкой push живёт в отдельной области (scope
// "push/"), чтобы не пересекаться с flutter_service_worker.js, который
// при каждой загрузке снимает себя, чтобы не мешал кэш.
(function () {
  // Версия в адресе service worker'а: при её смене браузер обязан
  // установить новый код. Без этого iPhone неделями держал старую версию
  // (без запоминания уведомлений). Меняйте при каждом изменении push-sw.js.
  var SW_VERSION = '2026-12-04b';
  var SW_URL = 'push-sw.js?v=' + SW_VERSION;
  var SW_SCOPE = 'push/';

  function isIos() {
    return /iPad|iPhone|iPod/.test(navigator.userAgent) ||
      (navigator.platform === 'MacIntel' && navigator.maxTouchPoints > 1);
  }

  function isStandalone() {
    return window.navigator.standalone === true ||
      (window.matchMedia && window.matchMedia('(display-mode: standalone)').matches);
  }

  function isSupported() {
    return 'serviceWorker' in navigator && 'PushManager' in window &&
      'Notification' in window;
  }

  function urlBase64ToUint8Array(base64String) {
    var padding = '='.repeat((4 - (base64String.length % 4)) % 4);
    var base64 = (base64String + padding).replace(/-/g, '+').replace(/_/g, '/');
    var raw = atob(base64);
    var output = new Uint8Array(raw.length);
    for (var i = 0; i < raw.length; i++) output[i] = raw.charCodeAt(i);
    return output;
  }

  // navigator.serviceWorker.ready тут не подходит — страница не входит в
  // область "push/", поэтому ждём активации регистрации сами.
  function waitForActive(registration) {
    if (registration.active) return Promise.resolve(registration);
    var worker = registration.installing || registration.waiting;
    return new Promise(function (resolve, reject) {
      if (!worker) return reject(new Error('no service worker'));
      worker.addEventListener('statechange', function () {
        if (worker.state === 'activated') resolve(registration);
        if (worker.state === 'redundant') reject(new Error('service worker redundant'));
      });
    });
  }

  function register() {
    return navigator.serviceWorker
      .register(SW_URL, { scope: SW_SCOPE, updateViaCache: 'none' })
      .then(waitForActive);
  }

  // Нажатие на уведомление: данные приходят из Cache Storage (запись
  // service worker'а), сообщением от него или в адресе (?fmg_push=…).
  // Dart забирает их через takeTap/onTap; повтор по id отбрасывается.
  var TAP_CACHE = 'fmg-push-tap';
  var TAP_KEY = 'pending-tap';
  var pendingTap = null;
  var tapListener = null;
  var handledIds = {};

  // Журнал шагов (уходит в debug_events через Dart, см. DebugLog).
  var logListener = null;
  var logBuffer = [];
  function log(event, details) {
    var entry = JSON.stringify({ event: event, details: details == null ? null : String(details) });
    if (logListener) logListener(entry); else logBuffer.push(entry);
  }

  var lastDeliveredAt = 0;
  function forgetRecent(data) {
    if (!window.caches || !data || !data.requestId) return;
    var tag = data.type + '-' + data.requestId;
    caches.open(TAP_CACHE).then(function (cache) {
      return cache.match('recent-pushes')
        .then(function (r) { return r ? r.json() : []; })
        .then(function (list) {
          return cache.put('recent-pushes', new Response(JSON.stringify(
            list.filter(function (item) { return item.tag !== tag; }))));
        });
    }).catch(function () {});
  }

  function deliverTap(tap, source) {
    if (!tap) return;
    lastDeliveredAt = Date.now();
    // Этот переход уже выполнен точным путём — запасной не должен повторить.
    if (source !== 'recent') forgetRecent(tap.data || tap);
    log('js:tap', (source || '?') + ' id=' + (tap.id || '-') + ' listener=' + !!tapListener);
    // Старый формат (просто данные) — без id.
    var id = tap.id || null;
    var data = tap.data || tap;
    if (id) {
      if (handledIds[id]) return;
      handledIds[id] = true;
      log('js:tap', (source || '?') + ' id=' + id + ' listener=' + !!tapListener);
      // Запись больше не нужна — чтобы не открыть тот же экран снова.
      if (window.caches) {
        caches.open(TAP_CACHE).then(function (cache) { return cache.delete(TAP_KEY); }).catch(function () {});
      }
    }
    var json = JSON.stringify(data || {});
    if (tapListener) {
      tapListener(json);
    } else {
      pendingTap = json;
    }
  }

  // Запасной путь (iPhone): недавнее уведомление, которого уже нет в
  // Центре уведомлений, — значит, на него нажали (или смахнули).
  var RECENT_KEY = 'recent-pushes';
  var RECENT_WINDOW_MS = 30 * 60 * 1000;
  var heuristicRunning = false;

  function checkRecentPushes() {
    if (!window.caches || !('serviceWorker' in navigator) || heuristicRunning) return;
    heuristicRunning = true;
    var cachePromise = caches.open(TAP_CACHE);
    Promise.all([
      cachePromise.then(function (cache) { return cache.match(RECENT_KEY); })
        .then(function (r) { return r ? r.json() : []; }),
      navigator.serviceWorker.getRegistration(SW_SCOPE)
        .then(function (reg) {
          if (!reg || !reg.getNotifications) return null;
          return reg.getNotifications().then(function (list) {
            return list.map(function (n) { return n.tag; });
          });
        })
        .catch(function () { return null; }),
    ]).then(function (results) {
      var list = results[0] || [];
      var shownTags = results[1];
      var now = Date.now();
      var gone = list.filter(function (item) {
        if (now - item.at > RECENT_WINDOW_MS) return false;
        // Без getNotifications считаем нажатым только совсем свежее.
        if (shownTags === null) return now - item.at < 3 * 60 * 1000;
        return shownTags.indexOf(item.tag) === -1;
      });
      log('js:recent', 'total=' + list.length + ' gone=' + gone.length +
        ' shown=' + (shownTags === null ? 'n/a' : shownTags.length));
      if (!gone.length) return;
      var latest = gone[gone.length - 1];
      var goneIds = gone.map(function (item) { return item.id; });
      var rest = list.filter(function (item) {
        return goneIds.indexOf(item.id) === -1 && now - item.at <= RECENT_WINDOW_MS;
      });
      return cachePromise.then(function (cache) {
        return cache.put(RECENT_KEY, new Response(JSON.stringify(rest)));
      }).then(function () {
        deliverTap({ id: 'recent-' + latest.id, data: latest.data }, 'recent');
      });
    }).catch(function (e) {
      log('js:recent-error', e);
    }).then(function () {
      heuristicRunning = false;
    });
  }

  function checkCachedTap() {
    if (!window.caches) return;
    caches.open(TAP_CACHE)
      .then(function (cache) { return cache.match(TAP_KEY); })
      .then(function (response) { return response ? response.json() : null; })
      .then(function (tap) {
        // Старше 10 минут — уже не актуально.
        if (tap && tap.id && Date.now() - parseInt(tap.id, 10) < 10 * 60 * 1000) {
          deliverTap(tap, 'cache');
        }
      })
      .catch(function (e) { log('js:cache-error', e); });
    // Журнал service worker'а (он пишет его в тот же кэш).
    caches.open(TAP_CACHE)
      .then(function (cache) {
        return cache.match('sw-log').then(function (response) {
          if (!response) return;
          return response.json().then(function (entries) {
            cache.delete('sw-log');
            (entries || []).forEach(function (e) { log('sw:' + e.event, e.details); });
          });
        });
      })
      .catch(function () {});
  }

  try {
    var params = new URLSearchParams(window.location.search);
    var fromUrl = params.get('fmg_push');
    if (fromUrl) {
      params.delete('fmg_push');
      var query = params.toString();
      window.history.replaceState(null, '',
        window.location.pathname + (query ? '?' + query : '') + window.location.hash);
      deliverTap(JSON.parse(fromUrl), 'url');
    }
  } catch (e) {}

  // iPhone выводит приложение на экран раньше, чем service worker успевает
  // записать данные нажатия, — поэтому после появления проверяем ещё
  // несколько раз в течение ~5 секунд.
  var pollTimers = [];
  function checkSoon() {
    pollTimers.forEach(clearTimeout);
    pollTimers = [0, 400, 1000, 2000, 3500, 5000].map(function (delay) {
      return setTimeout(checkCachedTap, delay);
    });
    // Запасной путь (checkRecentPushes) отключён: после обновления
    // service worker'а нажатие на iPhone доходит точным путём, а запасной
    // мог открыть экран смахнутого уведомления. Включить — раскомментировать.
    // pollTimers.push(setTimeout(function () {
    //   if (!lastDeliveredAt || Date.now() - lastDeliveredAt > 6000) checkRecentPushes();
    // }, 1500));
  }

  checkSoon();
  log('js:start', 'standalone=' + isStandalone() + ' sw=' + ('serviceWorker' in navigator));

  // Обновить service worker уведомлений, если на устройстве старая версия
  // (разрешение уже дано — регистрация без нажатия допустима).
  if ('serviceWorker' in navigator && window.Notification && Notification.permission === 'granted') {
    navigator.serviceWorker.getRegistration(SW_SCOPE).then(function (reg) {
      var active = reg && reg.active ? reg.active.scriptURL : 'none';
      log('js:sw', 'active=' + active.split('/').pop());
      if (active.indexOf('v=' + SW_VERSION) === -1) {
        return register().then(function (r) {
          log('js:sw-updated', (r.active ? r.active.scriptURL : '?').split('/').pop());
        });
      }
    }).catch(function (e) { log('js:sw-error', e); });
  }
  document.addEventListener('visibilitychange', function () {
    if (document.visibilityState === 'visible') {
      log('js:visible', null);
      checkSoon();
    }
  });
  window.addEventListener('focus', checkSoon);
  window.addEventListener('pageshow', checkSoon);

  if ('serviceWorker' in navigator) {
    navigator.serviceWorker.addEventListener('message', function (event) {
      if (event.data && event.data.fmgPushTap) deliverTap(event.data.fmgPushTap, 'message');
    });
    if (navigator.serviceWorker.startMessages) navigator.serviceWorker.startMessages();
  }

  window.fmgPush = {
    takeTap: function () {
      var json = pendingTap;
      pendingTap = null;
      return json;
    },

    onTap: function (callback) {
      tapListener = callback;
    },

    onLog: function (callback) {
      logListener = callback;
      var buffered = logBuffer;
      logBuffer = [];
      buffered.forEach(function (entry) { callback(entry); });
    },

    // 'unsupported' | 'needs-install' | 'default' | 'granted' | 'denied'
    status: function () {
      if (!isSupported()) {
        return isIos() && !isStandalone() ? 'needs-install' : 'unsupported';
      }
      return Notification.permission;
    },

    // Спрашивает разрешение (только по нажатию кнопки — иначе iPhone
    // откажет) и возвращает подписку как JSON-строку, либо null.
    subscribe: function (vapidPublicKey) {
      if (!isSupported()) return Promise.resolve(null);
      return Notification.requestPermission().then(function (permission) {
        if (permission !== 'granted') return null;
        return register().then(function (registration) {
          return registration.pushManager.getSubscription().then(function (existing) {
            return existing || registration.pushManager.subscribe({
              userVisibleOnly: true,
              applicationServerKey: urlBase64ToUint8Array(vapidPublicKey),
            });
          });
        }).then(function (subscription) {
          return subscription ? JSON.stringify(subscription) : null;
        });
      }).catch(function (error) {
        console.warn('Web push subscribe failed', error);
        return null;
      });
    },

    // Уже выданная подписка (разрешение было дано раньше) — без запроса.
    currentSubscription: function () {
      if (!isSupported() || Notification.permission !== 'granted') {
        return Promise.resolve(null);
      }
      return register().then(function (registration) {
        return registration.pushManager.getSubscription();
      }).then(function (subscription) {
        return subscription ? JSON.stringify(subscription) : null;
      }).catch(function (error) {
        console.warn('Web push lookup failed', error);
        return null;
      });
    },
  };
})();
