//Creates and displays nebula objects in the background
//Can include a health value if the nebula needs to tae damage.
//Updates movement, appearance, and health during gameplay.



public class Nebula {
  float x, y;
  PImage nebImg;
  int nebHealth = 100;

  // Enemy and Nebula collision effect variables
  boolean hitAnimating;
  int hitStartTime;
  int hitDurationMs;
  int pendingDamage;
 
 PImage hitImg;

  // constructor
  Nebula(float x, float y) {
    this.x = x;
    this.y = y;
    this.nebHealth = nebHealth;

    nebImg = loadImage("Starfield-5.jpg"); 
    nebImg.resize(100, 100); // small size
    
        // load the portal/teleport effect once
    hitImg = loadImage("damageEffectpng.png");
    hitImg.resize(90, 90); // match nebula size
    
    hitAnimating = false;
    hitStartTime = 0;
    hitDurationMs = 1500; // 1–2 seconds
    pendingDamage = 0;
  }

  // draw nebula
  public void display() {
    image(nebImg, x, y);
    
    
   hitEffect();
  }


// method for nebula to take damage on enemy collision
public void takeDamage(int dmg){
  nebHealth -= dmg;
  if(nebHealth < 0){ // if nebula health less than 0
  nebHealth = 0; // neb health 0 , destroyed
    
  }
  
}

public int getHealth() {
  return nebHealth;
}

public void update(){
  
  // when effect time finishes, apply the stored damage
    if (hitAnimating) {
      if (millis() - hitStartTime >= hitDurationMs) {
        takeDamage(pendingDamage);
        pendingDamage = 0;
        hitAnimating = false;
      }
    }
  }
  
 public void hitEffect() {
  if (!hitAnimating) return;  // ONLY show effect when active

  float cx = x + nebImg.width / 2.0;
  float cy = y + nebImg.height / 2.0;

  imageMode(CENTER);
  image(hitImg, cx, cy);
  imageMode(CORNER);
}



  

// Effect method

 public void startHitEffect(int dmg) {
    // start effect if not already playing
    if (!hitAnimating) {
      hitAnimating = true;
      hitStartTime = millis();
    }
    // store damage to apply after 1–2 seconds
    pendingDamage += dmg;
  }
}



   
