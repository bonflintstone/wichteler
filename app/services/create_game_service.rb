class CreateGameService
  # Refuse to even split absurdly long input.
  MAX_INPUT_LENGTH = 5_000

  # Returns the game; check `persisted?` / `errors` to see whether it was saved.
  def self.call(params)
    raw_names = params[:participant_names].to_s
    game = Game.new(name: params[:name], participant_names: raw_names.first(MAX_INPUT_LENGTH))

    if raw_names.length > MAX_INPUT_LENGTH
      game.errors.add(:participant_names, "is too long")
      return game
    end

    names = raw_names.split(",").map(&:strip).reject(&:empty?).shuffle

    participants = names.map { Participant.new(name: _1, game:) }
    participants.each_with_index { |participant, i| participant.receiver = participants[(i + 1) % participants.length] }

    game.participants = participants.shuffle

    game.save
    game
  end
end
