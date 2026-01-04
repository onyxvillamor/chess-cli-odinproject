class Piece
  attr_reader :color, :type

  def initialize(color)
    @color = color
    @type = self.class.name.downcase.to_sym
  end

  # Override in each piece subclass
  def valid_move?(from_row, from_col, to_row, to_col, grid)
    false
  end

  # Helper: check if target position is on board
  def on_board?(row, col)
    row.between?(0,7) && col.between?(0,7)
  end

  # Helper: check if target square is empty or has opponent's piece
  def can_move_to?(row, col, grid)
    return false unless on_board?(row, col)
    target = grid[row][col]
    target.nil? || target.color != self.color
  end
end
