const C='modni-progressive-shortcut-v2';
const F=['./','./index.html','./style.css','./manifest.webmanifest','./assets/progressive-lens-mascot.png','./assets/progressive-lens-mascot.svg'];

self.addEventListener('install',e=>{
  e.waitUntil(caches.open(C).then(c=>c.addAll(F)));
});
self.addEventListener('activate',e=>{
  e.waitUntil(caches.keys().then(k=>Promise.all(k.filter(n=>n!==C).map(n=>caches.delete(n))).then(()=>self.clients.claim())));
});
self.addEventListener('fetch',e=>{
  if(e.request.method==='GET')e.respondWith(caches.match(e.request).then(r=>r||fetch(e.request)));
});