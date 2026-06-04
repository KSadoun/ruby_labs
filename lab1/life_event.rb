# frozen_string_literal: true

require_relative "type_validator"

class LifeEvent
  attr_reader :id, :type, :description, :duration, :created_at

  def initialize(id:, type:, description:, duration:, created_at: Time.now)
    @id = id
    @type = TypeValidator.validate!(type)
    @description = description
    @duration = duration
    @created_at = created_at
  end
end
