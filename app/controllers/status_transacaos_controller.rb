class StatusTransacaosController < ApplicationController
  before_action :set_status_transacao, only: %i[ show update destroy ]

  # GET /status_transacaos
  def index
    @status_transacaos = StatusTransacao.all

    render json: @status_transacaos
  end

  # GET /status_transacaos/1
  def show
    render json: @status_transacao
  end

  # POST /status_transacaos
  def create
    @status_transacao = StatusTransacao.new(status_transacao_params)

    if @status_transacao.save
      render json: @status_transacao, status: :created, location: @status_transacao
    else
      render json: @status_transacao.errors, status: :unprocessable_content
    end
  end

  # PATCH/PUT /status_transacaos/1
  def update
    if @status_transacao.update(status_transacao_params)
      render json: @status_transacao
    else
      render json: @status_transacao.errors, status: :unprocessable_content
    end
  end

  # DELETE /status_transacaos/1
  def destroy
    @status_transacao.destroy!
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_status_transacao
      @status_transacao = StatusTransacao.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def status_transacao_params
      params.expect(status_transacao: [ :nome ])
    end
end
