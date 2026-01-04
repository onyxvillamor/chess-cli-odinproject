require_relative '../piece'

class Bishop < Piece
  def valid_move?(from_row, from_col, to_row, to_col, grid)
    return false unless on_board?(to_row, to_col)
    return false unless (to_row - from_row).abs == (to_col - from_col).abs # diagonal

    row_step = to_row > from_row ? 1 : -1
    col_step = to_col > from_col ? 1 : -1
    r, c = from_row + row_step, from_col + col_step

    while r != to_row && c != to_col
      return false unless grid[r][c].nil?
      r += row_step
      c += col_step
    end

    can_move_to?(to_row, to_col, grid)
  end
end
