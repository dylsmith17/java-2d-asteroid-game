class Player extends GameObject {
  
    PImage currentImage;
    PImage upImage, downImage, leftImage, rightImage;

    Player(float x, float y) {
        super(x, y, 0, 0, 50); // Adjust size as necessary
        // Load player images here (ensure these images exist)
        upImage = loadImage("upImage.png");
        downImage = loadImage("downImage.png");
        leftImage = loadImage("leftImage.png");
        rightImage = loadImage("rightImage.png");
        currentImage = downImage; // Default image
    }

    void display() {
        imageMode(CENTER);
        image(currentImage, x, y, size, size); // Draw player image
    }

    boolean checkCollision(Obstacle obstacle) {
        // Check for collision with an obstacle
        float distance = dist(x, y, obstacle.x, obstacle.y);
        return distance < (size / 2 + obstacle.size / 2); // Simple circle collision
    }

 

}
