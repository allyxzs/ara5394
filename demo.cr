# Command-line demo for ARA 5394 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5394"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5394.summary(lang)
puts Ara5394.privacy_note(lang)
puts
puts "== Ideas =="
Ara5394::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5394.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5394.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5394.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5394::Task.new("venue", true), Ara5394::Task.new("cake")]
guests = [Ara5394::Guest.new("Ana", 1, true), Ara5394::Guest.new("Bob", 1)]
moments = [Ara5394::Moment.new("19:00", "arrival"), Ara5394::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5394.tasks_done(tasks)}/#{tasks.size} (#{Ara5394.progress(Ara5394.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5394.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5394.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5394.budget_share(195.5, guests.size)}"
puts Ara5394.retrospective(moments, lang)
puts Ara5394.welcome("Allyson", lang)
