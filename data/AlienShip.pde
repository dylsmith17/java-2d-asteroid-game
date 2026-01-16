class AlienShip extends Obstacle {
    PImage alienImage;
    float angle;  // Angle for circular movement
    float radius; // Distance from the player
    ArrayList<GameObject> gameObjects; // Reference to the unified gameObjects list

    AlienShip(float x, float y, PImage alienImage, ArrayList<GameObject> gameObjects) {
        super(x, y, 0, 0, 100); // Call the parent constructor (Obstacle)
        this.alienImage = alienImage; // Load the alien image here
        angle = 0;      // Initialize angle
        radius = 333;   // Set the distance from the player
        this.gameObjects = gameObjects; // Assign the gameObjects list
    }

    void move(float playerX, float playerY) {
        angle += 0.02; // Adjust speed of rotation as needed
        x = playerX + cos(angle) * radius;
        y = playerY + sin(angle) * radius;
    }

    @
