require_relative 'display'
require_relative 'piece'
require_relative 'pieces/pawn'
require_relative 'pieces/rook'
require_relative 'pieces/knight'
require_relative 'pieces/bishop'
require_relative 'pieces/queen'
require_relative 'pieces/king'

class Board
  attr_reader :grid

  def initialize
    @grid = Array.new(8) { Array.new(8) }
    setup_pieces
  end

  def display
    Display.render(@grid)
  end

  def move_piece(from, to, color)
    from_row, from_col = parse_position(from)
    to_row, to_col = parse_position(to)

    piece = @grid[from_row][from_col]
    return false if piece.nil? || piece.color != color

    if piece.valid_move?(from_row, from_col, to_row, to_col, @grid)
      @grid[to_row][to_col] = piece
      @grid[from_row][from_col] = nil
      true
    else
      false
    end
  end

  private

  def setup_pieces
    # Pawns
    8.times do |col|
      @grid[1][col] = Pawn.new(:black)
      @grid[6][col] = Pawn.new(:white)
    end

    # Rooks
    @grid[0][0] = Rook.new(:black)
    @grid[0][7] = Rook.new(:black)
    @grid[7][0] = Rook.new(:white)
    @grid[7][7] = Rook.new(:white)

    # Knights
    @grid[0][1] = Knight.new(:black)
    @grid[0][6] = Knight.new(:black)
    @grid[7][1] = Knight.new(:white)
    @grid[7][6] = Knight.new(:white)

    # Bishops
    @grid[0][2] = Bishop.new(:black)
    @grid[0][5] = Bishop.new(:black)
    @grid[7][2] = Bishop.new(:white)
    @grid[7][5] = Bishop.new(:white)

    # Queens
    @grid[0][3] = Queen.new(:black)
    @grid[7][3] = Queen.new(:white)

    # Kings
    @grid[0][4] = King.new(:black)
    @grid[7][4] = King.new(:white)
  end

  def parse_position(pos)
    col = pos[0].ord - 'a'.ord
    row = 8 - pos[1].to_i
    [row, col]
  end
end
