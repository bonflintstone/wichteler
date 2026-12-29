class GamesController < ApplicationController
  rate_limit to: 10, within: 1.minute, only: :create

  def new
    @game = Game.new
  end

  # The organiser's page: lists every participant's personal link.
  def show
    @game = Game.find_by!(token: params[:token])
  end

  def create
    @game = CreateGameService.call(game_params)

    if @game.persisted?
      redirect_to @game
    else
      render :new, status: :unprocessable_entity
    end
  end

  private

  def game_params
    params.fetch(:game, {}).permit(:name, :participant_names)
  end
end
