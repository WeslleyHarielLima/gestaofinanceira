class CreateTiposCategorias < ActiveRecord::Migration[8.1]
  def change
    create_table :tipo_categoria , id: :uuid do |t|
      t.string :nome
      t.timestamps
    end
    
    add_index :tipo_categoria, :nome, unique: true

  end
end
