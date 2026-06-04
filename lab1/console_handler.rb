# frozen_string_literal: true

require_relative "handler"

class ConsoleHandler < Handler
  def handle(event)
    puts format_event(event)
  end

  private

  def format_event(event)
    "[#{event.created_at.strftime('%Y-%m-%d %H:%M')}] #{event.type.upcase} — #{event.description} (#{event.duration} min)"
  end
end
