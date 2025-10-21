# Commands Cheatsheet - Aplicación Web

Una aplicación web moderna construida con Ruby on Rails para gestionar y consultar comandos de desarrollo de múltiples tecnologías.

## ✨ Características

- 🌐 **Visualización pública**: Navega por todas las tecnologías y comandos sin autenticación
- 🔐 **Sistema de autenticación**: Inicia sesión para gestionar contenido
- 🔍 **Búsqueda avanzada**: Filtra comandos por nombre, descripción o código
- 📂 **Organización por categorías**: Comandos agrupados para fácil navegación
- 📱 **Interfaz responsive**: Diseño moderno que funciona en todos los dispositivos
- ⚡ **Gestión completa**: CRUD completo para tecnologías y comandos

## 🛠️ Stack Tecnológico

- **Backend**: Ruby on Rails 8.0.3
- **Base de Datos**: PostgreSQL 18
- **Frontend**: HTML, CSS, Hotwire (Turbo & Stimulus)
- **Autenticación**: BCrypt (has_secure_password)
- **Ruby**: 3.4.1

## 📋 Requisitos Previos

- Ruby 3.4.1+
- Rails 8.0+
- PostgreSQL 17+
- Bundler

## 🚀 Instalación

1. **Instalar dependencias**
   ```bash
   bundle install
   ```

2. **Configurar PostgreSQL**

   Asegúrate de que PostgreSQL esté corriendo. Si necesitas configurar credenciales específicas, edita `config/database.yml`

3. **Crear y configurar la base de datos**
   ```bash
   rails db:create
   rails db:migrate
   rails db:seed
   ```

4. **Iniciar el servidor**
   ```bash
   rails server
   ```

5. **Acceder a la aplicación**

   Abre tu navegador en: **http://localhost:3000**

## 🔑 Credenciales de Acceso

Después de ejecutar `rails db:seed`:

- **Email**: `admin@example.com`
- **Contraseña**: `password123`

## 📖 Uso

### Como Visitante (sin login)

- ✅ Ver todas las tecnologías
- ✅ Ver todos los comandos
- ✅ Buscar comandos
- ✅ Filtrar comandos por tecnología

### Como Usuario Autenticado

Además de lo anterior:

- ✅ Crear/editar/eliminar tecnologías
- ✅ Crear/editar/eliminar comandos

## 📁 Estructura

```
commands-cheatsheet/
├── app/
│   ├── controllers/      # Lógica de controladores
│   ├── models/           # Modelos (User, Technology, Command)
│   ├── views/            # Vistas ERB
│   └── assets/           # CSS y assets
├── config/
│   ├── database.yml      # Configuración de BD
│   └── routes.rb         # Rutas de la aplicación
├── db/
│   ├── migrate/          # Migraciones
│   └── seeds.rb          # Datos iniciales
├── git-commands.md       # Comandos de Git (referencia)
├── rails-commands.md     # Comandos de Rails (referencia)
├── docker-commands.md    # Comandos de Docker (referencia)
├── sql-queries.md        # Queries SQL (referencia)
└── COMMANDS.md           # Índice de archivos .md
```

## 💾 Modelos

### Technology
- `name`: Nombre de la tecnología
- `description`: Descripción
- `icon`: Emoji
- Relación: `has_many :commands`

### Command
- `title`: Título del comando
- `description`: Descripción (opcional)
- `code`: El comando/código
- `category`: Categoría para agrupar
- Relación: `belongs_to :technology`

### User
- `email`: Email único
- `password_digest`: Contraseña encriptada

## 🛣️ Rutas Principales

| Método | Ruta | Descripción |
|--------|------|-------------|
| GET | `/` | Página principal |
| GET | `/technologies/:id` | Ver tecnología y comandos |
| GET | `/search?query=...` | Búsqueda global |
| GET | `/login` | Formulario de login |
| POST | `/login` | Procesar login |
| DELETE | `/logout` | Cerrar sesión |

## ⚡ Comandos Útiles

```bash
# Base de datos
rails db:create          # Crear BD
rails db:migrate         # Ejecutar migraciones
rails db:seed            # Cargar datos de ejemplo
rails db:reset           # Resetear BD completa

# Servidor
rails server             # Iniciar servidor
rails console            # Consola interactiva

# Testing
rails test               # Ejecutar tests
```

## 📚 Archivos de Referencia

Además de la aplicación web, este repositorio incluye archivos markdown con comandos:

- [Git & GitHub](./git-commands.md)
- [Ruby on Rails](./rails-commands.md)
- [Docker](./docker-commands.md)
- [SQL](./sql-queries.md)

Ver [COMMANDS.md](./COMMANDS.md) para más detalles.

## 🤝 Contribuir

Para agregar comandos o tecnologías:

1. Inicia sesión en la aplicación
2. Crea una nueva tecnología o selecciona una existente
3. Agrega comandos con descripción y categoría

---

**Desarrollado con Ruby on Rails** | *Tus comandos de desarrollo en un solo lugar* ⚡
