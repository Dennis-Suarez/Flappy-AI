public class Wall{
  public float top;
  public float bot; 
  public float spd;
  public float x =800;



  Wall(float speed){
  spd = speed - speed + 2; 
    top= random(50,550);
    bot = top + 200;
     cWalls.add(this);
  }

  void setup(){
  }

  void update(){
    //println(top, bot);
    x-=spd;
  }


}
