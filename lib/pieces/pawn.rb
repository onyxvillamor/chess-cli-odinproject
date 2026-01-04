require_relative '../piece'

class Pawn < Piece
  def valid_move?(from_row, from_col, to_row, to_col, grid)
    direction = color == :white ? -1 : 1
    start_row = color == :white ? 6 : 1

    # Move forward
    if from_col == to_col && grid[to_row][to_col].nil?
      return true if to_row == from_row + direction
      return true if from_row == start_row && to_row == from_row + 2 * direction && grid[from_row + direction][to_col].nil?
    end

    # Capture
    if (to_col - from_col).abs == 1 && to_row == from_row + direction
      return true unless grid[to_row][to_col].nil? || grid[to_row][to_col].color == self.color
    end

    false
  end
end
