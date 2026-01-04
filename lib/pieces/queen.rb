require_relative '../piece'
require_relative 'rook'
require_relative 'bishop'

class Queen < Piece
  def valid_move?(from_row, from_col, to_row, to_col, grid)
    Rook.new(color).valid_move?(from_row, from_col, to_row, to_col, grid) ||
      Bishop.new(color).valid_move?(from_row, from_col, to_row, to_col, grid)
  end
end
