class CreateStatusTransacaos < ActiveRecord::Migration[8.1]
  def change
   
    create_table :status_transacaos, id: :uuid do |t|

      t.string :nome, null: false
      t.timestamps
    end
    add_index :status_transacaos, :nome, unique: true
  end
end