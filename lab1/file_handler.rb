# frozen_string_literal: true

require_relative "handler"

class FileHandler < Handler
  def initialize(log_path)
    @log_path = log_path
  end

  def handle(event)
    File.open(@log_path, "a") do |file|
      file.puts(format_event(event))
    end
  end

  private

  def format_event(event)
    "[#{event.created_at.strftime("%Y-%m-%d %H:%M")}] #{event.type.upcase} — #{event.description} (#{event.duration} min)"
  end
end
