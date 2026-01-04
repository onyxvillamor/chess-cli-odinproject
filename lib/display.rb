class Display
  SYMBOLS = {
  white: {
    pawn:   "♙",
    rook:   "♖",
    knight: "♘",
    bishop: "♗",
    queen:  "♕",
    king:   "♔"
  },
  black: {
    pawn:   "♟",
    rook:   "♜",
    knight: "♞",
    bishop: "♝",
    queen:  "♛",
    king:   "♚"
  }
}


  def self.render(grid)
    puts "\n  a b c d e f g h"
    grid.each_with_index do |row, i|
      print "#{8 - i} "
      row.each do |cell|
        if cell.nil?
          print ". "
        else
          print SYMBOLS[cell.color][cell.type] + " "
        end
      end
      puts
    end
    puts
  end
end
