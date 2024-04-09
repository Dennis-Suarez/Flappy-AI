public class Brain{

float[] topsIn;
float[] botsIn;
float[] nodes1;
float[] nodes2;
float[] nodes3;




float[] weights1;
float[] weights2;
float[] weights3;
float[] weights4;
float[] inputs;
float out;

float tanh(float x){
  return (float)((((Math.pow(exp(1),2*x) -1)/(Math.pow(exp(1),2*x) +1))));
}
void setting(){
  
  
  //topsIn = new float[4];
  //botsIn = new float[4];
  //nodes1 = new float[16];
  //nodes2 = new float[4];
  //nodes3 = new float[2];
  //weights1= new float[144];
  //weights2= new float[64];
  //weights3= new float[8];
  //weights4= new float[2];
  

  
  inputs = new float[4];
  //inputs[0] = distToPipe;
  //inputs[1] = vertVel;
  //inputs[2] = distTop;
  //inputs[3] = distBot;
  
  
  nodes1 = new float[8];
  nodes2 = new float[2];
  weights1= new float[32];
  weights2= new float[16];

  
}
void Gen1(){
  for(int i = 0; i<weights1.length; i++){
    weights1[i] =(float)random(-1,1);
  }
  for(int i = 0; i<weights2.length; i++){
    weights2[i] =(float)random(-1,1);
  }
}
//  //for(int i = 0; i<weights3.length; i++){
//  //  weights3[i] =(float)random(-1,1);
//  //}  
//  for(int i = 0; i<weights4.length; i++){
//    weights4[i] =(float)random(-1,1);
//  }
//}

void geneTransfer(Brain p1, Brain p2, float mRate){
  for(int i = 0; i<weights1.length; i++){
    
    weights1[i] = (p1.weights1[i]+p2.weights1[i])/2;
    
    
    if(random(0,100) <= mRate){
      weights1[i] =(float)random(-1,1);
    }
  }
  
  for(int i = 0; i<weights2.length; i++){
    
    
    weights2[i] =(p1.weights2[i]+p2.weights2[i])/2;
    
    
     if(random(0,100) <= mRate){
       weights2[i] =(float)random(-1,1);
    }
  }
  //for(int i = 0; i<weights3.length; i++){
  //  weights3[i] =(p1.weights3[i]+p2.weights3[i])/2;
  //     if(random(0,100) <= mRate){
  //       weights3[i] =(float)random(-1,1);
  //  }
  //}  
  //for(int i = 0; i<weights4.length; i++){
  //  weights4[i] = (p1.weights4[i]+p2.weights4[i])/2;
  //     if(random(0,100) <= mRate){
  //       weights4[i] =(float)random(-1,1);
  //  }
  //}
}



void output(){
  for(int i=0; i<nodes1.length; i++){
    nodes1[i] = 0;
    for(int j=0; j<inputs.length; j++){
      
      nodes1[i] += inputs[j] * weights1[i +(8*j)];
      
     }


  }
  
    for(int i=0; i<nodes2.length; i++){
      nodes2[i] = 0;
      for(int j=0; j<nodes1.length; j++){
        nodes2[i] += nodes1[j] * weights2[i +(j*2)];
    }
  }
  //for(int i=0; i<nodes3.length; i++){
  //  nodes3[i] = 0;
  //    for(int j=0; j<nodes2.length; j++){
  //      nodes3[i] += nodes2[j] * weights3[j +(2*i)];
  //   }
  //}
  
  if(nodes2[0] > nodes2[1]){
    out = 1;//jump
  }else{
    out = -1;//dont jump
  }

  //out =(nodes1[0] * weights2[0] 
  //+ 
  //nodes2[1] *  weights2[1]
  //+
  //nodes1[2] * weights2[2]
  //+ 
  //nodes2[3] * weights2[3]
  //+ 
  //nodes1[4] * weights2[4]
  //+
  //nodes2[5] * weights2[5]
  //+
  //nodes1[6] * weights2[6]
  //+
  //nodes2[7] * weights2[7]);
 

  
  
}
}
