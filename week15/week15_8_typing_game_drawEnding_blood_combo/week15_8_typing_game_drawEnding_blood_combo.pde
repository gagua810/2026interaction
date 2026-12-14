//week15_8_typing_game_drawEnding_blood_combo
//修改自week15_7_typing_game_blood_correct_countDown_green
//打錯字會扣血,血條會變短,答對會加分,模仿keyboard ninja鍵盤忍者
void setup(){
  size(600,500);
  restartFruit();
}
float fruitX=100, fruitY=400, vx=6, vy=-25;
void draw(){
  if(state==0) drawWaiting();
  if(state==1) drawGame();
  if(state==2) drawEnding();
}
int state = 0;
void drawEnding(){
  if (blood <= 0){
  background(0);
  fill(255, 0, 0);
  textAlign(CENTER,CENTER);
  text("You Lose!", 300, 250);
  }
  if(combo >=5 ){
    background(0, 255, 0);
    fill(255, 255, 0);
    textAlign(CENTER,CENTER);
    text("You Win!", 300, 250);
  }
}
void drawWaiting(){
  background(#FFFFF2);
  fill(#1477FC);
  textSize(30);
  text("Please change BoPoMoFo to English", 50, 200);
  text("Then ENTER the game", 50, 300);
  if(keyPressed&& (key==ENTER || key==RETURN)) state = 1;
}
int blood = 10, combo = 0;
int countDown = 0;
void drawGame(){
  if (blood <= 0) state = 2;
  if (combo >= 5) state = 2;
  if (countDown>0){
    countDown--;
    background(#23FC14);
  }else background(0);
  rect(0, 0, 60*blood, 50);
  fill(#FC1414);
  fruitX += vx;
  fruitY += vy;
  vy +=0.98;//速度,會受到"加速度"gravity重力加速度
  ellipse(fruitX, fruitY, 60, 60); //會飛的水果
  fill(255,255,0);//黃色字母
  textSize(60);
  text(fruitC, fruitX, fruitY);
  text("COMBO:" +combo, 200, 150);
  if (fruitY > 500+30 ) {
    combo = 0;
    blood--;
    background(255, 0, 0);
    restartFruit();//水果掉出去就重生
  }
  if(keyPressed && key==fruitC){
    combo++;
    countDown = 60;
    if(blood<10)blood ++;
    background(0, 255, 0);
    restartFruit();
  }
  countDown--;
}
char fruitC;//要顯示的字母
void restartFruit(){
  String alphabet = "wasd";
  fruitC =  alphabet.charAt(int(random(alphabet.length())));
  fruitX = random(100, 500);//亂數決定位置
  fruitY = 500+30;//地平線以下往上
  vx = random(3, 6);//決定x方向的速度
  if(fruitX > 300) vx = -vx;//如果偏右,改向左飛
  vy = random(-24, -30);//y方向的速度,也用亂數
}
