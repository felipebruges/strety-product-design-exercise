class AddNameAndPositionToBookmarks < ActiveRecord::Migration[8.1]
  def change
    add_column :bookmarks, :name, :string, default: "Untitled", null: false
    add_column :bookmarks, :position, :integer, default: 0, null: false
  end
end
