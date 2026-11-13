import { test } from 'node:test';
import assert from 'node:assert/strict';
import { puntosDelPartido } from './puntos.js';

test('una victoria vale 3 puntos', () => {
  assert.equal(puntosDelPartido('3:1'), 3);
});
