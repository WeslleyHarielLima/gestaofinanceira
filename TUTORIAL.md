# Tutorial: Paginação, Serialização e Pundit

Este tutorial é específico para o projeto `gestaofinanceira`. Siga a ordem abaixo — Pundit primeiro por segurança, depois paginação, depois serialização.

---

## 1. Pundit — Autorização

### O problema atual

Qualquer usuário autenticado pode acessar contas e transações de outros usuários. `Conta` pertence a `Usuario` e `Transacao` pertence a `Conta`, mas nenhum controller verifica isso.

### 1.1 Instalar a gem

No `Gemfile`, adicione:

```ruby
gem "pundit"
```

Depois rode:

```bash
bundle install
```

### 1.2 Incluir Pundit no ApplicationController

Em `app/controllers/application_controller.rb`:

```ruby
class ApplicationController < ActionController::API
  include Pundit::Authorization

  respond_to :json

  rescue_from Pundit::NotAuthorizedError, with: :user_not_authorized

  def session
    @_session ||= {}
  end

  private

  def user_not_authorized
    render json: { error: "Não autorizado" }, status: :forbidden
  end
end
```

### 1.3 Gerar a policy base

```bash
rails generate pundit:install
```

Isso cria `app/policies/application_policy.rb` com uma policy base.

### 1.4 Criar a policy de Conta

Crie o arquivo `app/policies/conta_policy.rb`:

```ruby
class ContaPolicy < ApplicationPolicy
  # Apenas contas que pertencem ao usuário atual
  class Scope < ApplicationPolicy::Scope
    def resolve
      scope.where(usuario_id: user.id)
    end
  end

  def index?  = true
  def show?   = record.usuario_id == user.id
  def create? = true
  def update? = record.usuario_id == user.id
  def destroy? = record.usuario_id == user.id
end
```

### 1.5 Criar a policy de Transacao

A transação não tem `usuario_id` direto — ela pertence a uma conta, que pertence ao usuário.

Crie `app/policies/transacao_policy.rb`:

```ruby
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
```

### 1.6 Criar a policy de Categoria

Categoria também tem `usuario_id`. Crie `app/policies/categoria_policy.rb`:

```ruby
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
```

### 1.7 Aplicar nos controllers

**ContaController** — troque `Conta.all` por `policy_scope` e adicione `authorize`:

```ruby
def index
  @conta = policy_scope(Conta)
  render json: @conta
end

def show
  authorize @conta
  render json: @conta
end

def create
  @conta = Conta.new(conta_params)
  authorize @conta
  # ... resto igual
end

def update
  authorize @conta
  # ... resto igual
end

def destroy
  authorize @conta
  # ... resto igual
end
```

**TransacaosController** — mesma lógica:

```ruby
def index
  @transacaos = policy_scope(Transacao)
  render json: @transacaos
end

def show
  authorize @transacao
  render json: @transacao
end

def create
  @transacao = Transacao.new(transacao_params)
  authorize @transacao
  # ... resto igual
end

def update
  authorize @transacao
  # ... resto igual
end

def destroy
  authorize @transacao
  # ... resto igual
end
```

**CategoriaController** — mesma lógica usando `policy_scope(Categoria)` e `authorize @categoria`.

### 1.8 Garantir que current_user está disponível

O Pundit usa `current_user` por padrão. Com Devise, ele já existe. Mas como o controller está em modo API puro sem `authenticate_user!`, adicione no `ApplicationController` ou em cada controller que precisar de autenticação:

```ruby
before_action :authenticate_user!
```

> Coloque esse `before_action` nos controllers que exigem login (ContaController, TransacaosController, CategoriaController).

---

## 2. Paginação com Pagy

### O problema atual

`Transacao.all` e `Conta.all` retornam todos os registros sem limite. Com muitos dados isso fica lento.

### 2.1 Instalar a gem

No `Gemfile`:

```ruby
gem "pagy"
```

```bash
bundle install
```

### 2.2 Incluir o backend no ApplicationController

```ruby
class ApplicationController < ActionController::API
  include Pagy::Backend
  # ... resto do código
end
```

### 2.3 Criar o initializer

Crie `config/initializers/pagy.rb`:

```ruby
require "pagy/extras/metadata"

Pagy::DEFAULT[:items] = 20  # registros por página
Pagy::DEFAULT[:max_pages] = 100
```

### 2.4 Aplicar no TransacaosController

```ruby
def index
  @pagy, @transacaos = pagy(policy_scope(Transacao))

  render json: {
    transacoes: @transacaos,
    paginacao: pagy_metadata(@pagy)
  }
end
```

A resposta vai incluir:

```json
{
  "transacoes": [...],
  "paginacao": {
    "page": 1,
    "items": 20,
    "count": 150,
    "pages": 8,
    "next": 2,
    "prev": null
  }
}
```

### 2.5 Aplicar no ContaController e CategoriaController

Mesma lógica — troque `Conta.all` por `pagy(policy_scope(Conta))` e retorne os metadados.

### 2.6 Uso na requisição

Para navegar entre páginas, passe o parâmetro `page` na query string:

```
GET /transacaos?page=2
GET /transacaos?page=3
```

---

## 3. Serialização com Blueprinter

### O problema atual

`render json: @transacao` expõe todos os campos da tabela sem controle. Não inclui dados das associações (nome da categoria, nome da conta, etc.) de forma estruturada.

### 3.1 Instalar a gem

No `Gemfile`:

```ruby
gem "blueprinter"
```

```bash
bundle install
```

### 3.2 Criar os blueprints

Crie a pasta `app/blueprints/`.

**`app/blueprints/usuario_blueprint.rb`**:

```ruby
class UsuarioBlueprint < Blueprinter::Base
  identifier :id

  fields :email
end
```

**`app/blueprints/conta_blueprint.rb`**:

```ruby
class ContaBlueprint < Blueprinter::Base
  identifier :id

  fields :nome, :saldo

  association :tipo_conta, blueprint: TipoContaBlueprint
end
```

> Crie um `TipoContaBlueprint` simples em `app/blueprints/tipo_conta_blueprint.rb` com `identifier :id` e `field :nome`.

**`app/blueprints/categoria_blueprint.rb`**:

```ruby
class CategoriaBlueprint < Blueprinter::Base
  identifier :id

  fields :nome

  association :tipo_categoria, blueprint: TipoCategoriaBlueprint
end
```

**`app/blueprints/transacao_blueprint.rb`**:

```ruby
class TransacaoBlueprint < Blueprinter::Base
  identifier :id

  fields :descricao, :valor, :data

  association :conta, blueprint: ContaBlueprint
  association :categoria, blueprint: CategoriaBlueprint
  association :status_transacao, blueprint: StatusTransacaoBlueprint
  association :frequencia, blueprint: FrequenciaBlueprint
end
```

> Crie blueprints simples para `StatusTransacao` e `Frequencia` (apenas `id` e `nome`).

### 3.3 Usar nos controllers

No `TransacaosController`:

```ruby
def index
  @pagy, @transacaos = pagy(policy_scope(Transacao))

  render json: {
    transacoes: TransacaoBlueprint.render_as_hash(@transacaos),
    paginacao: pagy_metadata(@pagy)
  }
end

def show
  authorize @transacao
  render json: TransacaoBlueprint.render(@transacao)
end

def create
  @transacao = Transacao.new(transacao_params)
  authorize @transacao
  if @transacao.save
    render json: TransacaoBlueprint.render(@transacao), status: :created
  else
    render json: @transacao.errors, status: :unprocessable_content
  end
end
```

No `ContaController`:

```ruby
def index
  @pagy, @contas = pagy(policy_scope(Conta))
  render json: {
    contas: ContaBlueprint.render_as_hash(@contas),
    paginacao: pagy_metadata(@pagy)
  }
end

def show
  authorize @conta
  render json: ContaBlueprint.render(@conta)
end
```

---

## Ordem de implementação recomendada

1. **Pundit** — sem isso, os dados estão expostos entre usuários
2. **Paginação** — sem isso, queries grandes vão travar
3. **Serialização** — refina o formato da resposta

---

## Dependências entre os três

- Pundit usa `policy_scope` — o Pagy recebe o scope filtrado pelo Pundit: `pagy(policy_scope(Transacao))`
- O Blueprinter serializa o resultado final que já foi filtrado e paginado
- Os três trabalham em camadas sobre a mesma query
