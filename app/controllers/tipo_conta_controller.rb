class TipoContaController < ApplicationController
  before_action :set_tipo_conta, only: %i[ show update destroy ]

  # GET /tipo_conta
  def index
    @tipo_conta = TipoConta.all

    render json: @tipo_conta
  end

  # GET /tipo_conta/1
  def show
    render json: @tipo_conta
  end

  # POST /tipo_conta
  def create
    @tipo_conta = TipoConta.new(tipo_conta_params)

    if @tipo_conta.save
      render json: @tipo_conta, status: :created, location: @tipo_conta
    else
      render json: @tipo_conta.errors, status: :unprocessable_content
    end
  end

  # PATCH/PUT /tipo_conta/1
  def update
    if @tipo_conta.update(tipo_conta_params)
      render json: @tipo_conta
    else
      render json: @tipo_conta.errors, status: :unprocessable_content
    end
  end

  # DELETE /tipo_conta/1
  def destroy
    @tipo_conta.destroy!
  end

  private
    def set_tipo_conta
      @tipo_conta = TipoConta.find(params.expect(:id))
    end

    def tipo_conta_params
      params.expect(tipo_conta: [ :nome ])
    end
end
