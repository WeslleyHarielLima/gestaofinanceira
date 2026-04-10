class CreateFrequencias < ActiveRecord::Migration[8.1]
  def change
    create_table :frequencia , id: :uuid do |t|
      t.string :nome
      t.timestamps

      
    end
    add_index :frequencia, :nome, unique: true
  end
end
