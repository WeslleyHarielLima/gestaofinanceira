class FrequenciaController < ApplicationController
  before_action :set_frequencia, only: %i[ show update destroy ]

  # GET /frequencia
  def index
    @frequencia = Frequencia.all

    render json: @frequencia
  end

  # GET /frequencia/1
  def show
    render json: @frequencia
  end

  # POST /frequencia
  def create
    @frequencia = Frequencia.new(frequencia_params)

    if @frequencia.save
      render json: @frequencia, status: :created, location: @frequencia
    else
      render json: @frequencia.errors, status: :unprocessable_content
    end
  end

  # PATCH/PUT /frequencia/1
  def update
    if @frequencia.update(frequencia_params)
      render json: @frequencia
    else
      render json: @frequencia.errors, status: :unprocessable_content
    end
  end

  # DELETE /frequencia/1
  def destroy
    @frequencia.destroy!
  end

  private
    def set_frequencia
      @frequencia = Frequencia.find(params.expect(:id))
    end

    def frequencia_params
      params.expect(frequencia: [ :nome ])
    end
end
