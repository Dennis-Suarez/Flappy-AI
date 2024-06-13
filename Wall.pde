public class Wall{
  public float top;
  public float bot; 
  public float spd;
  public float x =800;
  public float ySpd;

  float yM = 0;

  Wall(float speed){
  spd = speed - speed + 4; 
    top= random(50,550);
    bot = top + 150;
     cWalls.add(this);
  }

  void setup(){
  }

  void update(){
    if(bot <700){
      bot += yM;
      top+= yM;
      ySpd = 0;
    }else{
    top-= yM;
    bot-= yM;
    ySpd = -0; 
    }
    //println(top, bot);
    x-=spd;
  }


}
