import ddf.minim.*;
import ddf.minim.analysis.*;

//PLAYER
Minim minim;
AudioPlayer player;
AudioMetaData meta;
BeatDetect beat;

//FLOAT PARA OS EFEITOS NO CENTRO DO ECRÃ
int  r = 200, bsize;
float rad = 70, x, y, x2, y2, leftLevel;

//FLOAT PARA OS EFEITOS ESPALHADOS PELO ECRÃ TODO
float n;

void setup() {
  fullScreen(P3D);
  minim = new Minim(this);
  player = minim.loadFile("song.mp3");
  meta = player.getMetaData();
  beat = new BeatDetect();
  player.loop();
  smooth();
  background(26, 31, 24);
  noCursor();
}

void draw() { 

  //BOLA CENTRADA E TUDO À VOLTA DELA
  beat.detect(player.mix);
  fill(26, 31, 24, 20);
  noStroke();

  //FUNDO DO ECRÃ
  rect(0, 0, width, height);
  translate(width/2, height/2);
  noFill();
  fill(-1, 10);

  if (beat.isOnset()) 
    rad = rad*0.9;
  else rad = 70;

  //BOLA NO CENTRO DO ECRÃ
  ellipse(0, 0, 2*rad, 2*rad);
  stroke(random(250), random(250), random(250));
  bsize = player.bufferSize();

  for (int i = 0; i < bsize - 1; i+=5) {
    x = (r)*cos(i*2*PI/bsize);
    y = (r)*sin(i*2*PI/bsize);
    x2 = (r + player.left.get(i)*100)*cos(i*2*PI/bsize);
    y2 = (r + player.left.get(i)*100)*sin(i*2*PI/bsize);
    
    //LINHAS À VOLTA DA BOLA
    line(x, y, x2, y2);
  }

  //EFEITOS ESPALHADOS PELO ECRÃ TODO
  for (int i = 0; i < player.bufferSize() -1; i++) {
    leftLevel = player.left.level() * 20;
    ellipse(i, i, leftLevel, leftLevel);
    rotateZ(n*-PI/3*0.05);
    fill(random(250), random(250), random(250));
  }
  n += 0.008 ;
}

//PAUSA E PLAY
void keyPressed() {
  switch (keyCode) {
  case ' ':
    if (player.isPlaying())
      player.pause();
    else
      player.loop();
  }
}
