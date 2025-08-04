class CreateMovies < ActiveRecord::Migration[8.0]
  def change
    create_table :movies do |t|
      t.string :title
      t.text :description
      t.date :release_date
      t.string :genre
      t.string :poster_url
      t.decimal :rating
      t.string :trailer_url
      t.integer :duration

      t.timestamps
    end
  end
end
