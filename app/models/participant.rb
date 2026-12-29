class Participant < ApplicationRecord
  has_secure_token
  belongs_to :game
  belongs_to :receiver, class_name: "Participant"

  validates :name, presence: true, length: { maximum: 50 }

  def to_param = token
end
