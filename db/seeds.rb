# Limpiar base de datos existente
puts "Limpiando base de datos..."
Command.destroy_all
Technology.destroy_all
User.destroy_all

# Crear usuario administrador
puts "Creando usuario administrador..."
user = User.create!(
  email: "admin@example.com",
  password: "password123",
  password_confirmation: "password123"
)
puts "✓ Usuario creado: #{user.email}"

# Crear tecnologías
puts "\nCreando tecnologías..."

git = Technology.create!(
  name: "Git & GitHub",
  description: "Control de versiones y colaboración",
  icon: "🔀"
)

rails_tech = Technology.create!(
  name: "Ruby on Rails",
  description: "Framework de desarrollo web",
  icon: "🚂"
)

docker = Technology.create!(
  name: "Docker",
  description: "Contenedores y orquestación",
  icon: "🐳"
)

sql = Technology.create!(
  name: "SQL",
  description: "Consultas de base de datos",
  icon: "🗄️"
)

puts "✓ Tecnologías creadas: #{Technology.count}"

# ====================
# COMANDOS DE GIT
# ====================
puts "\nAgregando comandos de Git..."

[
  # Configuración Inicial
  { category: "Configuración Inicial", title: "Configurar nombre de usuario",
    code: "git config --global user.name \"Tu Nombre\"",
    description: "Configura el nombre de usuario global para Git" },
  { category: "Configuración Inicial", title: "Configurar email",
    code: "git config --global user.email \"tu@email.com\"",
    description: "Configura el email global para Git" },
  { category: "Configuración Inicial", title: "Ver configuración actual",
    code: "git config --list",
    description: "Muestra toda la configuración actual de Git" },

  # Manejo de Ramas
  { category: "Manejo de Ramas (Branches)", title: "Listar todas las ramas locales",
    code: "git branch",
    description: "Lista todas las ramas locales del repositorio" },
  { category: "Manejo de Ramas (Branches)", title: "Listar todas las ramas (locales y remotas)",
    code: "git branch -a",
    description: "Lista todas las ramas incluyendo las remotas" },
  { category: "Manejo de Ramas (Branches)", title: "Crear una nueva rama",
    code: "git branch nombre-rama",
    description: "Crea una nueva rama sin cambiar a ella" },
  { category: "Manejo de Ramas (Branches)", title: "Cambiar a una rama existente",
    code: "git checkout nombre-rama",
    description: "Cambia a la rama especificada" },
  { category: "Manejo de Ramas (Branches)", title: "Crear y cambiar a una nueva rama",
    code: "git checkout -b nombre-rama",
    description: "Crea una nueva rama y cambia a ella automáticamente" },
  { category: "Manejo de Ramas (Branches)", title: "Eliminar una rama local",
    code: "git branch -d nombre-rama",
    description: "Elimina una rama local de forma segura" },
  { category: "Manejo de Ramas (Branches)", title: "Eliminar una rama (forzado)",
    code: "git branch -D nombre-rama",
    description: "Elimina una rama local forzadamente" },
  { category: "Manejo de Ramas (Branches)", title: "Renombrar la rama actual",
    code: "git branch -m nuevo-nombre",
    description: "Renombra la rama en la que estás actualmente" },
  { category: "Manejo de Ramas (Branches)", title: "Ver la rama actual",
    code: "git branch --show-current",
    description: "Muestra el nombre de la rama actual" },

  # Commits y Cambios
  { category: "Commits y Cambios", title: "Ver estado de los archivos",
    code: "git status",
    description: "Muestra el estado actual de los archivos en el working directory" },
  { category: "Commits y Cambios", title: "Agregar un archivo específico",
    code: "git add archivo.txt",
    description: "Agrega un archivo específico al staging area" },
  { category: "Commits y Cambios", title: "Agregar todos los archivos modificados",
    code: "git add .",
    description: "Agrega todos los archivos modificados al staging area" },
  { category: "Commits y Cambios", title: "Agregar solo archivos rastreados",
    code: "git add -u",
    description: "Agrega solo archivos que ya estaban siendo rastreados" },
  { category: "Commits y Cambios", title: "Hacer commit con mensaje",
    code: "git commit -m \"Mensaje descriptivo del commit\"",
    description: "Crea un commit con un mensaje descriptivo" },
  { category: "Commits y Cambios", title: "Commit agregando archivos modificados",
    code: "git commit -am \"Mensaje del commit\"",
    description: "Agrega archivos modificados y hace commit en un solo paso" },
  { category: "Commits y Cambios", title: "Modificar el último commit",
    code: "git commit --amend",
    description: "Permite modificar el último commit realizado" },
  { category: "Commits y Cambios", title: "Ver historial de commits",
    code: "git log",
    description: "Muestra el historial completo de commits" },
  { category: "Commits y Cambios", title: "Ver historial resumido",
    code: "git log --oneline",
    description: "Muestra el historial de commits en una línea por commit" },
  { category: "Commits y Cambios", title: "Ver historial gráfico",
    code: "git log --graph --oneline --all",
    description: "Muestra un gráfico del historial de commits" },

  # Sincronización con Remoto
  { category: "Sincronización con Remoto", title: "Clonar un repositorio",
    code: "git clone https://github.com/usuario/repositorio.git",
    description: "Clona un repositorio remoto a tu máquina local" },
  { category: "Sincronización con Remoto", title: "Ver repositorios remotos",
    code: "git remote -v",
    description: "Muestra los repositorios remotos configurados" },
  { category: "Sincronización con Remoto", title: "Agregar un repositorio remoto",
    code: "git remote add origin https://github.com/usuario/repo.git",
    description: "Agrega un nuevo repositorio remoto" },
  { category: "Sincronización con Remoto", title: "Traer cambios sin fusionar",
    code: "git fetch origin",
    description: "Descarga cambios del remoto sin fusionarlos" },
  { category: "Sincronización con Remoto", title: "Traer y fusionar cambios",
    code: "git pull origin nombre-rama",
    description: "Descarga y fusiona cambios del repositorio remoto" },
  { category: "Sincronización con Remoto", title: "Subir cambios al remoto",
    code: "git push origin nombre-rama",
    description: "Sube los cambios locales al repositorio remoto" },
  { category: "Sincronización con Remoto", title: "Subir una rama nueva",
    code: "git push -u origin nombre-rama",
    description: "Sube una nueva rama al remoto y establece tracking" },
  { category: "Sincronización con Remoto", title: "Subir todas las ramas",
    code: "git push --all",
    description: "Sube todas las ramas locales al remoto" },
  { category: "Sincronización con Remoto", title: "Eliminar una rama remota",
    code: "git push origin --delete nombre-rama",
    description: "Elimina una rama del repositorio remoto" },

  # Merge y Rebase
  { category: "Merge y Rebase", title: "Fusionar otra rama",
    code: "git merge nombre-rama",
    description: "Fusiona los cambios de otra rama a la rama actual" },
  { category: "Merge y Rebase", title: "Rebase sobre otra rama",
    code: "git rebase nombre-rama",
    description: "Aplica los commits de la rama actual sobre otra rama" },
  { category: "Merge y Rebase", title: "Continuar rebase",
    code: "git rebase --continue",
    description: "Continúa el rebase después de resolver conflictos" },
  { category: "Merge y Rebase", title: "Cancelar un rebase",
    code: "git rebase --abort",
    description: "Cancela el proceso de rebase y vuelve al estado anterior" },

  # Deshacer Cambios
  { category: "Deshacer Cambios", title: "Descartar cambios en un archivo",
    code: "git checkout -- archivo.txt",
    description: "Descarta todos los cambios no guardados en un archivo" },
  { category: "Deshacer Cambios", title: "Descartar todos los cambios",
    code: "git checkout .",
    description: "Descarta todos los cambios no guardados en el directorio" },
  { category: "Deshacer Cambios", title: "Quitar archivo del staging",
    code: "git reset HEAD archivo.txt",
    description: "Quita un archivo del staging area sin perder cambios" },
  { category: "Deshacer Cambios", title: "Volver al commit anterior (mantiene cambios)",
    code: "git reset --soft HEAD~1",
    description: "Vuelve al commit anterior pero mantiene los cambios" },
  { category: "Deshacer Cambios", title: "Volver al commit anterior (descarta cambios)",
    code: "git reset --hard HEAD~1",
    description: "Vuelve al commit anterior y descarta todos los cambios" },
  { category: "Deshacer Cambios", title: "Revertir un commit específico",
    code: "git revert <hash-del-commit>",
    description: "Crea un nuevo commit que revierte los cambios de un commit anterior" },

  # Tags
  { category: "Tags", title: "Listar todos los tags",
    code: "git tag",
    description: "Lista todos los tags del repositorio" },
  { category: "Tags", title: "Crear un tag",
    code: "git tag v1.0.0",
    description: "Crea un tag ligero en el commit actual" },
  { category: "Tags", title: "Crear un tag con mensaje",
    code: "git tag -a v1.0.0 -m \"Versión 1.0.0\"",
    description: "Crea un tag anotado con mensaje descriptivo" },
  { category: "Tags", title: "Subir tags al remoto",
    code: "git push origin --tags",
    description: "Sube todos los tags al repositorio remoto" },
  { category: "Tags", title: "Eliminar un tag local",
    code: "git tag -d v1.0.0",
    description: "Elimina un tag del repositorio local" },
  { category: "Tags", title: "Eliminar un tag remoto",
    code: "git push origin --delete v1.0.0",
    description: "Elimina un tag del repositorio remoto" },

  # Búsqueda y Diferencias
  { category: "Búsqueda y Diferencias", title: "Ver diferencias no guardadas",
    code: "git diff",
    description: "Muestra las diferencias en archivos no agregados al staging" },
  { category: "Búsqueda y Diferencias", title: "Ver diferencias en staging",
    code: "git diff --staged",
    description: "Muestra las diferencias de archivos en el staging area" },
  { category: "Búsqueda y Diferencias", title: "Ver diferencias entre ramas",
    code: "git diff rama1..rama2",
    description: "Compara las diferencias entre dos ramas" },
  { category: "Búsqueda y Diferencias", title: "Buscar en el contenido",
    code: "git grep \"texto-a-buscar\"",
    description: "Busca texto en los archivos del repositorio" },
  { category: "Búsqueda y Diferencias", title: "Ver quién modificó cada línea",
    code: "git blame archivo.txt",
    description: "Muestra quién modificó cada línea de un archivo" },

  # Limpiar y Mantener
  { category: "Limpiar y Mantener", title: "Ver archivos que se eliminarían",
    code: "git clean -n",
    description: "Muestra los archivos no rastreados que se eliminarían" },
  { category: "Limpiar y Mantener", title: "Eliminar archivos no rastreados",
    code: "git clean -f",
    description: "Elimina archivos no rastreados del directorio" },
  { category: "Limpiar y Mantener", title: "Eliminar archivos y directorios",
    code: "git clean -fd",
    description: "Elimina archivos y directorios no rastreados" },
  { category: "Limpiar y Mantener", title: "Guardar cambios temporalmente",
    code: "git stash",
    description: "Guarda temporalmente los cambios sin hacer commit" },
  { category: "Limpiar y Mantener", title: "Listar cambios guardados",
    code: "git stash list",
    description: "Muestra la lista de stashes guardados" },
  { category: "Limpiar y Mantener", title: "Aplicar el último stash",
    code: "git stash apply",
    description: "Aplica el último stash sin eliminarlo" },
  { category: "Limpiar y Mantener", title: "Aplicar y eliminar stash",
    code: "git stash pop",
    description: "Aplica el último stash y lo elimina de la lista" },
  { category: "Limpiar y Mantener", title: "Eliminar todos los stash",
    code: "git stash clear",
    description: "Elimina todos los stashes guardados" },

  # GitHub CLI
  { category: "GitHub CLI (gh)", title: "Clonar repositorio con gh",
    code: "gh repo clone usuario/repositorio",
    description: "Clona un repositorio usando GitHub CLI" },
  { category: "GitHub CLI (gh)", title: "Crear un repositorio",
    code: "gh repo create nombre-repo",
    description: "Crea un nuevo repositorio en GitHub" },
  { category: "GitHub CLI (gh)", title: "Ver issues",
    code: "gh issue list",
    description: "Lista todos los issues del repositorio" },
  { category: "GitHub CLI (gh)", title: "Crear un issue",
    code: "gh issue create",
    description: "Crea un nuevo issue de forma interactiva" },
  { category: "GitHub CLI (gh)", title: "Ver pull requests",
    code: "gh pr list",
    description: "Lista todos los pull requests" },
  { category: "GitHub CLI (gh)", title: "Crear un pull request",
    code: "gh pr create",
    description: "Crea un nuevo pull request de forma interactiva" },
  { category: "GitHub CLI (gh)", title: "Ver repositorio en GitHub",
    code: "gh repo view --web",
    description: "Abre el repositorio actual en el navegador" }
].each { |cmd| git.commands.create!(cmd) }

puts "✓ Comandos de Git agregados: #{git.commands.count}"

# ====================
# COMANDOS DE RAILS
# ====================
puts "Agregando comandos de Rails..."

# Continuaré en el siguiente mensaje debido al límite de caracteres...
