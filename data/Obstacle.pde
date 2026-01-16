class Obstacle extends GameObject {

    Obstacle(float x, float y, float speedX, float speedY, int size) {
        super(x, y, speedX, speedY, size);
    }

    // You can override display if you want obstacles to have a different appearance
    @Override
    void display() {
        fill(255, 100, 100); // Example: Obstacles are red
        super.display();      // Use the general display method from GameObject
    }
}
