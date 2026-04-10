class CategoriaController < ApplicationController
  before_action :authenticate_usuario!
  before_action :set_categoria, only: %i[ show update destroy ]

  # GET /categoria
  def index
    @pagy, @categorias = pagy(policy_scope(Categoria))

    render json: {
      categorias: CategoriaBlueprint.render_as_hash(@categorias),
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

  # GET /categoria/1
  def show
    authorize @categoria
    render json: CategoriaBlueprint.render(@categoria)
  end

  # POST /categoria
  def create
    @categoria = Categoria.new(categoria_params)
    authorize @categoria

    if @categoria.save
      render json: CategoriaBlueprint.render(@categoria), status: :created
    else
      render json: @categoria.errors, status: :unprocessable_content
    end
  end

  # PATCH/PUT /categoria/1
  def update
    authorize @categoria

    if @categoria.update(categoria_params)
      render json: CategoriaBlueprint.render(@categoria)
    else
      render json: @categoria.errors, status: :unprocessable_content
    end
  end

  # DELETE /categoria/1
  def destroy
    authorize @categoria
    @categoria.destroy!
  end

  private

  def set_categoria
    @categoria = Categoria.find(params.expect(:id))
  end

  def categoria_params
    params.expect(categoria: [ :nome, :usuario_id, :tipo_categoria_id ])
  end
end
