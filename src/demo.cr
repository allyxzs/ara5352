# Command-line demo for ARA 5352 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5352"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5352.summary(lang)
puts Ara5352.privacy_note(lang)
puts
puts "== Ideas =="
Ara5352::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5352.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5352.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5352.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5352::Task.new("venue", true), Ara5352::Task.new("cake")]
guests = [Ara5352::Guest.new("Ana", 1, true), Ara5352::Guest.new("Bob", 1)]
moments = [Ara5352::Moment.new("19:00", "arrival"), Ara5352::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5352.tasks_done(tasks)}/#{tasks.size} (#{Ara5352.progress(Ara5352.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5352.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5352.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5352.budget_share(195.5, guests.size)}"
puts Ara5352.retrospective(moments, lang)
puts Ara5352.welcome("Allyson", lang)
