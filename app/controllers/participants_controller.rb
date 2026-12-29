class ParticipantsController < ApplicationController
  def show
    @participant = Participant.find_by!(token: params[:token])
  end
end
