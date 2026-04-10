class TransacaoPolicy < ApplicationPolicy
  class Scope < ApplicationPolicy::Scope
    def resolve
      scope.joins(:conta).where(contas: { usuario_id: user.id })
    end
  end

  def index?   = true
  def show?    = record.conta.usuario_id == user.id
  def create?  = true
  def update?  = record.conta.usuario_id == user.id
  def destroy? = record.conta.usuario_id == user.id
end
