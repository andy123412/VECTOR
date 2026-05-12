class Movil{
  PVector pos;
  PVector vel = new PVector(1,2);
  int r = 10;
  Movil(float x, float y){
    pos = new PVector(x,y);
  }
  void mover(){
    pos.add(vel);
  }
  void mostrar(){
    ellipse(pos.x,pos.y,r,r);
  }
  void limitar(){
  if(pos.x >= width) vel.x *= -1;
  if(pos.y <= 0) vel.y *= -1;
  if(pos.x <= 0) vel.x *= -1;
  if(pos.y >= height) vel.y *= -1;
  }
}
Movil m;
Movil otro;

void setup(){
  size(800,600);
    m = new Movil(width/2, height/2);
    otro = new Movil(100,100);
    otro.vel.x = 4;
}

void draw(){
  m.mover();
  m.mostrar();
  otro.mover();
  otro.mostrar();
  otro.limitar();
  m.limitar();
}
