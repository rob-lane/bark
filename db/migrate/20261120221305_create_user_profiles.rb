class CreateUserProfiles < ActiveRecord::Migration[7.2]
  def change
    create_table :user_profiles, id: :uuid do |t|
      t.string :first_name
      t.string :last_name
      t.text :description
      t.references :user, null: false, foreign_key: true, type: :uuid, index: { unique: true }

      t.timestamps
    end
  end
end
