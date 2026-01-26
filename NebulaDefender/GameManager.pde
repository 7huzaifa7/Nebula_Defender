//score
//high score reading/writing
//enemy spawning timing
//game over state
//restarting the game
class GameManager {
  int round = 1;
  int score = 0;
  boolean roundEndedPrinted = false;

  HighScore highScore;

  GameManager(HighScore hs) {
    highScore = hs;
  }

  // +1 point when an enemy is destroyed by a laser
  void addPoint() {
    score++;
  }

  // round ends if nebula is dead OR all enemies are dead
  boolean isRoundOver(Nebula nebula, ArrayList<NormalEnemy> enemies, ArrayList<BossEnemy> bossEnemies) {
    boolean nebulaDead = (nebula.getHealth() <= 0);
    boolean allEnemiesDead = (enemies.size() == 0 && bossEnemies.size() == 0);
    return nebulaDead || allEnemiesDead;
  }

  // print round info once, and update high score
  void endRoundIfNeeded(Nebula nebula, ArrayList<NormalEnemy> enemies, ArrayList<BossEnemy> bossEnemies) {
    if (!roundEndedPrinted) {
      highScore.updateIfHigher(score);

      println("ROUND " + round + " ENDED");
      println("Score: " + score);
      println("High Score: " + highScore.getBest());
      println("Nebula HP: " + nebula.getHealth());
      println("----------------------");

      roundEndedPrinted = true;
    }
  }

  // start the next round (reset the printed flag)
  void nextRound() {
    round++;
    roundEndedPrinted = false;
  }

  int getRound() { return round; }
  int getScore() { return score; }
}
