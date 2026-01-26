////movement of lasers
////drawing lasers
////collision checking with enemies

class Laser{
  
  // Need to be public variables to connect with player
  
  int x, y;
  int h , w;
  int speed = 10;
  
  
  // constructor
  
 public Laser(int x, int y){
    this.x = x;
    this.y = y;
    this.h = h;
    this.w = w;
    

  }
  
  public void display(){
    image(laserImg, x, y);
    
    
  }
  
  public void move(){
    y -= speed;
    
  }
  
  
  
  
  
  

  
  
 
  
  
  
  
  
  
  
  
  
}
