#!/usr/bin/env bash
set -euo pipefail

# Inicializa el repositorio local y conecta con GitHub.
# Ejecutar desde la raíz del proyecto.
# Reemplaza la URL por la de tu repositorio.

git init
git branch -M main
git add .
git commit -m "chore: initialize FisioActive Portal repository"
git remote add origin https://github.com/USUARIO/fisioactive-portal.git
git push -u origin main

git checkout -b develop
git push -u origin develop
