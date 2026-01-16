abstract class GameObject {
    float x, y;
    float speedX, speedY;
    int size;

    GameObject(float x, float y, float speedX, float speedY, int size) {
        this.x = x;
        this.y = y;
        this.speedX = speedX;
        this.speedY = speedY;
        this.size = size;
    }

    // General move method for all game objects
    void move() {
        x += speedX;
        y += speedY;
    }

    // General display method (each subclass can override this if needed)
    void display() {
        ellipse(x, y, size, size);
    }

    // Check if the object is out of bounds
    boolean isOutOfBounds() {
        return (x < 0 || x > width || y < 0 || y > height);
    }
}
