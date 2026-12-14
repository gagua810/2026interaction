//week15_6_typing_game_correct_green_ban_red
//修改自week15_5_typing_game_drawWaiting_wait_for_ENTER_to_start
//要有亂數跳字母、顯示字母、打字(正確秀綠色、錯誤/沒打下來秀紅色),模仿keyboard ninja鍵盤忍者
void setup(){
  size(600,500);
  restartFruit();
}
float fruitX=100, fruitY=400, vx=6, vy=-25;
void draw(){
  if(state==0) drawWaiting();
  if(state==1) drawGame();
}
int state = 0;
void drawWaiting(){
  background(#FFFFF2);
  fill(#1477FC);
  textSize(30);
  text("Please change BoPoMoFo to English", 50, 200);
  text("Then ENTER the game", 50, 300);
  if(keyPressed&& (key==ENTER || key==RETURN)) state = 1;
}
void drawGame(){
  background(0);
  fill(#FC1414);
  fruitX += vx;
  fruitY += vy;
  vy +=0.98;//速度,會受到"加速度"gravity重力加速度
  ellipse(fruitX, fruitY, 60, 60); //會飛的水果
  fill(255,255,0);//黃色字母
  textSize(60);
  text(fruitC, fruitX, fruitY);
  if (fruitY > 500+30 ) {
    background(255, 0, 0);
    restartFruit();//水果掉出去就重生
  }
  if(keyPressed && key==fruitC){
    background(0, 255, 0);
    restartFruit();
  }
}
char fruitC;//要顯示的字母
void restartFruit(){
  String alphabet = "abcdefghijklmnopqrstuvwxyz;";
  fruitC =  alphabet.charAt(int(random(alphabet.length())));
  fruitX = random(100, 500);//亂數決定位置
  fruitY = 500+30;//地平線以下往上
  vx = random(3, 6);//決定x方向的速度
  if(fruitX > 300) vx = -vx;//如果偏右,改向左飛
  vy = random(-24, -30);//y方向的速度,也用亂數
}
