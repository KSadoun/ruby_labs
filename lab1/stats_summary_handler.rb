# frozen_string_literal: true

require_relative "handler"

class StatsSummaryHandler < Handler
  def initialize
    @events = []
    at_exit { print_summary }
  end

  def handle(event)
    @events << event
  end

  private

  def print_summary
    return if @events.empty?

    total_duration = @events.sum(&:duration)
    event_counts = @events.each_with_object(Hash.new(0)) do |event, counts|
      counts[event.type] += 1
    end

    puts "\n=== LifeTrack Summary ==="
    puts "Events logged: #{@events.size}"
    puts "Total duration: #{total_duration} minutes"
    event_counts.each do |type, count|
      puts "  #{type.upcase}: #{count}"
    end
  end
end
