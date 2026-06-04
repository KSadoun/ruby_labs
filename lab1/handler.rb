# frozen_string_literal: true

class Handler
  def handle(_event)
    raise NotImplementedError, "Subclasses must implement handle(event)"
  end
end
