# Command-line demo for ARA 5775 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5775"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5775.summary(lang)
puts Ara5775.privacy_note(lang)
puts
puts "== Ideas =="
Ara5775::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5775.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5775.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5775.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5775::Task.new("venue", true), Ara5775::Task.new("cake")]
guests = [Ara5775::Guest.new("Ana", 1, true), Ara5775::Guest.new("Bob", 1)]
moments = [Ara5775::Moment.new("19:00", "arrival"), Ara5775::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5775.tasks_done(tasks)}/#{tasks.size} (#{Ara5775.progress(Ara5775.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5775.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5775.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5775.budget_share(195.5, guests.size)}"
puts Ara5775.retrospective(moments, lang)
puts Ara5775.welcome("Allyson", lang)
