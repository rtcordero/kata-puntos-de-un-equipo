const PUNTOS_POR_VICTORIA = 3;
const PUNTOS_POR_EMPATE = 1;
const PUNTOS_POR_DERROTA = 0;

export function puntosDelPartido(resultado) {
  const [nuestros, suyos] = resultado.split(':').map(Number);
  if (nuestros > suyos) return PUNTOS_POR_VICTORIA;
  if (nuestros === suyos) return PUNTOS_POR_EMPATE;
  return PUNTOS_POR_DERROTA;
}

export function puntosDelCampeonato(resultados) {
  return resultados.reduce((total, resultado) => total + puntosDelPartido(resultado), 0);
}
