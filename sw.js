const C='gc-v1',F=['./','index.html','manifest.json','icon.svg'];
self.oninstall=e=>e.waitUntil(caches.open(C).then(c=>c.addAll(F)));
self.onfetch=e=>e.respondWith(caches.match(e.request).then(r=>r||fetch(e.request)));
self.onperiodicsync=e=>e.waitUntil(self.registration.showNotification('Gut check',{body:'Any hunch you are brushing off right now?',icon:'icon.svg',tag:'gc'}));
self.onnotificationclick=e=>{e.notification.close();e.waitUntil(clients.openWindow('./'))};
