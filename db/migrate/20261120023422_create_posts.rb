class CreatePosts < ActiveRecord::Migration[7.2]
  def change
    create_table :posts, id: :uuid do |t|
      t.string :title
      t.text :body
      t.boolean :published, default: false
      t.integer :user_id, null: false, index: true

      t.timestamps
    end
  end
end
