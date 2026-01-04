require_relative '../piece'

class Knight < Piece
  def valid_move?(from_row, from_col, to_row, to_col, grid)
    dr = (to_row - from_row).abs
    dc = (to_col - from_col).abs
    return false unless dr == 2 && dc == 1 || dr == 1 && dc == 2
    can_move_to?(to_row, to_col, grid)
  end
end
