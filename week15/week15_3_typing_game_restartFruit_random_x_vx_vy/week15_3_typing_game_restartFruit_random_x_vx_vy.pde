//week15_3_typing_game_restartFruit_random_x_vx_vy
//修改自week15_2_typing_game_gravity_vy_098
//會有很多水果飛起來,模仿keyboard ninja鍵盤忍者
void setup(){
  size(600,500);
}
float fruitX=100, fruitY=400, vx=6, vy=-25;
void draw(){
  background(0);
  fill(#FC1414);
  fruitX += vx;
  fruitY += vy;
  vy +=0.98;//速度,會受到"加速度"gravity重力加速度
  ellipse(fruitX, fruitY, 60, 60); //會飛的水果
  if (fruitY > 500+30 ) restartFruit();//水果掉出去就重生
}
void restartFruit(){
  fruitX = random(100, 500);//亂數決定位置
  fruitY = 500+30;//地平線以下往上
  vx = random(3, 6);
  if(fruitX > 300) vx = -vx;
  vy = random(-24, -30);
}
