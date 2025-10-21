# 🔀 Comandos de Git y GitHub

## 📋 Configuración Inicial

```bash
# Configurar nombre de usuario
git config --global user.name "Tu Nombre"

# Configurar email
git config --global user.email "tu@email.com"

# Ver configuración actual
git config --list
```

## 🌿 Manejo de Ramas (Branches)

```bash
# Listar todas las ramas locales
git branch

# Listar todas las ramas (locales y remotas)
git branch -a

# Crear una nueva rama
git branch nombre-rama

# Cambiar a una rama existente
git checkout nombre-rama

# Crear y cambiar a una nueva rama (atajo)
git checkout -b nombre-rama

# Eliminar una rama local
git branch -d nombre-rama

# Eliminar una rama (forzado)
git branch -D nombre-rama

# Renombrar la rama actual
git branch -m nuevo-nombre

# Ver la rama actual
git branch --show-current
```

## 💾 Commits y Cambios

```bash
# Ver estado de los archivos
git status

# Agregar un archivo específico
git add archivo.txt

# Agregar todos los archivos modificados
git add .

# Agregar solo archivos rastreados previamente
git add -u

# Hacer commit con mensaje
git commit -m "Mensaje descriptivo del commit"

# Hacer commit agregando archivos modificados
git commit -am "Mensaje del commit"

# Modificar el último commit
git commit --amend

# Ver historial de commits
git log

# Ver historial resumido (una línea por commit)
git log --oneline

# Ver historial gráfico
git log --graph --oneline --all
```

## 🔄 Sincronización con Remoto

```bash
# Clonar un repositorio
git clone https://github.com/usuario/repositorio.git

# Ver repositorios remotos configurados
git remote -v

# Agregar un repositorio remoto
git remote add origin https://github.com/usuario/repo.git

# Traer cambios del remoto sin fusionar
git fetch origin

# Traer y fusionar cambios del remoto
git pull origin nombre-rama

# Subir cambios al remoto
git push origin nombre-rama

# Subir una rama nueva al remoto
git push -u origin nombre-rama

# Subir todas las ramas
git push --all

# Eliminar una rama remota
git push origin --delete nombre-rama
```

## 🔀 Merge y Rebase

```bash
# Fusionar otra rama a la actual
git merge nombre-rama

# Rebase de la rama actual sobre otra
git rebase nombre-rama

# Continuar rebase después de resolver conflictos
git rebase --continue

# Cancelar un rebase
git rebase --abort
```

## ↩️ Deshacer Cambios

```bash
# Descartar cambios en un archivo
git checkout -- archivo.txt

# Descartar todos los cambios no guardados
git checkout .

# Quitar archivo del staging (después de git add)
git reset HEAD archivo.txt

# Volver al commit anterior (mantiene cambios)
git reset --soft HEAD~1

# Volver al commit anterior (descarta cambios)
git reset --hard HEAD~1

# Revertir un commit específico (crea nuevo commit)
git revert <hash-del-commit>
```

## 🏷️ Tags

```bash
# Listar todos los tags
git tag

# Crear un tag
git tag v1.0.0

# Crear un tag con mensaje
git tag -a v1.0.0 -m "Versión 1.0.0"

# Subir tags al remoto
git push origin --tags

# Eliminar un tag local
git tag -d v1.0.0

# Eliminar un tag remoto
git push origin --delete v1.0.0
```

## 🔍 Búsqueda y Diferencias

```bash
# Ver diferencias no guardadas
git diff

# Ver diferencias en staging
git diff --staged

# Ver diferencias entre ramas
git diff rama1..rama2

# Buscar en el contenido de los archivos
git grep "texto-a-buscar"

# Ver quién modificó cada línea de un archivo
git blame archivo.txt
```

## 🗑️ Limpiar y Mantener

```bash
# Ver archivos que se eliminarían
git clean -n

# Eliminar archivos no rastreados
git clean -f

# Eliminar archivos y directorios no rastreados
git clean -fd

# Guardar cambios temporalmente
git stash

# Listar cambios guardados
git stash list

# Aplicar el último stash
git stash apply

# Aplicar y eliminar el último stash
git stash pop

# Eliminar todos los stash
git stash clear
```

## 🔐 GitHub CLI (gh)

```bash
# Clonar un repositorio
gh repo clone usuario/repositorio

# Crear un repositorio
gh repo create nombre-repo

# Ver issues
gh issue list

# Crear un issue
gh issue create

# Ver pull requests
gh pr list

# Crear un pull request
gh pr create

# Ver el repositorio actual en GitHub
gh repo view --web
```

## 💡 Tips Útiles

- Usa `git status` frecuentemente para saber en qué estado estás
- Siempre haz `git pull` antes de `git push` para evitar conflictos
- Escribe mensajes de commit descriptivos y en presente
- Crea ramas para nuevas funcionalidades (`feature/nueva-funcionalidad`)
- No hagas commit directamente a `main` o `master` en proyectos colaborativos