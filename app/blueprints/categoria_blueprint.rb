class CategoriaBlueprint < Blueprinter::Base
  identifier :id

  field :nome

  association :tipo_categoria, blueprint: TipoCategoriaBlueprint
end
