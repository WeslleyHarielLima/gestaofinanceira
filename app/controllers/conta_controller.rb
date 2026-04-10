class ContaController < ApplicationController
  before_action :authenticate_usuario!
  before_action :set_conta, only: %i[ show update destroy ]

  # GET /conta
  def index
    @pagy, @contas = pagy(policy_scope(Conta))

    render json: {
      contas: ContaBlueprint.render_as_hash(@contas),
      paginacao: {
        page: @pagy.page,
        limit: @pagy.limit,
        count: @pagy.count,
        pages: @pagy.pages,
        next: @pagy.next,
        prev: @pagy.prev
      }
    }
  end

  # GET /conta/1
  def show
    authorize @conta
    render json: ContaBlueprint.render(@conta)
  end

  # POST /conta
  def create
    @conta = Conta.new(conta_params)
    authorize @conta

    if @conta.save
      render json: ContaBlueprint.render(@conta), status: :created
    else
      render json: @conta.errors, status: :unprocessable_content
    end
  end

  # PATCH/PUT /conta/1
  def update
    authorize @conta

    if @conta.update(conta_params)
      render json: ContaBlueprint.render(@conta)
    else
      render json: @conta.errors, status: :unprocessable_content
    end
  end

  # DELETE /conta/1
  def destroy
    authorize @conta
    @conta.destroy!
  end

  private

  def set_conta
    @conta = Conta.find(params.expect(:id))
  end

  def conta_params
    params.expect(conta: [ :nome, :saldo, :usuario_id, :tipo_conta_id ])
  end
end
