// Note: performance drops slightly when many explosions are active, i have tried my best to reduce this lag but the game is still notiecebly laggy.
// This is due to multiple objects being updated per frame.

PImage background; 
PImage laserImg;
PImage flames;

boolean waitingForNextRound = false;


HighScore highScore;
GameManager gm;


ArrayList<NormalEnemy> enemies; // Arraylist for normal enemies
ArrayList<BossEnemy> bossEnemies; // Arraylist for boss enemies

ArrayList<Laser> lasers; //  Arraylist for lasers#
ArrayList<Explosion> explosions;


Nebula nebula; // create nebula object
playerShip player; // playership object

int backgroundX = 0;



void setup(){
  size(800,700);
  

  enemies = new ArrayList<NormalEnemy>(); // initialise arraylist for normal enemy
  bossEnemies = new ArrayList<BossEnemy>(); // initilaise arraylist for boss enemiess
  
  lasers = new ArrayList<Laser>(); // initialise arraylist for lasers
  explosions = new ArrayList<Explosion>();

  // create objects FIRST
 
 laserImg = loadImage("BlueLaser.png");
 laserImg.resize(20, 40);

  nebula = new Nebula(350, 50);
  player = new playerShip(width/2.4, height/1.2);
  
  flames = loadImage("smallflame.gif");
  flames.resize(30,60);

  // spawn normal enemies ABOVE the player
  float y = player.y - 120;

// Add normal enemies to arraylist
  enemies.add(new NormalEnemy(100,500)); //  add each enemy to arraylist using .add
  enemies.add(new NormalEnemy(250, 500));
  enemies.add(new NormalEnemy(400,500));
  enemies.add(new NormalEnemy(680,500));
  enemies.add(new NormalEnemy(750,500));
  
// Add boss enemies to arraulist
bossEnemies.add(new BossEnemy(350,250));
bossEnemies.add(new BossEnemy(100,470));
bossEnemies.add(new BossEnemy(550,350));



  

  background = loadImage("backgroundSpace_01.1.jpg");
  background.resize(width, height);
  
  highScore = new HighScore();
gm = new GameManager(highScore);

}




void draw () // method to display things on screen
{

background(0); //  cleear screen each frame

    //scrolling background image
    image(background, backgroundX, 0); //draw image to fill the canvas
    //draw image again off the right of the canvas
    image(background, backgroundX +background.width, 0);    
    backgroundX = backgroundX - 4;
    if(backgroundX <= -background.width) //if first image completely off the canvas
      backgroundX = 0;    
      
      
      // Loop for lasers
  
for (int l = lasers.size() - 1; l >= 0; l--) {
  Laser laser = lasers.get(l);
  laser.move();      
  laser.display();

  if (laser.y < -50) {
    lasers.remove(l);
  }
}


  for (NormalEnemy e : enemies) { //  display  normal enemy arraylist
  e.moveToGoal(nebula.x, nebula.y);
  e.display();
}

 for (BossEnemy e : bossEnemies) { //  display boss enemy arraylist
  e.moveToGoal(nebula.x, nebula.y);
  e.display();
 }
 nebula.display(); // display nebula
 player.display(); //  display player
 player.update();  // update player movement
 
 
 
 // Collision
for (int i = lasers.size() - 1; i >= 0; i--) {
  Laser l = lasers.get(i);
  boolean hit = false;

  // normal enemies
  for (int j = enemies.size() - 1; j >= 0; j--) {
    NormalEnemy e = enemies.get(j);

    if (e.collision(l)) {
      explosions.add(new Explosion(e.getX(), e.getY()));
      enemies.remove(j);
      gm.addPoint(); // +1 point
      hit = true;
      break;
    }
  }

  // boss enemies (only if we didn't already hit a normal enemy)
  if (!hit) {
    for (int j = bossEnemies.size() - 1; j >= 0; j--) {
      BossEnemy b = bossEnemies.get(j);

      if (b.collision(l)) {
        explosions.add(new Explosion(b.getX(), b.getY()));
        bossEnemies.remove(j);
        gm.addPoint(); // +1 point (simple)
        hit = true;
        break;
      }
    }
  }

  // remove laser if it hit something
  if (hit) {
    lasers.remove(i);
  }
}


// Display and remove explosions
for (int i = explosions.size() - 1; i >= 0; i--) {
  Explosion ex = explosions.get(i);
  ex.display();

  if (ex.isFinished()) {
    explosions.remove(i);
  }
}


// Enemy -> Nebula collision (Normal enemies)
for (int j = enemies.size() - 1; j >= 0; j--) {
  NormalEnemy e = enemies.get(j);

  if (rectOverlap(e.getX(), e.getY(), e.w, e.h,
                  nebula.x, nebula.y, 100, 100)) {

    nebula.startHitEffect(30);   // portal effect + delayed damage
    enemies.remove(j);           // enemy disappears
  }
}


// Enemy -> Nebula collision (Boss enemies)
for (int j = bossEnemies.size() - 1; j >= 0; j--) {
  BossEnemy b = bossEnemies.get(j);

  if (rectOverlap(b.getX(), b.getY(), b.w, b.h,
                  nebula.x, nebula.y, 100, 100)) {

    nebula.startHitEffect(40);
    bossEnemies.remove(j);
  }
}

 nebula.update();

fill(255);
textSize(18);
text("Round: " + gm.getRound(), 10, 25);
text("Score: " + gm.getScore(), 10, 45);
text("High Score: " + highScore.getBest(), 10, 65);
text("Nebula HP: " + nebula.getHealth(), 10, 85);

if (gm.isRoundOver(nebula, enemies, bossEnemies)) {
  gm.endRoundIfNeeded(nebula, enemies, bossEnemies);


  // press R to start the next round (prevents instant looping)
  fill(255);
  textSize(28);
  text("Round Over! Press R", 220, 350);

  if (keyPressed && (key == 'r' || key == 'R')) {
    startNewRound();
    gm.nextRound();
  }
}


}


int lastShotTime = 0;
int shootDelay = 1000;

 void mouseClicked(){
  

  if(millis() - lastShotTime > shootDelay){   // delay each laser so user doesnt spam lasers and win easily
  
    lasers.add(new Laser((int)player.getX(), (int)(player.getY() - player.getHeight()/2)));
    lasers.add(new Laser((int)player.getX()+85, (int)(player.getY() - player.getHeight()/2)));
  }
  lastShotTime =  millis();  
  

}



boolean rectOverlap(float ax, float ay, float aw, float ah,
                    float bx, float by, float bw, float bh) {
  return ax < bx + bw &&
         ax + aw > bx &&
         ay < by + bh &&
         ay + ah > by;
}

void startNewRound() {

  // reset nebula
  nebula = new Nebula(350, 50);

  // clear bullets + effects
  lasers.clear();
  explosions.clear();

  enemies.clear();
  bossEnemies.clear();

  // NORMAL ENEMIES — random positions
  enemies.add(new NormalEnemy(random(0, width - 60), random(300, height - 120)));
  enemies.add(new NormalEnemy(random(0, width - 60), random(300, height - 120)));
  enemies.add(new NormalEnemy(random(0, width - 60), random(300, height - 120)));
  enemies.add(new NormalEnemy(random(0, width - 60), random(300, height - 120)));
  enemies.add(new NormalEnemy(random(0, width - 60), random(300, height - 120)));
  

  // BOSS ENEMIES — random positions (same size, same count)
  bossEnemies.add(new BossEnemy(random(0, width - 60), random(300, height - 120)));
  bossEnemies.add(new BossEnemy(random(0, width - 60), random(300, height - 120)));
  bossEnemies.add(new BossEnemy(random(0, width - 60), random(300, height - 120)));

  println("Starting ROUND " + gm.getRound());
}
