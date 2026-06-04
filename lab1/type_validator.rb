# frozen_string_literal: true

class TypeValidator
  VALID_TYPES = %w[work study exercise meal].freeze

  def self.validate!(type)
    normalized = type.to_s.strip.downcase
    return normalized if VALID_TYPES.include?(normalized)

    raise ArgumentError, "Invalid type: #{type}. Allowed: #{VALID_TYPES.join(", ")}"
  end
end
