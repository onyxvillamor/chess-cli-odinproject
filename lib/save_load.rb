require 'yaml'

class SaveLoad
  def self.save(board, current_player)
    data = {
      board: board,
      current_player: current_player
    }
    File.write('saves/game.yml', YAML.dump(data))
    puts "Game saved."
  end
end
