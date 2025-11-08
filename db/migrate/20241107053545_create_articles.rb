class CreateArticles < ActiveRecord::Migration[7.0]
  def change
    create_table :articles do |t|
      t.string :title, null: false
      t.text :content
      t.string :slug, null: false
      t.boolean :published, default: true
      t.string :topic
      t.text :summary

      t.timestamps
    end
    
    add_index :articles, :slug, unique: true
    add_index :articles, :published
    add_index :articles, :topic
  end
end