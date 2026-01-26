// simple straight movement
// normal explosion on hit
// 6.png

class NormalEnemy extends EnemyBase {

  // Constructor
  NormalEnemy(float x, float y) {
    super(x, y);
    enemyImg = loadImage("6.png");  
    enemyImg.resize(70, 50);
    w = enemyImg.width;
    h = enemyImg.width;
  }

  public void update() {
    move();
  }

  public void move() { //  move normal enemy towards nebula 

  }
 
    

    //// enemy reaches the nebula
    //if (dist < 30) {
    //  dead = true;
    //  // later: reduce nebula health here
    //}
  
}
