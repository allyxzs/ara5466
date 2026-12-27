# Command-line demo for ARA 5466 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5466"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5466.summary(lang)
puts Ara5466.privacy_note(lang)
puts
puts "== Ideas =="
Ara5466::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5466.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5466.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5466.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5466::Task.new("venue", true), Ara5466::Task.new("cake")]
guests = [Ara5466::Guest.new("Ana", 1, true), Ara5466::Guest.new("Bob", 1)]
moments = [Ara5466::Moment.new("19:00", "arrival"), Ara5466::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5466.tasks_done(tasks)}/#{tasks.size} (#{Ara5466.progress(Ara5466.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5466.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5466.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5466.budget_share(195.5, guests.size)}"
puts Ara5466.retrospective(moments, lang)
puts Ara5466.welcome("Allyson", lang)
