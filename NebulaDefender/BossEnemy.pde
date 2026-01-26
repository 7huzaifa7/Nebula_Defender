//faster speed
//zigzag movement
//different image ( biger and scarier)
// If theres time add - Boss enemy ship drops some kind of missle , laser , bomb on player which player has to dodge
//This should support:
//inheritance
//polymorphism
//advanced movement

// use image ship3.png
class BossEnemy extends EnemyBase { // inherits from parent class enemy base 

  // variables
  int zigZagSpeed = 10;          // how fast it moves sideways (vibration strength)
  int horizontalDirection = 1;  // +1 = right, -1 = left
  int zigZagLimit = 15;         // how many frames before switching direction
  int zigZagCounter = 0;        // counts frames for zig zag

  BossEnemy(float x, float y) { // constructor
    super(x, y); 
    enemyImg = loadImage("ship3.png");
    enemyImg.resize(100, 100);
    w = enemyImg.width;
    h = enemyImg.height;
  }

  @Override // override the enemyboss movement because it also acts a bit different (zig zag movement)
  void moveToGoal(float goalX, float goalY) {

    super.moveToGoal(goalX, goalY); // call EnemyBase movement behaviour (towards nebula)

    // Zig-zag horizontal movement
    float newX = getX(); // set temp x to original x value of enemies using getter
    newX += horizontalDirection * zigZagSpeed; // move the enemy horizontally

    // update zig zag counter
    zigZagCounter += 1;

    // check if its time to change direction sideways
    if (zigZagCounter >= zigZagLimit) {
      horizontalDirection *= -1; // reverse direction
      zigZagCounter = 0;         // reset counter
    }

    // keep boss enemy on screen (CLAMP, not bounce)
    if (newX < 0) {
      newX = 0;
    }
    if (newX > width - w) {
      newX = width - w;
    }

    // apply final x position
    setX(newX);
  }

 
 
  
 
  
}
