#!/usr/bin/env bash
# Recorre el historial y comprueba que cada paso de la kata hace lo que dice su mensaje:
# los commits «Rojo:» tienen que fallar, y los «Verde:», «Refactor:» y «Test:» (los tests
# que pasan a la primera), pasar. Además, un «Verde:» no puede tocar los tests.
# Los demás se saltan. Solo comprueba que un rojo falla, no por qué falla.
set -euo pipefail

raiz=$(git rev-parse --show-toplevel)
copia="$(git rev-parse --absolute-git-dir)/comprobar-historial"
errores=0

# Limpia una copia que haya quedado de una ejecución interrumpida.
git -C "$raiz" worktree remove --force "$copia" 2>/dev/null || true
rm -rf "$copia"
git -C "$raiz" worktree prune
git -C "$raiz" worktree add --quiet --detach "$copia" HEAD
trap 'git -C "$raiz" worktree remove --force "$copia"' EXIT

for commit in $(git -C "$raiz" rev-list --reverse HEAD); do
  asunto=$(git -C "$raiz" log -1 --format=%s "$commit")
  case "$asunto" in
    'Rojo: '*) esperado=falla ;;
    'Verde: '* | 'Refactor: '* | 'Test: '*) esperado=pasa ;;
    *) continue ;;
  esac
  git -C "$copia" checkout --quiet "$commit"
  obtenido=falla
  if (cd "$copia" && node --test >/dev/null 2>&1); then
    obtenido=pasa
  fi
  if [[ "$asunto" == 'Verde: '* ]] && ! git -C "$raiz" diff --quiet "$commit^" "$commit" -- '*.test.js'; then
    obtenido="$obtenido, pero modifica los tests"
  fi
  if [ "$obtenido" = "$esperado" ]; then
    echo "ok    ${commit:0:7} $asunto"
  else
    echo "MAL   ${commit:0:7} $asunto: se esperaba que $esperado y $obtenido"
    errores=$((errores + 1))
  fi
done

if [ "$errores" -gt 0 ]; then
  echo "$errores commits no hacen lo que dice su mensaje"
  exit 1
fi
