namespace :import do
  desc "Import commands from markdown files"
  task commands: :environment do
    puts "🚀 Importando comandos desde archivos .md..."

    # Configuración de tecnologías y archivos
    technologies_config = {
      "Git & GitHub" => {
        file: "git-commands.md",
        icon: "🔀",
        description: "Control de versiones y colaboración"
      },
      "Ruby on Rails" => {
        file: "rails-commands.md",
        icon: "🚂",
        description: "Framework de desarrollo web"
      },
      "Docker" => {
        file: "docker-commands.md",
        icon: "🐳",
        description: "Contenedores y orquestación"
      },
      "SQL" => {
        file: "sql-queries.md",
        icon: "🗄️",
        description: "Consultas de base de datos"
      }
    }

    technologies_config.each do |tech_name, config|
      file_path = Rails.root.join(config[:file])

      unless File.exist?(file_path)
        puts "⚠️  Archivo no encontrado: #{config[:file]}"
        next
      end

      puts "\n📘 Procesando #{tech_name}..."

      # Buscar o crear tecnología
      technology = Technology.find_or_create_by!(name: tech_name) do |t|
        t.description = config[:description]
        t.icon = config[:icon]
      end

      # Leer archivo
      content = File.read(file_path)

      # Extraer bloques de código y sus contextos
      current_category = "General"
      lines = content.split("\n")
      i = 0
      commands_added = 0

      while i < lines.length
        line = lines[i]

        # Detectar categorías (títulos con ##)
        if line.match?(/^##\s+/)
          current_category = line.gsub(/^##\s+[📋🌿💾🔄🔀↩️🏷️🔍🗑️🔐🏗️🖥️🗄️📦🏗️🌐💾🧹📝🚀🔍💡📊🔧📊🔌🚀📧🔍💡🎯🛣️🧪📦🗑️🏗️🔧🗑️📇🔍🎯🔒💡🚀]*\s*/, '').strip
          i += 1
          next
        end

        # Detectar inicio de bloque de código
        if line.match?(/^```/)
          # Buscar comentario antes del bloque como título
          title_line = i - 2 >= 0 ? lines[i - 2].strip : ""
          description = ""

          # Extraer título del comentario
          if title_line.start_with?("#")
            title = title_line.gsub(/^#+\s*/, '').strip
          else
            title = ""
          end

          # Capturar código
          i += 1
          code_lines = []

          while i < lines.length && !lines[i].match?(/^```/)
            code_line = lines[i]

            # Si es un comentario inline, extraer el título
            if code_line.match?(/^#\s+[A-Z]/) && title.empty?
              title = code_line.gsub(/^#\s+/, '').strip
              i += 1
              next
            end

            # Si es un comentario de descripción después del comando
            if code_line.start_with?("#") && !code_lines.empty? && description.empty?
              description = code_line.gsub(/^#\s+/, '').strip
            elsif !code_line.strip.empty?
              code_lines << code_line
            end

            i += 1
          end

          code = code_lines.join("\n").strip

          # Crear comando si tiene código
          if code.present? && title.present?
            technology.commands.find_or_create_by!(
              title: title,
              code: code
            ) do |cmd|
              cmd.description = description.present? ? description : nil
              cmd.category = current_category
            end
            commands_added += 1
          end
        end

        i += 1
      end

      puts "  ✓ #{commands_added} comandos importados para #{tech_name}"
      puts "  Total en #{tech_name}: #{technology.commands.count} comandos"
    end

    puts "\n✅ Importación completada!"
    puts "\n📊 Resumen final:"
    Technology.all.each do |tech|
      puts "  #{tech.icon} #{tech.name}: #{tech.commands.count} comandos"
    end
    puts "\n  Total: #{Command.count} comandos"
  end
end
