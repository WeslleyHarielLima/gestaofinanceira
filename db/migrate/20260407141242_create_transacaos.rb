class CreateTransacaos < ActiveRecord::Migration[8.1]
  def change
    create_table :transacaos, id: :uuid do |t|
      t.string :descricao
      t.decimal :valor, precision: 15, scale: 2, default: 0.0
      t.date :data
      
      # 1. Ajuste para 'contas' (plural)
      t.references :conta, null: false, 
                   foreign_key: { to_table: :contas }, 
                   type: :uuid
      
      # 2. Ajuste para 'categorias' (plural)
      t.references :categoria, null: false, 
                   foreign_key: { to_table: :categorias }, 
                   type: :uuid
      
      # 3. Ajuste para 'status_transacaos' (plural)
      t.references :status_transacao, null: false, 
                   foreign_key: { to_table: :status_transacaos }, 
                   type: :uuid
                   
      # 4. Ajuste para 'frequencia' (singular - conforme seu log anterior)
      t.references :frequencia, null: false, 
                   foreign_key: { to_table: :frequencia }, 
                   type: :uuid

      t.timestamps
    end
  end
end