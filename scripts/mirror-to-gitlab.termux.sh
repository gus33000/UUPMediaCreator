#!/usr/bin/env bash
# ESPEJO ESTANDAR - Termux/Android
# Instalacion: pkg update && pkg install git openssh
# Uso: export GITLAB_TOKEN=... && ./scripts/mirror-to-gitlab.termux.sh
if [[ ! -d /data/data/com.termux/files/usr ]] && [[ -z "${TERMUX_VERSION:-}" ]]; then
  printf '[aviso] Script preparado para Termux; funciona tambien en Linux con git instalado.\n' >&2
fi
# ESPEJO ESTANDAR
# GitHub -> GitLab: empuja ramas y etiquetas a GitLab.
set -euo pipefail

: "${GITLAB_TOKEN:?Define GITLAB_TOKEN (secreto en GitHub)}"

GITLAB_REPO="${GITLAB_REPO:-BENDER_5000/UUPMediaCreator-lin.git}"
REMOTE_URL="${MIRROR_URL:-https://oauth2:${GITLAB_TOKEN}@gitlab.com/${GITLAB_REPO}}"
REMOTE_NAME="gitlab-mirror"

git remote remove "${REMOTE_NAME}" 2>/dev/null || true
git remote add "${REMOTE_NAME}" "${REMOTE_URL}"

if [[ "$(git rev-parse --is-shallow-repository)" == "true" ]]; then
  git fetch --unshallow --tags origin >/dev/null 2>&1 || true
fi
git fetch --force --prune --tags origin >/dev/null

declare -a refspecs=()
while IFS= read -r ref; do
  branch="${ref#refs/remotes/origin/}"
  [[ "${branch}" == "HEAD" ]] && continue
  refspecs+=("${ref}:refs/heads/${branch}")
done < <(git for-each-ref --format='%(refname)' refs/remotes/origin/)

(( ${#refspecs[@]} > 0 )) || { printf '[error] no se encontraron ramas en origin\n' >&2; exit 1; }

git -c credential.helper= push --force --prune "${REMOTE_NAME}" "${refspecs[@]}" 'refs/tags/*:refs/tags/*'
printf '[ok] espejo GitHub -> GitLab actualizado\n'
