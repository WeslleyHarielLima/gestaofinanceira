class CreateCategorias < ActiveRecord::Migration[8.1]
  def change
    create_table :categorias, id: :uuid do |t|
      t.string :nome, null: false
      t.references :usuario, null: false, foreign_key: true, type: :uuid
      
      # Adicionamos 'to_table' para ele achar a tabela no singular
      t.references :tipo_categoria, null: false, 
                   foreign_key: { to_table: :tipo_categoria }, 
                   type: :uuid

      t.timestamps
    end
  end
end