/* Names: Sam and Anisa 
Pong Game

  In the ping pong game there is a display of a suface that seperates computer's 
  side, being the left and the player's side, being the right. To move the player's 
  paddle, the user would need to press the up and down keys. However, for the 
  computer's side the user would need to press "w" and "s". When the game is ran, 
  the pong ball gets set from the middle of the surface to the player's side. When 
  the player hits the pong ball it goes across to the computer's side. However if 
  the on the computer's side, if the pong ball does not hit the paddle and the 
  canvas then the player's side gets a point. Also, if the computer's side hits the
  pong ball, and the player's side does not hit the pong then the computer's side 
  gets a point. 
*/

//Global variables for score 
  int scoreCPU=0;//initial CPU score 
  int scorePlayer=0;//initial Player score 
  float tS = 40; //size text
  float tY=35;//y-coordinate 
  float scoreCPUX=2;//CPU box x-coordinate
  float scorePlayerX=678;//player box x-coordinate 
  float scoreY=2;//box y-coordinate 
  float scoreW= 120; // score box width
  float scoreH = 40; // score box height
  color colorCPUscore= color(0,100,100);//CPU box color blue
  color colorPlayerscore = color(200,100,100);//Player box color red

//Declare Classes
Surface CPUSide;
Surface playerSide; 

Ball pong;

Paddle CPUPaddle;
Paddle playerPaddle;

void setup() {
  size(800,500);
  //board
  CPUSide=new Surface(); //CPU surface side
  playerSide=new Surface(400);//Player surface side
  
  //paddles
  CPUPaddle=new Paddle(50,color(0,100,100));//CPU paddle
  playerPaddle=new Paddle(width-50, color(200,100,100));//Player paddle 
  
  //pong ball
  pong = new Ball(width/2,height/2,30);
  pong.ballSpeedX=4; 
  pong.ballSpeedY=random(-3,3);
}//end setup

void draw(){
  background(211,211,211);//gray background
  
  //class invoke
  //board
  CPUSide.drawSurface();
  playerSide.drawSurface();
  
  //paddles
  CPUPaddle.drawPaddle();
  CPUPaddle.movePaddle();
  playerPaddle.drawPaddle();
  playerPaddle.movePaddle();
  
  //pong ball
  pong.drawBall();
  pong.moveBall();
  
  //score text
  textSize(tS);
  textAlign(CENTER);
  strokeWeight(2);
  fill(colorCPUscore);
  rect(scoreCPUX, scoreY, scoreW,scoreH);//CPU score box  
  fill(colorPlayerscore);
  rect(scorePlayerX, scoreY, scoreW,scoreH);//Player score box
  
  //score text
  fill(255);
  text(scoreCPU, scoreW/2, tY); // CPU score
  fill(255);
  text(scorePlayer, scorePlayerX+scoreW/2, tY); // Player score

  //scores update
  if (pong.ballRight() > width) {
    scoreCPU = scoreCPU + 1;
    pong.ballX = width/2;
    pong.ballY = height/2;
  }//end if, if ball goes past the right side of the canvas, add point to CPU score and reset ball to center location
  if (pong.ballLeft() < 0) {
    scorePlayer = scorePlayer + 1;
    pong.ballX = width/2;
    pong.ballY = height/2;
  }//end if, if ball goes past the left side of the canvas, add point to Player score and reset ball to center location

  //ball constraints
  if (pong.ballBottom() > height-10) {
    pong.ballSpeedY = -pong.ballSpeedY;
  }//end if, ball bounces off of bottom of surface of court (on green part, not on white line)
  if (pong.ballTop() < 50) {
    pong.ballSpeedY = -pong.ballSpeedY;
  }//end if, ball bounces off of top of surface of court (on green part, not on white line)
  
  //paddle constraints
  if (CPUPaddle.paddleTop() <50) {
    CPUPaddle.paddleY =((CPUPaddle.paddleW+45/2)+3+14+50);
  }//stops CPU paddle when the top is just below the score box
  if (CPUPaddle.paddleBottom() > height) {
    CPUPaddle.paddleY =height-CPUPaddle.paddleH-3;
  }//stop CPU paddle when the bottom touches the bottom of the canvas
  if (playerPaddle.paddleTop() < 50) {
     playerPaddle.paddleY = ((CPUPaddle.paddleW+45/2)+3+14+50);
  }//stop player paddle when the top is just below the score box
  if (playerPaddle.paddleBottom() > height) {
    playerPaddle.paddleY = height-CPUPaddle.paddleH-3;
  }//stop paddle when the bottom touches the bottom of the canvas
  
  
  // If the ball gets behind the paddle and if the ball is in the area of the paddle (between paddle top and bottom)
  //the ball is bounced the ball to other direction

  if ( pong.ballLeft() < CPUPaddle.paddleRight() && pong.ballY > CPUPaddle.paddleTop() && pong.ballY < CPUPaddle.paddleBottom()){
    pong.ballSpeedX = - pong.ballSpeedX;
    // pong.ballSpeedY = *pong.ballSpeedY;
    pong.ballSpeedY = map(pong.ballY - CPUPaddle.paddleY, -CPUPaddle.paddleH/2, CPUPaddle.paddleH/2, -3, 3);
  }//end if
  if ( pong.ballRight() > playerPaddle.paddleLeft() && pong.ballY > playerPaddle.paddleTop() && pong.ballY < playerPaddle.paddleBottom()) {
    pong.ballSpeedX = - pong.ballSpeedX;
    // pong.ballSpeedY = *pong.ballSpeedY ;
    pong.ballSpeedY = map(pong.ballY - playerPaddle.paddleY, -playerPaddle.paddleH/2, playerPaddle.paddleH/2, -3, 3);
  }//end if
}//end of draw


void keyPressed(){
  if(keyCode == UP){
    playerPaddle.paddleSpeedY=-3;
  }//end if, so when the user presses the arrow UP the playerPaddle moves up at speed of 3
  if(keyCode == DOWN){
    playerPaddle.paddleSpeedY=3;
  }//end if, so when the user presses the arrow DOWN the playerPaddle moves down at speed of 3
  if(key == 'w'){
    CPUPaddle.paddleSpeedY=-3;
  }//end if, so when the user presses "w" it moves up the CPUPaddle at a speed of 3
  if(key == 's'){
   CPUPaddle.paddleSpeedY=3;
  }//end if, so when the user presses "s" it moves down the CPUPaddle at a speed of 3
}//end of keyPressed()

void keyReleased(){
  if(keyCode == UP){
    playerPaddle.paddleSpeedY=0;
  }//end if, so when the user realeases the arrow UP the playerPaddle moves up at speed of 0
  if(keyCode == DOWN){
     playerPaddle.paddleSpeedY=0;
  }//end if, so when the user realeases the arrow DOWN the playerPaddle moves down at speed of 0
  if(key == 'w'){
    CPUPaddle.paddleSpeedY=0;
  }//end if, so when the user realeases "w" it moves up the CPUPaddle at a speed of 3
  if(key == 's'){
    CPUPaddle.paddleSpeedY=0;
  }//end if, so when the user realeases "s" it moves up the CPUPaddle at a speed of 3
}//end of keyReleased
//—-----------------------------------------------------
//BEGIN BALL CLASS
class Ball {
  //data variables
  float ballX;//ball x-coordinate
  float ballY;//ball y-cordinate
  float ballD;//ball diameter
  float ballSpeedX;//x speed
  float ballSpeedY;//y speed
  float ballC;//ball color

  // constructor
  Ball(float newX,  float newY, float newD){
    ballX=newX ;
    ballY= newY;
    ballD= newD; 
    ballSpeedX=0;
    ballSpeedY=0;
    ballC=(255);
  }//end constructor

  void drawBall(){
    stroke(0);
    fill(255);
    ellipse(ballX, ballY, ballD, ballD);
  }//end drawBall

  void moveBall(){
    ballX=ballX+ballSpeedX; 
    ballY=ballY+ballSpeedY;
  }//end moveBall

  //functions to help find the values of the ball
  float ballLeft(){
    return ballX-ballD/2;
  }
  float ballRight(){
    return ballX+ballD/2;
  }
  float ballTop(){
    return ballY-ballD/2;
  }
  float ballBottom(){
    return ballY+ballD/2;
  }//end functions  
}//END BALL CLASS
//—-------------------------------------------------
//BEGIN PADDLE  CLASS 
class Paddle{
  float paddleX; // x-axis coordinate
  float paddleY; // y-axis coordinate
  float paddleW; // width 
  float paddleH; // height
  float paddleSpeedX; // speed x coordinate
  float paddleSpeedY; // speed y coordinate
  color paddleC; // color of paddle
  color stickpaddleC; //color of stick 
    
  //constructor
  Paddle(float tempX, color tempC){
    paddleX = tempX;
    paddleY = height/2;
    paddleW = 13;
    paddleH = 58;
    paddleSpeedY = 0;
    paddleSpeedX = 0;
    paddleC=tempC;
    stickpaddleC= color(150,75,0);
  }//end constructor

  void movePaddle(){
    paddleY += paddleSpeedY;
    paddleX += paddleSpeedX;
  }//end movePaddle

  void drawPaddle(){
    fill(stickpaddleC);
    stroke(0);
    strokeWeight(6);
    rect(paddleX, paddleY, paddleW, paddleH); // 
    fill(paddleC);
    ellipse(paddleX+6, paddleY-14, paddleW+45 , paddleH+12); // (60,67)
  }//end of drawPaddle
  
  ////functions to help find paddle values
  float paddleLeft(){
    return paddleX-29;
  }
  float paddleRight(){
    return paddleX+29;
  }
  
  float paddleTop(){
    return paddleY-((paddleW+45/2)+3+14);//half of height of oval + half of stroke weight+space between y value of paddle and stick
  }
  float paddleBottom(){
    return paddleY+paddleH+3;//paddle height + strokeWeight/2
  }
}//END PADDLE CLASS
//—-------------------------
//BEGIN SURFACE CLASS
class Surface {
  float surfaceX;//surface x-coordinate 
  float surfaceY;//surface y-coordinate
  float surfaceW;//surface width
  float surfaceH;//suface height
  color surfaceC;//surface color
  
  //default Constructor
  Surface (){
    surfaceX=150;
    surfaceY=48;
    surfaceW=250;
    surfaceH=448;
    surfaceC=color(0,100,0);//dark green 
  }//end default constructor
  
  //overload constructor
  Surface(float sX){ 
    surfaceX = sX;
    surfaceY=48;
    surfaceW=250;
    surfaceH=448;
    surfaceC =color(0,100,0);
  }//end of overload constructor
    
  void drawSurface(){
    strokeWeight(6);
    stroke(255);//white boarder 
    fill(surfaceC);
    rect(surfaceX, surfaceY, surfaceW, surfaceH);
  }//end of drawSurface
}//END SURFACE CLASS
