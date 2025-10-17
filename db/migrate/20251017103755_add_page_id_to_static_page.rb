class AddPageIdToStaticPage < ActiveRecord::Migration[8.0]
  def change
    add_column :static_pages, :pageid, :string, null: true
  end
end
