//week11_1_arduino_joystick_analogRead_A0_A1_tone
//要把stick的A0,A1接起來,讀資料
void setup() {
  // put your setup code here, to run once:

}

void loop() {
  // put your main code here, to run repeatedly:
  int x = analogRead(A0);
  int y = analogRead(A1);
  tone(8,x);
}
