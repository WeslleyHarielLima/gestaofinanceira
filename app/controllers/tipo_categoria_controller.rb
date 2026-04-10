class TipoCategoriaController < ApplicationController
  before_action :set_tipo_categoria, only: %i[ show update destroy ]

  # GET /tipo_categoria
  def index
    @tipo_categoria = TipoCategoria.all

    render json: @tipo_categoria
  end

  # GET /tipo_categoria/1
  def show
    render json: @tipo_categoria
  end

  # POST /tipo_categoria
  def create
    @tipo_categoria = TipoCategoria.new(tipo_categoria_params)

    if @tipo_categoria.save
      render json: @tipo_categoria, status: :created, location: @tipo_categoria
    else
      render json: @tipo_categoria.errors, status: :unprocessable_content
    end
  end

  # PATCH/PUT /tipo_categoria/1
  def update
    if @tipo_categoria.update(tipo_categoria_params)
      render json: @tipo_categoria
    else
      render json: @tipo_categoria.errors, status: :unprocessable_content
    end
  end

  # DELETE /tipo_categoria/1
  def destroy
    @tipo_categoria.destroy!
  end

  private
    def set_tipo_categoria
      @tipo_categoria = TipoCategoria.find(params.expect(:id))
    end

    def tipo_categoria_params
      params.expect(tipo_categoria: [ :nome ])
    end
end
