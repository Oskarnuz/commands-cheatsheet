# 🚂 Comandos de Ruby on Rails

## 🏗️ Creación y Configuración

```bash
# Crear una nueva aplicación Rails
rails new nombre-app

# Crear app con base de datos específica
rails new nombre-app -d postgresql

# Crear app API only
rails new nombre-app --api

# Verificar versión de Rails
rails -v

# Ver todas las tareas disponibles
rails --tasks
```

## 🖥️ Servidor y Consola

```bash
# Iniciar servidor de desarrollo (puerto 3000)
rails server
rails s

# Iniciar en puerto específico
rails s -p 4000

# Iniciar en modo producción
rails s -e production

# Abrir consola de Rails
rails console
rails c

# Abrir consola en modo sandbox (rollback al salir)
rails c --sandbox

# Consola de producción
rails c -e production
```

## 🗄️ Base de Datos

```bash
# Crear base de datos
rails db:create

# Ejecutar migraciones pendientes
rails db:migrate

# Revertir última migración
rails db:rollback

# Revertir múltiples migraciones
rails db:rollback STEP=3

# Ver estado de migraciones
rails db:migrate:status

# Eliminar, crear y migrar base de datos
rails db:reset

# Eliminar y recrear base de datos desde schema
rails db:drop db:create db:migrate

# Cargar datos de semilla
rails db:seed

# Setup completo (crear, migrar y seed)
rails db:setup

# Ver la versión actual de la base de datos
rails db:version
```

## 📝 Generadores

```bash
# Generar un modelo
rails generate model User name:string email:string
rails g model User name:string email:string

# Generar un controlador
rails generate controller Users index show
rails g controller Users index show

# Generar un scaffold completo
rails g scaffold Post title:string body:text

# Generar una migración
rails g migration AddAgeToUsers age:integer
rails g migration RemoveAgeFromUsers age:integer

# Generar un mailer
rails g mailer UserMailer

# Generar un job
rails g job ProcessPayment

# Ver qué archivos se crearían sin crearlos
rails g model User --pretend
```

## 🗑️ Destruir Generaciones

```bash
# Eliminar un modelo generado
rails destroy model User
rails d model User

# Eliminar un controlador generado
rails d controller Users

# Eliminar un scaffold
rails d scaffold Post
```

## 🛣️ Rutas

```bash
# Ver todas las rutas de la aplicación
rails routes

# Buscar rutas específicas
rails routes | grep users

# Ver rutas de un controlador específico
rails routes -c users

# Ver rutas en formato expandido
rails routes --expanded
```

## 🧪 Testing

```bash
# Ejecutar todos los tests
rails test

# Ejecutar tests de un archivo específico
rails test test/models/user_test.rb

# Ejecutar un test específico por línea
rails test test/models/user_test.rb:10

# Ejecutar tests de modelos
rails test:models

# Ejecutar tests de controladores
rails test:controllers

# Ejecutar tests del sistema
rails test:system

# Con RSpec (si está instalado)
bundle exec rspec
bundle exec rspec spec/models/user_spec.rb
```

## 📦 Assets y Precompilación

```bash
# Precompilar assets para producción
rails assets:precompile

# Limpiar assets precompilados
rails assets:clobber

# Ver versión de assets
rails assets:environment
```

## 🔧 Tareas Personalizadas (Rake)

```bash
# Listar todas las tareas rake
rails -T

# Crear archivo de tarea
# En lib/tasks/mi_tarea.rake

# Ejecutar una tarea específica
rails nombre_espacio:nombre_tarea

# Ejemplo: limpiar logs
rails log:clear

# Ejemplo: limpiar archivos temporales
rails tmp:clear
```

## 📊 Mantenimiento

```bash
# Ver estadísticas del código
rails stats

# Limpiar logs antiguos
rails log:clear

# Limpiar archivos temporales
rails tmp:clear

# Limpiar cache
rails tmp:cache:clear

# Actualizar el archivo de credenciales
rails credentials:edit

# Mostrar credenciales
rails credentials:show

# Generar secret key
rails secret
```

## 🔌 Gemas y Bundle

```bash
# Instalar gemas del Gemfile
bundle install

# Actualizar una gema específica
bundle update nombre_gema

# Actualizar todas las gemas
bundle update

# Ver gemas instaladas
bundle list

# Ver dependencias de una gema
bundle show nombre_gema

# Verificar vulnerabilidades
bundle audit
```

## 🚀 Despliegue

```bash
# Compilar assets para producción
RAILS_ENV=production rails assets:precompile

# Migrar en producción
RAILS_ENV=production rails db:migrate

# Abrir consola de producción
RAILS_ENV=production rails console
```

## 💾 Active Storage

```bash
# Instalar Active Storage
rails active_storage:install

# Crear migraciones de Active Storage
rails active_storage:install:migrations
```

## 🔐 Credentials y Secrets

```bash
# Editar credenciales (abre editor)
EDITOR="code --wait" rails credentials:edit

# Editar credenciales para ambiente específico
rails credentials:edit --environment production

# Mostrar master key
cat config/master.key
```

## 📧 Action Mailer

```bash
# Generar un mailer
rails g mailer UserMailer welcome

# Previsualizar emails en desarrollo
# Visita: http://localhost:3000/rails/mailers
```

## 🔍 Debugging

```bash
# Agregar puntos de interrupción con binding.pry
# Instalar: gem 'pry-rails' en Gemfile

# Ver logs en tiempo real
tail -f log/development.log

# Limpiar logs
echo > log/development.log
```

## 💡 Tips Útiles

- Usa `rails s` para levantar el servidor rápidamente
- `rails c` es tu mejor amigo para probar código Ruby/Rails
- Siempre revisa `rails routes` cuando tengas dudas sobre URLs
- Usa `rails db:reset` para resetear la base de datos en desarrollo
- Los generadores pueden revertirse con `rails destroy`
- Usa `--pretend` para ver qué archivos se crearán antes de generarlos
- `bundle exec` asegura que uses la versión correcta de las gemas