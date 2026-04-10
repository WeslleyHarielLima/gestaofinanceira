class CreateTiposContas < ActiveRecord::Migration[8.1]
  def change
    create_table :tipos_contas, id: :uuid do |t|
      t.string :nome, null: false

      t.timestamps
    end

    add_index :tipos_contas, :nome, unique: true
  end
end