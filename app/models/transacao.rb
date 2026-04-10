class Transacao < ApplicationRecord
  belongs_to :conta
  belongs_to :categoria
  belongs_to :status_transacao
  belongs_to :frequencia
end
