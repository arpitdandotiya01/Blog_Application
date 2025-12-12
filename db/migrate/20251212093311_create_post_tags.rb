class CreatePostTags < ActiveRecord::Migration[8.1]
  def change
    create_table :post_tags do |t|
      t.string :post
      t.string :references
      t.references :tag, null: false, foreign_key: true

      t.timestamps
    end
  end
end
