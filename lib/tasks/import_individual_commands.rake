namespace :import do
  desc "Import ALL individual commands from markdown files"
  task individual_commands: :environment do
    puts "🚀 Importando comandos individuales desde archivos .md..."
    puts "=" * 70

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

    # Función para extraer comandos individuales
    def extract_individual_commands(file_path)
      return [] unless File.exist?(file_path)

      content = File.read(file_path)
      lines = content.split("\n")

      commands = []
      current_category = "General"
      i = 0

      while i < lines.length
        line = lines[i].strip

        # Detectar categoría
        if line.match?(/^##\s+/)
          current_category = line.gsub(/^##\s+/, '').gsub(/^[📋🌿💾🔄🔀↩️🏷️🔍🗑️🔐🏗️🖥️🗄️📦🌐💾🧹📝🚀🎯🛣️🧪🔧📊🔌📧💡🎲🎯🔒🔢📅🔤🔍➕✏️❌🔗🏗️🔧🗑️📇]+\s*/, '').strip
          i += 1
          next
        end

        # Detectar bloque de código
        if line.match?(/^```(bash|sql|dockerfile|yaml|ruby)$/)
          i += 1
          block_lines = []

          # Leer todo el bloque
          while i < lines.length && lines[i].strip != '```'
            block_lines << lines[i]
            i += 1
          end

          # Procesar el bloque línea por línea
          current_command = {
            title: "",
            code_lines: [],
            description: "",
            category: current_category
          }

          block_lines.each do |block_line|
            stripped = block_line.strip

            # Si es un comentario que parece título
            if stripped.match?(/^#\s+[A-Z]/) || stripped.match?(/^--\s+[A-Z]/)
              # Guardar comando anterior si existe
              if current_command[:code_lines].any?
                code = current_command[:code_lines].join("\n").strip
                title = current_command[:title].present? ? current_command[:title] : code.lines.first.to_s.strip[0..60]

                commands << {
                  title: title,
                  code: code,
                  description: current_command[:description],
                  category: current_category
                }
              end

              # Iniciar nuevo comando
              current_command = {
                title: stripped.gsub(/^(#|--)\s+/, ''),
                code_lines: [],
                description: "",
                category: current_category
              }
            elsif !stripped.empty? && !stripped.start_with?('#', '--')
              # Es una línea de código
              current_command[:code_lines] << block_line
            elsif stripped.start_with?('#', '--') && current_command[:code_lines].any?
              # Es descripción después del código
              current_command[:description] = stripped.gsub(/^(#|--)\s+/, '') if current_command[:description].empty?
            end
          end

          # Guardar último comando del bloque
          if current_command[:code_lines].any?
            code = current_command[:code_lines].join("\n").strip
            title = current_command[:title].present? ? current_command[:title] : code.lines.first.to_s.strip[0..60]

            commands << {
              title: title,
              code: code,
              description: current_command[:description],
              category: current_category
            }
          end
        end

        i += 1
      end

      commands
    end

    # Importar cada tecnología
    technologies_data = [
      { tech: git, file: "git-commands.md", name: "Git & GitHub" },
      { tech: rails_tech, file: "rails-commands.md", name: "Ruby on Rails" },
      { tech: docker, file: "docker-commands.md", name: "Docker" },
      { tech: sql, file: "sql-queries.md", name: "SQL" }
    ]

    technologies_data.each do |data|
      puts "\n📘 Importando #{data[:name]}..."

      commands = extract_individual_commands(Rails.root.join(data[:file]))

      commands.each_with_index do |cmd_data, index|
        begin
          data[:tech].commands.create!(cmd_data)
        rescue => e
          puts "  ⚠️  Error en comando #{index + 1}: #{e.message[0..80]}"
        end
      end

      puts "  ✓ #{data[:tech].commands.count} comandos importados"
    end

    puts "\n" + "=" * 70
    puts "✅ Importación completada!"
    puts "\n📊 Resumen final:"
    Technology.all.each do |tech|
      puts "  #{tech.icon} #{tech.name}: #{tech.commands.count} comandos"
    end
    puts "\n  📦 Total: #{Command.count} comandos"
    puts "=" * 70
  end
end
