const CACHE_NAME = 'healthai-v1';
const urlsToCache = [
  './',
  './index.html',
  './app.html',
  './dnc.html',
  './ai.html',
  './mysql.html'
];

// Cài đặt và lưu cache
self.addEventListener('install', event => {
  event.waitUntil(
    caches.open(CACHE_NAME)
      .then(cache => cache.addAll(urlsToCache))
  );
});

// Lấy dữ liệu từ cache khi offline hoặc load lại
self.addEventListener('fetch', event => {
  event.respondWith(
    caches.match(event.request)
      .then(response => response || fetch(event.request))
  );
});