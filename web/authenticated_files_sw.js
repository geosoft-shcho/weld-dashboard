// MediaTag `/api/files` 요청에 Bearer를 붙인다. <video> Range·다운로드 스트림용.
const AUTH_CACHE = 'mediatag-auth-v1';
const AUTH_TOKEN_URL = 'https://mediatag.local/bearer-token';

let authToken = '';

self.addEventListener('install', (event) => {
  event.waitUntil(self.skipWaiting());
});

self.addEventListener('activate', (event) => {
  event.waitUntil(self.clients.claim());
});

self.addEventListener('message', (event) => {
  const data = event.data || {};
  if (data.type === 'auth-token') {
    authToken = typeof data.token === 'string' ? data.token.trim() : '';
    event.waitUntil(persistToken(authToken));
  }
});

async function persistToken(token) {
  const cache = await caches.open(AUTH_CACHE);
  if (!token) {
    await cache.delete(AUTH_TOKEN_URL);
    return;
  }
  await cache.put(AUTH_TOKEN_URL, new Response(token, {status: 200}));
}

async function readToken() {
  if (authToken) {
    return authToken;
  }
  try {
    const cache = await caches.open(AUTH_CACHE);
    const cached = await cache.match(AUTH_TOKEN_URL);
    if (cached) {
      authToken = (await cached.text()).trim();
    }
  } catch (_) {}
  return authToken;
}

function isApiFilesUrl(urlString) {
  try {
    const url = new URL(urlString);
    return url.pathname.includes('/api/files/');
  } catch (_) {
    return false;
  }
}

self.addEventListener('fetch', (event) => {
  if (!isApiFilesUrl(event.request.url)) {
    return;
  }
  event.respondWith(fetchWithBearer(event.request));
});

async function fetchWithBearer(request) {
  const token = await readToken();
  const headers = new Headers(request.headers);
  if (token) {
    headers.set('Authorization', 'Bearer ' + token);
  } else {
    headers.delete('Authorization');
  }
  return fetch(
    new Request(request, {
      headers: headers,
      mode: 'cors',
      credentials: 'omit',
      cache: 'no-store',
    }),
  );
}
