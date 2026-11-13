import { test } from 'node:test';
import assert from 'node:assert/strict';
import { puntosDelPartido, puntosDelCampeonato } from './puntos.js';

test('una victoria vale 3 puntos', () => {
  assert.equal(puntosDelPartido('3:1'), 3);
});

test('un empate vale 1 punto', () => {
  assert.equal(puntosDelPartido('2:2'), 1);
});

test('una derrota vale 0 puntos', () => {
  assert.equal(puntosDelPartido('0:1'), 0);
});

test('el campeonato suma los puntos de cada partido', () => {
  assert.equal(puntosDelCampeonato(['3:1', '2:2', '0:1']), 4);
});
