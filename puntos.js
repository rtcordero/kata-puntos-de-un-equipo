export function puntosDelPartido(resultado) {
  const [nuestros, suyos] = resultado.split(':').map(Number);
  if (nuestros === suyos) return 1;
  return 3;
}
