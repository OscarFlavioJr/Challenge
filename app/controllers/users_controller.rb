class UsersController < ApplicationController
  before_action :set_user, only: %i[ show update destroy ]

  # GET /users
  def index
    @users = User.all

    render json: @users
  end

  # GET /users/1
  def show
    render json: @user
  end

  # POST /users
  def create
    @user = User.new(user_params)

    if @user.save
      render json: @user, status: :created, location: @user
    else
      render json: @user.errors, status: :unprocessable_content
    end
  end

  # PATCH/PUT /users/1
  def update
    if @user.update(user_params)
      render json: @user
    else
      render json: @user.errors, status: :unprocessable_content
    end
  end

  # DELETE /users/1
  def destroy
    @user.destroy!
  end


  def play 
    winner = User.find(params[:winner_id])
    loser = User.find(params[:loser_id])

    ActiveRecord::Base.transaction do
      winner.score += 30
      winner.games += 1
      winner.wins += 1
      winner.save!


      loser.score -= 10
      loser.score = 0 if loser.score < 10
      loser.games += 1
      loser.loss += 1
      loser.save
    end

    render json: {
       message: "Partida registrada com sucesso",
      winner: winner,
      loser: loser
  }
  rescue ActiveRecord::RecordNotFound
  render json: { error: "Usuário não encontrado" }, status: :not_found
  end
      

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_user
      @user = User.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def user_params
      params.expect(user: [ :name, :score, :games, :wins, :loss ])
    end
end
