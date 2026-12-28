const CACHE_NAME = 'artharecall-cainter-v2027-17';
const APP_SHELL = [
  '/',
  '/syllabus',
  '/law-arcade',
  '/amendments-may-2027',
  '/recall',
  '/search',
  '/revision-sheets',
  '/voice-notes',
  '/about',
  '/security',
  '/offline.html',
  '/static/styles.css?v=202717',
  '/static/app.js?v=202713',
  '/static/lexforge.js?v=202713',
  '/static/icon.svg',
  '/static/icon-512.png',
  '/static/apple-touch-icon.png',
  '/static/og-image.png',
  '/manifest.webmanifest'
];

self.addEventListener('install', (event) => {
  event.waitUntil(
    caches.open(CACHE_NAME).then((cache) => {
      return Promise.allSettled(APP_SHELL.map((url) => cache.add(url)));
    }).then(() => self.skipWaiting())
  );
});

self.addEventListener('activate', (event) => {
  event.waitUntil(
    caches.keys().then((keys) =>
      Promise.all(keys.filter((k) => k !== CACHE_NAME).map((k) => caches.delete(k)))
    ).then(() => self.clients.claim())
  );
});

self.addEventListener('fetch', (event) => {
  const req = event.request;
  if (req.method !== 'GET') return;
  const url = new URL(req.url);
  if (url.origin !== self.location.origin) return;

  // Never intercept health probes, admin console, or dynamic API calls
  if (url.pathname.startsWith('/api/') || url.pathname.startsWith('/admin') || url.pathname === '/_stcore/health') {
    return;
  }

  // Network-first for CSS/JS so deploys take effect immediately; cache fallback offline
  if (url.pathname.startsWith('/static/')) {
    event.respondWith(
      fetch(req).then((res) => {
        if (res && res.ok) {
          const copy = res.clone();
          caches.open(CACHE_NAME).then((cache) => cache.put(req, copy));
        }
        return res;
      }).catch(() => caches.match(req))
    );
    return;
  }

  // Network-first with cache + offline fallback for HTML navigations
  if (req.mode === 'navigate' || (req.headers.get('accept') || '').includes('text/html')) {
    event.respondWith(
      fetch(req).then((res) => {
        if (res && res.ok) {
          const copy = res.clone();
          caches.open(CACHE_NAME).then((cache) => cache.put(req, copy));
        }
        return res;
      }).catch(() =>
        caches.match(req).then((cached) => cached || caches.match('/offline.html'))
      )
    );
  }
});
