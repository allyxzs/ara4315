# Command-line demo for ARA 4315 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4315"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4315.summary(lang)
puts Ara4315.privacy_note(lang)
puts
puts "== Ideas =="
Ara4315::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4315.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4315.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4315.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4315::Task.new("venue", true), Ara4315::Task.new("cake")]
guests = [Ara4315::Guest.new("Ana", 1, true), Ara4315::Guest.new("Bob", 1)]
moments = [Ara4315::Moment.new("19:00", "arrival"), Ara4315::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4315.tasks_done(tasks)}/#{tasks.size} (#{Ara4315.progress(Ara4315.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4315.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4315.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4315.budget_share(195.5, guests.size)}"
puts Ara4315.retrospective(moments, lang)
puts Ara4315.welcome("Allyson", lang)
