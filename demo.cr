# Command-line demo for ARA 4413 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4413"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4413.summary(lang)
puts Ara4413.privacy_note(lang)
puts
puts "== Ideas =="
Ara4413::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4413.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4413.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4413.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4413::Task.new("venue", true), Ara4413::Task.new("cake")]
guests = [Ara4413::Guest.new("Ana", 1, true), Ara4413::Guest.new("Bob", 1)]
moments = [Ara4413::Moment.new("19:00", "arrival"), Ara4413::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4413.tasks_done(tasks)}/#{tasks.size} (#{Ara4413.progress(Ara4413.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4413.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4413.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4413.budget_share(195.5, guests.size)}"
puts Ara4413.retrospective(moments, lang)
puts Ara4413.welcome("Allyson", lang)
