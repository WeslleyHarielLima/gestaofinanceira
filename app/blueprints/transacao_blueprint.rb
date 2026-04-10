class TransacaoBlueprint < Blueprinter::Base
  identifier :id

  fields :descricao, :valor, :data

  association :conta, blueprint: ContaBlueprint
  association :categoria, blueprint: CategoriaBlueprint
  association :status_transacao, blueprint: StatusTransacaoBlueprint
  association :frequencia, blueprint: FrequenciaBlueprint
end
