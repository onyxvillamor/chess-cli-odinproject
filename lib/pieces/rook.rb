require_relative '../piece'

class Rook < Piece
  def valid_move?(from_row, from_col, to_row, to_col, grid)
    return false unless on_board?(to_row, to_col)
    return false unless from_row == to_row || from_col == to_col # horizontal or vertical

    # Check if path is clear
    if from_row == to_row
      range = from_col < to_col ? (from_col+1...to_col) : (to_col+1...from_col)
      return false if range.any? { |c| grid[from_row][c] }
    else
      range = from_row < to_row ? (from_row+1...to_row) : (to_row+1...from_row)
      return false if range.any? { |r| grid[r][from_col] }
    end

    can_move_to?(to_row, to_col, grid)
  end
end
