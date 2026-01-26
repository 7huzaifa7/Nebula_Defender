//save high score to file
//load high score at start
//display high score
class HighScore {
  private int best = 0;

  public void updateIfHigher(int score) {
    if (score > best) best = score;
  }

  public int getBest() {
    return best;
  }

  public void reset() {
    best = 0;
  }
}
