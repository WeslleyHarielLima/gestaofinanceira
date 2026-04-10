class Categoria < ApplicationRecord
  belongs_to :usuario
  belongs_to :tipo_categoria
end
