class CategoriaPolicy < ApplicationPolicy
  class Scope < ApplicationPolicy::Scope
    def resolve
      scope.where(usuario_id: user.id)
    end
  end

  def index?   = true
  def show?    = record.usuario_id == user.id
  def create?  = true
  def update?  = record.usuario_id == user.id
  def destroy? = record.usuario_id == user.id
end
