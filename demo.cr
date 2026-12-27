# Command-line demo for ARA 5237 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5237"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5237.summary(lang)
puts Ara5237.privacy_note(lang)
puts
puts "== Ideas =="
Ara5237::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5237.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5237.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5237.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5237::Task.new("venue", true), Ara5237::Task.new("cake")]
guests = [Ara5237::Guest.new("Ana", 1, true), Ara5237::Guest.new("Bob", 1)]
moments = [Ara5237::Moment.new("19:00", "arrival"), Ara5237::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5237.tasks_done(tasks)}/#{tasks.size} (#{Ara5237.progress(Ara5237.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5237.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5237.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5237.budget_share(195.5, guests.size)}"
puts Ara5237.retrospective(moments, lang)
puts Ara5237.welcome("Allyson", lang)
