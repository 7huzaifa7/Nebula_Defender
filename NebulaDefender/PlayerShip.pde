//spaceship movement (up/down)
//spaceship position
//drawing the ship

// use image 6B.png
class playerShip{
  PImage playerShipImg;
  
private float x;
private float y;
private float speed = 10;

public playerShip(float startX ,float startY){
  playerShipImg = loadImage("6B.png");
  playerShipImg.resize(100, 60);  
    x = startX;
    y = startY;
    
   
}
 
 public float getX(){ return x; } //  getters
 
 public float getY(){ return y; } //  getter for y 
 
 public int getHeight(){ return playerShipImg.height; }


public void update(){ //  cantrols movement of he ship using WASD AND prevents ship moving out the boundary 
  if (keyPressed) {

  // Move UP
  if ((key == 'w' || key == 'W') && y > height * 0.7) { // prevents player from going too far up the screen to kill enemies
    y -= speed;
  }
  // Move DOWN
  if ((key == 's' || key == 'S') && y < height - playerShipImg.height) {
    y += speed;
  }
  // Move LEFT
  if ((key == 'a' || key == 'A') && x > 0) {
    x -= speed;
  }
  // Move RIGHT
  if ((key == 'd' || key == 'D') && x < width - playerShipImg.width) {
    x += speed;
  }
}
  
}

public void display(){
  
// draw flame behind enemy
  // center flame horizontally under the ship
  float flameX = x + (playerShipImg.width / 2) - (flames.width / 2);

  // place flame just behind (below) the ship
  float flameY = y + playerShipImg.height - (flames.height * 0.3);

  image(flames, flameX, flameY);

  // draw ship on top 
  image(playerShipImg, x, y);
}

  
  
}
