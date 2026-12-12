class CreateUsuarios < ActiveRecord::Migration[8.1]
  def change
    create_table :usuarios do |t|
      t.string :name
      t.integer :idade
      t.boolean :ativo

      t.timestamps
    end
  end
end
