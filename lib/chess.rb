require_relative 'board'
require_relative 'player'
require_relative 'save_load'

class Chess
  def initialize
    @board = Board.new
    @players = [
      Player.new('White', :white),
      Player.new('Black', :black)
    ]
    @current_player = @players.first
  end

  def start
    puts "Welcome to Command Line Chess!"
    loop do
      @board.display
      puts "#{@current_player.name}'s turn (#{@current_player.color})"
      puts "Enter move (e.g. e2 e4) or 'save':"

      input = gets.chomp
      if input == 'save'
        SaveLoad.save(@board, @current_player)
        next
      end

      from, to = input.split
      if @board.move_piece(from, to, @current_player.color)
        switch_player
      else
        puts "Illegal move. Try again."
      end
    end
  end

  private

  def switch_player
    @current_player = @players.rotate!.first
  end
end
