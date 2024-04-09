float timer = 0;

ArrayList<Wall> walls = new ArrayList<Wall>();
ArrayList<Wall> cWalls = new ArrayList<Wall>();

ArrayList<Flappy> flaps = new ArrayList<Flappy>();
ArrayList<Flappy> oldGen = new ArrayList<Flappy>();

float genSize=10;
int gen =0;
public boolean leaderAlive = false;
void setup(){
 randomSeed(2346236);
  frameRate(60);
  size(1500,800);
  //img = loadImage("FlappyUWU.png");

  walls.add(new Wall(2));

    for (int i=0; i< genSize; i++){
  
    flaps.add(new Flappy(new Brain(), new Brain(),0));
    }

}

void draw(){
  background(75,183,232);
  if(gen ==0){

  }


  for(int i=0; i< flaps.size(); i++){
   

    //image(img, xpos-55, flaps.get(i).ypos -64,120,120);
  //  for(int j=0; j<walls.size() && j<5;j++){
      
  //    flaps.get(i).head.topsIn[j]=  (walls.get(j).top -400)/400;
  //    flaps.get(i).head.botsIn[j]=   (walls.get(j).x - 400)/400;
      

  //}  
    //flaps.get(i).head.y= (flaps.get(i).ypos - 400)/400;

    if(cWalls.size()>0){
      flaps.get(i).head.inputs[0] = cWalls.get(0).x - 400;
      flaps.get(i).head.inputs[2] = flaps.get(i).ypos - cWalls.get(0).top;
      flaps.get(i).head.inputs[3] = flaps.get(i).ypos - cWalls.get(0).bot;
    }
    flaps.get(i).head.inputs[1] = flaps.get(i).vert;
    fill(255,255,150);
    
    
   

    if(i == flaps.size()-1){
      fill(250,100,100);
    
    }else{
      fill(255,255,150);
    }
      circle(400, flaps.get(i).ypos, 50);
    
    
    flaps.get(i).update();
    
  }
  






  if(flaps.size()<1){
       repopulate();
     
    }
    
    
    
    
    
    
 
fill(200,200,255);
  rect(850,0,800,800);
  
  
  
  
  
  
  
    timer++;
   if(timer>120){
    timer = 0;
    walls.add(new Wall(2));
    timer = 0;
    }
 
   walls();

   textSize(100);
  text("Gen: "+gen,25,80);

}











void walls(){
   for(int i = 0; i<walls.size(); i++){
   if(walls.get(i).x < -50){
    walls.remove(i);
    }

  fill(150,255,150);
  rect(walls.get(i).x,0,50,walls.get(i).top);
  rect(walls.get(i).x,800,50,-(800 -walls.get(i).bot));


  walls.get(i).update();


//flaps.add(new Flappy());

   }
   for(int i = 0; i< cWalls.size();i++){
     //cWalls.get(i).update();
       if(cWalls.get(i).x<320){
        cWalls.remove(i);
        }
    
   }
}



void repopulate(){
for(int i = oldGen.size()-1; i>=0;i--){ //<>//
     for(int j = 1; j<=i; j++){   
        if(oldGen.get(j-1).score < oldGen.get(j).score){
            Flappy temp =oldGen.get(j-1);     
            oldGen.set(j-1,oldGen.get(j));
            oldGen.set(j,temp);
        }   

     }
    }
        for(int i = oldGen.size()-1; i>=0;i--){
           // println(i+": "+oldGen.get(i).score);  
          if(i>9){
            oldGen.remove(i);
            }
            
            
        }   

     ///// ------------- REPOPULATION ----------------/////
     gen++;
     

     while(walls.size() >0){
     walls.remove(0);
     }
     while(cWalls.size() >0){
     cWalls.remove(0);
     }
     timer = 0;


     for (int i =0; i< oldGen.size(); i++){
       for (int j=i+1; j< oldGen.size();j++){
         
      
         flaps.add(new Flappy(oldGen.get(i).head,oldGen.get(j).head,0));

         background(75,183,232);
       }

       
     }
           flaps.add(oldGen.get(0));


     while(oldGen.size()>0){
       oldGen.remove(0);
     }
     
      
      walls.add(new Wall(2));
     timer = 0;
}
