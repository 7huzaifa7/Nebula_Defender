// Parent class of all enemies
//Abstract
// Parent class of all enemies
abstract class EnemyBase {

  // Private position variables
  private float x;
  private float y;

  // Size
  float w;
  float h;

  // Speed
  float speed = 5;

  // Image
  PImage enemyImg;

  // Constructor
  public EnemyBase(float x, float y) {
    this.x = x;
    this.y = y;
  }

  // Display enemy + flames
  public void display() {

    // draw flames BEHIND the enemy
    float flameX = getX() + (w / 2) - (flames.width / 2);
    float flameY = getY() + h - (flames.height * 0.3); // pulls flame closer to engine

    image(flames, flameX, flameY);

    // draw enemy on top
    image(enemyImg, getX(), getY());
  }

  // Move towards goal (shared behaviour)
  public void moveToGoal(float goalX, float goalY) {
    float dx = goalX - x;
    float dy = goalY - y;

    float dist = sqrt(dx * dx + dy * dy);

    if (dist > 1) {
      dx /= dist;
      dy /= dist;

      x += dx * speed;
      y += dy * speed;
    }
  }

  // Collision with laser
  public boolean collision(Laser l) {
    return l.x < x + w &&
           l.x + l.w > x &&
           l.y < y + h &&
           l.y + l.h > y;
  }

  // Getters for position (used by main sketch & explosions
  public float getX() {
    return x;
  }

  public float getY() {
    return y;
  }

  public void setX(float newX) {
    x = newX;
  }
}
