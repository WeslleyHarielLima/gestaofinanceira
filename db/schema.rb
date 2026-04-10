# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.1].define(version: 2026_04_07_170801) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "categorias", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "nome", null: false
    t.uuid "tipo_categoria_id", null: false
    t.datetime "updated_at", null: false
    t.uuid "usuario_id", null: false
    t.index ["tipo_categoria_id"], name: "index_categorias_on_tipo_categoria_id"
    t.index ["usuario_id"], name: "index_categorias_on_usuario_id"
  end

  create_table "contas", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "nome", null: false
    t.decimal "saldo", precision: 15, scale: 2, default: "0.0"
    t.uuid "tipo_conta_id", null: false
    t.datetime "updated_at", null: false
    t.uuid "usuario_id", null: false
    t.index ["tipo_conta_id"], name: "index_contas_on_tipo_conta_id"
    t.index ["usuario_id"], name: "index_contas_on_usuario_id"
  end

  create_table "frequencia", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "nome"
    t.datetime "updated_at", null: false
    t.index ["nome"], name: "index_frequencia_on_nome", unique: true
  end

  create_table "jwt_denylists", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.datetime "exp"
    t.string "jti"
    t.datetime "updated_at", null: false
    t.index ["jti"], name: "index_jwt_denylists_on_jti"
  end

  create_table "status_transacaos", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "nome", null: false
    t.datetime "updated_at", null: false
    t.index ["nome"], name: "index_status_transacaos_on_nome", unique: true
  end

  create_table "tipo_categoria", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "nome"
    t.datetime "updated_at", null: false
    t.index ["nome"], name: "index_tipo_categoria_on_nome", unique: true
  end

  create_table "tipos_contas", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "nome", null: false
    t.datetime "updated_at", null: false
    t.index ["nome"], name: "index_tipos_contas_on_nome", unique: true
  end

  create_table "transacaos", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.uuid "categoria_id", null: false
    t.uuid "conta_id", null: false
    t.datetime "created_at", null: false
    t.date "data"
    t.string "descricao"
    t.uuid "frequencia_id", null: false
    t.uuid "status_transacao_id", null: false
    t.datetime "updated_at", null: false
    t.decimal "valor", precision: 15, scale: 2, default: "0.0"
    t.index ["categoria_id"], name: "index_transacaos_on_categoria_id"
    t.index ["conta_id"], name: "index_transacaos_on_conta_id"
    t.index ["frequencia_id"], name: "index_transacaos_on_frequencia_id"
    t.index ["status_transacao_id"], name: "index_transacaos_on_status_transacao_id"
  end

  create_table "usuarios", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "email", default: "", null: false
    t.string "encrypted_password", default: "", null: false
    t.datetime "remember_created_at"
    t.datetime "reset_password_sent_at"
    t.string "reset_password_token"
    t.datetime "updated_at", null: false
    t.index ["email"], name: "index_usuarios_on_email", unique: true
    t.index ["reset_password_token"], name: "index_usuarios_on_reset_password_token", unique: true
  end

  add_foreign_key "categorias", "tipo_categoria"
  add_foreign_key "categorias", "usuarios"
  add_foreign_key "contas", "tipos_contas", column: "tipo_conta_id"
  add_foreign_key "contas", "usuarios"
  add_foreign_key "transacaos", "categorias"
  add_foreign_key "transacaos", "contas"
  add_foreign_key "transacaos", "frequencia"
  add_foreign_key "transacaos", "status_transacaos"
end
