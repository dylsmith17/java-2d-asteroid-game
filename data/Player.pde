class Player {
  float x, y;
  PImage upImage, downImage, leftImage, rightImage;
  PImage currentImage;

  Player(float x, float y) {
    this.x = x;
    this.y = y;
    upImage = loadImage("upImage.png");
    downImage = loadImage("downImage.png");
    leftImage = loadImage("leftImage.png");
    rightImage = loadImage("rightImage.png");
    currentImage = upImage;
  }

  void display() {
    imageMode(CENTER);
    image(currentImage, x, y, 80, 80);
  }

  boolean checkCollision(Obstacle o) {
    float distance = dist(x, y, o.x, o.y);
    return distance < 15;
  }

void handleInput(int keyCode) {
    float moveSpeed = 7;
    
    if (keyCode == UP) {
        currentImage = upImage;
        moveGameObjects(0, moveSpeed); // Move all objects down
    } else if (keyCode == DOWN) {
        currentImage = downImage;
        moveGameObjects(0, -moveSpeed); // Move all objects up
    } else if (keyCode == LEFT) {
        currentImage = leftImage;
        moveGameObjects(moveSpeed, 0); // Move all objects right
    } else if (keyCode == RIGHT) {
        currentImage = rightImage;
        moveGameObjects(-moveSpeed, 0); // Move all objects left
    }
}

// Method to move all GameObject instances (both obstacles and projectiles)
void moveGameObjects(float dx, float dy) {
    for (GameObject o : obstacles) { // Treat obstacles as GameObject
        o.x += dx;
        o.y += dy;
    }
    
    for (GameObject p : projectiles) { // Treat projectiles as GameObject
        p.x += dx;
        p.y += dy;
    }
}

}
