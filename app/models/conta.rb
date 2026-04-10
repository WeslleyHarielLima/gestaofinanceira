class Conta < ApplicationRecord
  self.table_name = "contas"

  belongs_to :usuario
  belongs_to :tipo_conta
  has_many :transacaos, dependent: :destroy
end
