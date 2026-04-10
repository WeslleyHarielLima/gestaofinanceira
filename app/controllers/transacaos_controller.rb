class TransacaosController < ApplicationController
  before_action :authenticate_usuario!
  before_action :set_transacao, only: %i[ show update destroy ]

  # GET /transacaos
  def index
    @pagy, @transacaos = pagy(policy_scope(Transacao))

    render json: {
      transacoes: TransacaoBlueprint.render_as_hash(@transacaos),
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

  # GET /transacaos/1
  def show
    authorize @transacao
    render json: TransacaoBlueprint.render(@transacao)
  end

  # POST /transacaos
  def create
    @transacao = Transacao.new(transacao_params)
    authorize @transacao

    if @transacao.save
      render json: TransacaoBlueprint.render(@transacao), status: :created
    else
      render json: @transacao.errors, status: :unprocessable_content
    end
  end

  # PATCH/PUT /transacaos/1
  def update
    authorize @transacao

    if @transacao.update(transacao_params)
      render json: TransacaoBlueprint.render(@transacao)
    else
      render json: @transacao.errors, status: :unprocessable_content
    end
  end

  # DELETE /transacaos/1
  def destroy
    authorize @transacao
    @transacao.destroy!
  end

  private

  def set_transacao
    @transacao = Transacao.find(params.expect(:id))
  end

  def transacao_params
    params.expect(transacao: [ :descricao, :valor, :data, :conta_id, :categoria_id, :status_transacao_id, :frequencia_id ])
  end
end
