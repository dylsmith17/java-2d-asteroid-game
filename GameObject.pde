abstract class GameObject {
    float x, y;
    float speedX, speedY;
    int size;

    // Constructor which all exteneded classes use like a foundation 
    GameObject(float x, float y, float speedX, float speedY, int size) {
        this.x = x;
        this.y = y;
        this.speedX = speedX;
        this.speedY = speedY;
        this.size = size;
    }

    // general movement for all exteneded class to use 
    void move() {
        x += speedX;
        y += speedY;
    }

    // abstarct display so extended classes have to use their own display 
    abstract void display();

    // t or f if in window 
    boolean isOutOfBounds() {
        return (x < 0 || x > width || y < 0 || y > height);
    }

    // if collide with another game obj
    boolean checkCollisionWith(GameObject other) {
    // checks if the distance between the centres of player to objs 
    float distance = dist(this.x, this.y, other.x, other.y);
    
    // have to divide by 2 for radius from diameter 
    float combinedRadius = (this.size / 2) + (other.size / 2);
    
    // Rtrue if radius greater than distance for collisions 
    return distance < combinedRadius;
}
}
