# Command-line demo for ARA 5586 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5586"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5586.summary(lang)
puts Ara5586.privacy_note(lang)
puts
puts "== Ideas =="
Ara5586::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5586.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5586.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5586.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5586::Task.new("venue", true), Ara5586::Task.new("cake")]
guests = [Ara5586::Guest.new("Ana", 1, true), Ara5586::Guest.new("Bob", 1)]
moments = [Ara5586::Moment.new("19:00", "arrival"), Ara5586::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5586.tasks_done(tasks)}/#{tasks.size} (#{Ara5586.progress(Ara5586.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5586.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5586.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5586.budget_share(195.5, guests.size)}"
puts Ara5586.retrospective(moments, lang)
puts Ara5586.welcome("Allyson", lang)
