# frozen_string_literal: true

require_relative "event_router"
require_relative "console_handler"
require_relative "file_handler"
require_relative "stats_summary_handler"
require_relative "life_event"

router = EventRouter.new([
  ConsoleHandler.new,
  FileHandler.new("life_track.log"),
  StatsSummaryHandler.new
])

next_id = 1

def prompt(message)
  print message
  gets&.chomp
end

puts "=== LifeTrack ==="

loop do
  puts
  puts "1. Log a work session"
  puts "2. Log a study session"
  puts "3. Log an exercise session"
  puts "4. Log a meal"
  puts "5. Exit"

  choice = prompt("\nChoose an option: ")
  break if choice.nil? || choice == "5"

  type = case choice
         when "1" then "work"
         when "2" then "study"
         when "3" then "exercise"
         when "4" then "meal"
         else
           puts "Invalid option. Please choose 1-5."
           next
         end

  description = prompt("Description: ")&.strip
  if description.nil? || description.empty?
    puts "Description cannot be empty."
    next
  end

  duration_input = prompt("Duration (minutes): ")
  duration = duration_input.to_i
  if duration_input.nil? || duration_input.strip.empty? || duration <= 0
    puts "Duration must be a positive number."
    next
  end

  event = LifeEvent.new(
    id: next_id,
    type: type,
    description: description,
    duration: duration
  )

  router.dispatch(event)
  puts "✓ Event logged."
  next_id += 1
end

puts "Goodbye!"
