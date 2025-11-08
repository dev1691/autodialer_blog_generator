class CreateCalls < ActiveRecord::Migration[7.0]
  def change
    create_table :calls do |t|
      t.string :phone_number, null: false
      t.integer :status, default: 0
      t.string :twilio_sid
      t.integer :duration
      t.boolean :picked_up, default: false
      t.text :notes

      t.timestamps
    end
    
    add_index :calls, :phone_number
    add_index :calls, :status
    add_index :calls, :twilio_sid
  end
end