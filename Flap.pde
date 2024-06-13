float timer = 0;

ArrayList<Wall> walls = new ArrayList<Wall>();
ArrayList<Wall> cWalls = new ArrayList<Wall>();

ArrayList<Flappy> flaps = new ArrayList<Flappy>();
ArrayList<Flappy> oldGen = new ArrayList<Flappy>();

float genSize=10;
Flappy lead;
float spawnr = 120;
int gen =0;
PrintWriter output;
public boolean leaderAlive = false;
void setup(){
// randomSeed(2084371589);
  output = createWriter("Scores.txt"); 
  frameRate(60);
  size(1500,800);
  //img = loadImage("FlappyUWU.png");

  walls.add(new Wall(2));

    for (int i=0; i< genSize; i++){
  
    flaps.add(new Flappy(new Brain(), new Brain(),0));
    }

}

void draw(){
  println("x: "+ mouseX + " y:"+ mouseY);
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
      flaps.get(i).head.inputs[4] = cWalls.get(0).ySpd;
    }
    flaps.get(i).head.inputs[1] = flaps.get(i).vert;
    fill(255,255,150);
    
    
   

    if(i == flaps.size()-1){
      lead = flaps.get(flaps.size()-1);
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
  if(timer>spawnr){
    timer = 0;
    walls.add(new Wall(2));
    timer = 0;
  }
 
   walls();

   textSize(100);
  text("Gen: "+gen,25,80);
  drawNeurons(lead.head);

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
   }
   for(int i = 0; i< cWalls.size();i++){
     //cWalls.get(i).update();
       if(cWalls.get(i).x<320){
        cWalls.remove(i);
        }    
   }
}

void repopulate(){
for(int i = oldGen.size()-1; i>=0;i--){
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
     String[] scores = new String[oldGen.size()];
     String[] gens = new String[oldGen.size()]; 
  
     for (int i =0; i< oldGen.size(); i++){
       scores[i] = str(oldGen.get(i).score);
         gens[i] = str(gen);
       for (int j=i+1; j< oldGen.size();j++){
           
         
         
         flaps.add(new Flappy(oldGen.get(i).head,oldGen.get(j).head,0));

         background(75,183,232);
       }
       
     }
     for(int i = 0; i< scores.length;  i++){
       output.println(scores[i] + " ");
     }
     output.println("-----------------------------" +gens[0] + "-----------------------------");
     
     flaps.add(oldGen.get(0));
     while(oldGen.size()>0){
       oldGen.remove(0);
     } 
    
     walls.add(new Wall(2));
     timer = 0;
}


void keyPressed(){
   output.flush(); // Writes the remaining data to the file
    output.close();
}

void drawNeurons(Brain b){

  

  for (int i = 0; i <5; i++){
    if(i ==0){
     float val = flaps.get(flaps.size()-1).head.inputs[0]/4;
     if(val >= 0){
       stroke(0,0,255,val);
       fill(0,0,255,val);
     }else{
       stroke(255,0,0,val);
       fill(255,0,0,val);
     }
     
    }else if(i ==1){
       float val = flaps.get(flaps.size()-1).head.inputs[1]/0.12;
     if(val >= 0){
       stroke(0,0,255,val);
       fill(0,0,255,abs(val));
     }else{
       stroke(255,0,0,val);
       fill(255,0,0,abs(val));
     }
    }
    else if(i ==2){
       float val = flaps.get(flaps.size()-1).head.inputs[2]/7.5;
     if(val >= 0){
       stroke(0,0,255,val);
       fill(0,0,255,abs(val));
     }else{
       stroke(255,0,0,val);
       fill(255,0,0,abs(val));
     }
    }
    else if(i ==3){
     float val = flaps.get(flaps.size()-1).head.inputs[3]/7;
     if(val >= 0){
       stroke(0,0,255,val);
       fill(0,0,255,abs(val));
     }else{
       stroke(255,0,0,val);
       fill(255,0,0,abs(val));
     }
    } else if(i ==4){
     float val = flaps.get(flaps.size()-1).head.inputs[4];
     if(val >= 0){
       stroke(0,0,255,val);
       fill(0,0,255,abs(val));
     }else{
       stroke(255,0,0,val);
       fill(255,0,0,abs(val));
     }
    }
    
    ellipse(920,i*85 + 100,40,40);
    

  }
  
  
  
  // inputs 4 circles (inputs)
  for (int i = 0; i <8; i++){
   

    float stren = 0;
    for(int j=0; j<flaps.get(flaps.size()-1).head.inputs.length; j++){
      
     stren += flaps.get(flaps.size()-1).head.inputs[j] * flaps.get(flaps.size()-1).head.weights1[i +(8*j)];
      
     }
     if( stren<=0){
        fill(255,0,0,abs(stren));
      }else{
        fill(0,0,255,abs(stren) ); 
      }
     ellipse(1150,i*55 + 75,40,40);

  }
  
  
  
  
  // node 8 circles (nodes1)
  for (int i = 0; i <2; i++){
    float stren = 0;
    for(int j=0; j<flaps.get(flaps.size()-1).head.nodes1.length; j++){
      
     stren += flaps.get(flaps.size()-1).head.nodes1[j] * flaps.get(flaps.size()-1).head.weights2[i +(2*j)];
      
     }
     if( stren<=0){
        fill(255,0,0,abs(stren));
      }else{
        fill(0,0,255,abs(stren) ); 
      }
    ellipse(1400,i*100 + 225,40,40);

  }
  // output 2 circles (nodes2)
  
  
  
  
  
  
  for (int i = 0; i <5; i++){
    for (int j = 0; j <8; j++){
      //loat abso = abs(flaps.get(flaps.size()-1).head.weights1[j+(i*4)] ) * 255;
      float abso = flaps.get(flaps.size()-1).head.weights1[j+(i*8)] * flaps.get(flaps.size()-1).head.inputs[i];
      
      if( abso <=0){
        stroke(255,0,0,abs(abso) );
      }else{
        stroke(0,0,255,abs(abso)); 
      }
      
      line(920,(i)*85 +100, 1150, j*55+75);
  }
  }
  
  
  
  
  for (int i = 0; i <8; i++){
    for (int j = 0; j <2; j++){
     float abso = flaps.get(flaps.size()-1).head.weights2[j+(i*2)] * flaps.get(flaps.size()-1).head.nodes1[i];
     //float abso = abs(flaps.get(flaps.size()-1).head.weights1[j+(i*2)]) * 255;
       if(abso <=0){
        stroke(255,0,0,abs(abso));
      }else{
        stroke(0,0,255,abs(abso)); 
      }
      line(1150, i*55+75, 1400,j*100 + 225);
  }
  }
  
}
