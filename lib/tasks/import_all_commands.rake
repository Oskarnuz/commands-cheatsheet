namespace :import do
  desc "Import ALL commands from markdown files (complete version)"
  task all_commands: :environment do
    puts "🚀 Importando TODOS los comandos desde archivos .md..."
    puts "=" * 60

    # Limpiar comandos existentes
    Command.destroy_all
    puts "✓ Base de datos limpia\n"

    # Buscar o crear tecnologías
    git = Technology.find_or_create_by!(name: "Git & GitHub") do |t|
      t.description = "Control de versiones y colaboración"
      t.icon = "🔀"
    end

    rails_tech = Technology.find_or_create_by!(name: "Ruby on Rails") do |t|
      t.description = "Framework de desarrollo web"
      t.icon = "🚂"
    end

    docker = Technology.find_or_create_by!(name: "Docker") do |t|
      t.description = "Contenedores y orquestación"
      t.icon = "🐳"
    end

    sql = Technology.find_or_create_by!(name: "SQL") do |t|
      t.description = "Consultas de base de datos"
      t.icon = "🗄️"
    end

    # Función auxiliar para leer bloques de código
    def extract_commands_from_file(file_path)
      return [] unless File.exist?(file_path)

      content = File.read(file_path)
      lines = content.split("\n")

      commands = []
      current_category = "General"
      i = 0

      while i < lines.length
        line = lines[i].strip

        # Detectar categoría (## Título)
        if line.match?(/^##\s+/)
          current_category = line.gsub(/^##\s+/, '').gsub(/^[📋🌿💾🔄🔀↩️🏷️🔍🗑️🔐🏗️🖥️🗄️📦🌐💾🧹📝🚀🎯🛣️🧪🔧📊🔌📧💡🎲🎯🔒🔢📅🔤🔍]+\s*/, '').strip
          i += 1
          next
        end

        # Detectar inicio de bloque de código
        if line == '```bash' || line == '```sql' || line == '```dockerfile' || line == '```yaml' || line == '```ruby'
          # Extraer código
          i += 1
          code_lines = []
          title_lines = []

          while i < lines.length && lines[i].strip != '```'
            code_line = lines[i]

            # Si la línea es un comentario con formato "# Título del comando"
            if code_line.strip.match?(/^#\s+[A-Z]/)
              title_lines << code_line.strip.gsub(/^#\s+/, '')
            elsif !code_line.strip.empty?
              code_lines << code_line
            end

            i += 1
          end

          code = code_lines.join("\n").strip

          # Generar título
          if title_lines.any?
            title = title_lines.first
          elsif code_lines.any?
            # Usar la primera línea significativa como título
            first_line = code_lines.first.strip
            # Remover comentarios inline
            title = first_line.gsub(/#.*$/, '').strip
            title = title[0..80] if title.length > 80
          else
            title = "Comando"
          end

          # Agregar comando si tiene contenido
          if code.present? && title.present?
            commands << {
              title: title,
              code: code,
              category: current_category,
              description: ""
            }
          end
        end

        i += 1
      end

      commands
    end

    # Importar Git
    puts "\n📘 Importando Git & GitHub..."
    git_commands = extract_commands_from_file(Rails.root.join("git-commands.md"))
    git_commands.each do |cmd_data|
      git.commands.create!(cmd_data)
    end
    puts "  ✓ #{git_commands.count} comandos importados"

    # Importar Rails
    puts "\n📘 Importando Ruby on Rails..."
    rails_commands = extract_commands_from_file(Rails.root.join("rails-commands.md"))
    rails_commands.each do |cmd_data|
      rails_tech.commands.create!(cmd_data)
    end
    puts "  ✓ #{rails_commands.count} comandos importados"

    # Importar Docker
    puts "\n📘 Importando Docker..."
    docker_commands = extract_commands_from_file(Rails.root.join("docker-commands.md"))
    docker_commands.each do |cmd_data|
      docker.commands.create!(cmd_data)
    end
    puts "  ✓ #{docker_commands.count} comandos importados"

    # Importar SQL
    puts "\n📘 Importando SQL..."
    sql_commands = extract_commands_from_file(Rails.root.join("sql-queries.md"))
    sql_commands.each do |cmd_data|
      sql.commands.create!(cmd_data)
    end
    puts "  ✓ #{sql_commands.count} comandos importados"

    puts "\n" + "=" * 60
    puts "✅ Importación completada!"
    puts "\n📊 Resumen final:"
    Technology.all.each do |tech|
      puts "  #{tech.icon} #{tech.name}: #{tech.commands.count} comandos"
    end
    puts "\n  📦 Total: #{Command.count} comandos"
    puts "=" * 60
  end
end
