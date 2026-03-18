const CACHE_NAME = 'sos-animais-v1';
// Arquivos que o app vai salvar para funcionar offline
const assets = [
  '/',
  'index.php',
  'style.css',
  'script.js',
  'https://unpkg.com/leaflet@1.9.4/dist/leaflet.css',
  'https://unpkg.com/leaflet@1.9.4/dist/leaflet.js'
];

// Instalação: Salva os arquivos no cache
self.addEventListener('install', event => {
  event.waitUntil(
    caches.open(CACHE_NAME).then(cache => {
      return cache.addAll(assets);
    })
  );
});

// Estratégia: Tenta buscar na rede, se falhar (offline), pega do cache
self.addEventListener('fetch', event => {
  event.respondWith(
    fetch(event.request).catch(() => caches.match(event.request))
  );
});