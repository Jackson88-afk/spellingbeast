'use strict';

const test = require('node:test');
const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');

const manifest = fs.readFileSync(path.join(__dirname, '..', 'render.yaml'), 'utf8');

test('Render Blueprint retains the production build and runtime contract', () => {
  assert.match(manifest, /^\s+buildCommand: npm ci --include=dev && npm run build && npm run migrate$/m);
  assert.match(manifest, /^\s+startCommand: npm start$/m);
  assert.match(manifest, /^\s+healthCheckPath: \/health$/m);
  assert.match(manifest, /^\s+value: 22$/m);
  for (const key of ['DATABASE_URL', 'DATABASE_URL_UNPOOLED', 'APP_ORIGIN', 'NEON_AUTH_BASE_URL', 'NEON_AUTH_JWKS_URL']) {
    assert.match(manifest, new RegExp(`^\\s+- key: ${key}$`, 'm'));
  }
});
