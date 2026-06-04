# frozen_string_literal: true

class EventRouter
  def initialize(handlers = [])
    @handlers = handlers
  end

  def register(handler)
    @handlers << handler
  end

  def dispatch(event)
    @handlers.each { |handler| handler.handle(event) }
  end
end
