# db/migrate/XXXX_backfill_and_lock_beer_counters.rb
class BackfillAndLockBeerCounters < ActiveRecord::Migration[7.2]
  def up
    execute "UPDATE beers SET likes_count = 0 WHERE likes_count IS NULL"
    execute "UPDATE beers SET favorites_count = 0 WHERE favorites_count IS NULL"
    execute "UPDATE beers SET ratings_count = 0 WHERE ratings_count IS NULL"
    execute "UPDATE beers SET comments_count = 0 WHERE comments_count IS NULL"

    change_column_default :beers, :likes_count,     0
    change_column_default :beers, :favorites_count, 0
    change_column_default :beers, :ratings_count,   0
    change_column_default :beers, :comments_count,  0

    change_column_null :beers, :likes_count,     false
    change_column_null :beers, :favorites_count, false
    change_column_null :beers, :ratings_count,   false
    change_column_null :beers, :comments_count,  false
  end

  def down
    change_column_null :beers, :likes_count,     true
    change_column_null :beers, :favorites_count, true
    change_column_null :beers, :ratings_count,   true
    change_column_null :beers, :comments_count,  true

    change_column_default :beers, :likes_count,     nil
    change_column_default :beers, :favorites_count, nil
    change_column_default :beers, :ratings_count,   nil
    change_column_default :beers, :comments_count,  nil
  end
end
