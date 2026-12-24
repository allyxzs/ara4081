# Command-line demo for ARA 4081 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4081"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4081.summary(lang)
puts Ara4081.privacy_note(lang)
puts
puts "== Ideas =="
Ara4081::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4081.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4081.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4081.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4081::Task.new("venue", true), Ara4081::Task.new("cake")]
guests = [Ara4081::Guest.new("Ana", 1, true), Ara4081::Guest.new("Bob", 1)]
moments = [Ara4081::Moment.new("19:00", "arrival"), Ara4081::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4081.tasks_done(tasks)}/#{tasks.size} (#{Ara4081.progress(Ara4081.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4081.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4081.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4081.budget_share(195.5, guests.size)}"
puts Ara4081.retrospective(moments, lang)
puts Ara4081.welcome("Allyson", lang)
