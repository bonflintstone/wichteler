# Games and participants were reachable by sequential id. Give every row an
# unguessable token; the app now looks records up by token only.
class AddTokensToGamesAndParticipants < ActiveRecord::Migration[8.1]
  class MigrationGame < ActiveRecord::Base
    self.table_name = "games"
  end

  class MigrationParticipant < ActiveRecord::Base
    self.table_name = "participants"
  end

  def up
    add_column :games, :token, :string
    add_column :participants, :token, :string

    [ MigrationGame, MigrationParticipant ].each do |model|
      model.reset_column_information
      model.find_each { |record| record.update_columns(token: SecureRandom.base58(24)) }
    end

    change_column_null :games, :token, false
    change_column_null :participants, :token, false
    add_index :games, :token, unique: true
    add_index :participants, :token, unique: true
  end

  def down
    remove_column :games, :token
    remove_column :participants, :token
  end
end
