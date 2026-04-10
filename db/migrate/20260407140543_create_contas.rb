class CreateContas < ActiveRecord::Migration[8.1]
  def change
    create_table :contas, id: :uuid do |t|
      t.string :nome, null: false
      t.decimal :saldo, precision: 15, scale: 2, default: 0.0
      t.references :usuario, null: false, foreign_key: true, type: :uuid
      
      # Ajuste aqui para apontar para a tabela correta (provavelmente tipos_contas)
      t.references :tipo_conta, null: false, 
                   foreign_key: { to_table: :tipos_contas }, 
                   type: :uuid

      t.timestamps
    end
  end
end