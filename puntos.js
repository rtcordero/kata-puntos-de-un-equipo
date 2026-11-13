export function puntosDelPartido(resultado) {
  const [nuestros, suyos] = resultado.split(':').map(Number);
  if (nuestros === suyos) return 1;
  if (nuestros < suyos) return 0;
  return 3;
}
