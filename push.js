// Web Push для веб-версии FixMyGastro. Вызывается из Dart
// (lib/services/web_push_bridge_web.dart) через window.fmgPush.
//
// Service worker с обработкой push живёт в отдельной области (scope
// "push/"), чтобы не пересекаться с flutter_service_worker.js, который
// при каждой загрузке снимает себя, чтобы не мешал кэш.
(function () {
  var SW_URL = 'push-sw.js';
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
      .register(SW_URL, { scope: SW_SCOPE })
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

  function deliverTap(tap, source) {
    if (!tap) return;
    log('js:tap', (source || '?') + ' id=' + (tap.id || '-') + ' listener=' + !!tapListener);
    // Старый формат (просто данные) — без id.
    var id = tap.id || null;
    var data = tap.data || tap;
    if (id) {
      if (handledIds[id]) return;
      handledIds[id] = true;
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
  }

  checkSoon();
  log('js:start', 'standalone=' + isStandalone() + ' sw=' + ('serviceWorker' in navigator));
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
