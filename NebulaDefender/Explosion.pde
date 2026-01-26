// use explosion2
//explosion animation frames
//lifetime of explosion effect
//display animation while the game continues

class Explosion {
  
  float x;
  float y;
  PImage explosionImg;
  int timer = 10;   // lifetime of explosion
  
  Explosion(float x, float y) {
    this.x = x;
    this.y = y;

    explosionImg = loadImage("Explosion.gif");
    explosionImg.resize(70, 70);
  }
  
  void display() {
    image(explosionImg, x, y);
    timer--;   // reduce lifetime each frame
  }
  
  boolean isFinished() {
    if (timer <= 0) {
      return true;
    } else {
      return false;
    }
  }
}


      
  
