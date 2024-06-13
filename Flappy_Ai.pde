//import Main;
public class Flappy{
  public float vert;
  public float ypos = 400;
  public boolean jump = false;
  public float score; 
  public boolean leader = false;
  public float mRate=10;
  public Brain p1;
  public Brain p2;
  Brain head;
  
  
  Flappy(Brain p1, Brain p2, float gener){
    this.p1= p1;
    this.p2 = p2;
    head = new Brain();
    head.setting();
    ypos = 400;
    vert = 0;
    jump = false;
    if(gener ==0){
      
      head.Gen1();
    }else {
      head.geneTransfer(this.p1,this.p2,mRate);
    }
    
  }


  

  void update(){
   
    

      score++;
    
    
    
    
    if(ypos>=755){
           flaps.remove(this);
           oldGen.add(this);
    }
    
    
    head.output();
    
    if(head.out == 1){
      vert = -12;
      jump = true;
    }
    
    ypos += vert;
    
         if(vert < 15){
        vert++; 
      }else{
        jump =false; 
      }

       for(int i = 0; i<walls.size(); i++){
       if(walls.get(i).x <= 425 && walls.get(i).x >= 325){
         if(ypos > walls.get(i).bot - 25){
           flaps.remove(this);
           oldGen.add(this);

           //flaps.add(new Flappy());
         }else if(ypos < walls.get(i).top + 25){
           flaps.remove(this);
           oldGen.add(this);


           //flaps.add(new Flappy());
          
         }
       }
         
       }

       }

}
