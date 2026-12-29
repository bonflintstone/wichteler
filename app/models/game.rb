class Game < ApplicationRecord
  MIN_PARTICIPANTS = 2
  MAX_PARTICIPANTS = 50

  has_secure_token
  has_many :participants, dependent: :destroy

  # Raw comma-separated names from the form, kept so the form can be re-rendered.
  attribute :participant_names, :string

  validates :name, length: { maximum: 100 }
  validates :participants, length: {
    minimum: MIN_PARTICIPANTS, maximum: MAX_PARTICIPANTS,
    message: "must be between #{MIN_PARTICIPANTS} and #{MAX_PARTICIPANTS} names, separated by commas"
  }

  def to_param = token
end
