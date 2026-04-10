class ContaBlueprint < Blueprinter::Base
  identifier :id

  fields :nome, :saldo

  association :tipo_conta, blueprint: TipoContaBlueprint
end
