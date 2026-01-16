class AlienShip extends GameObject {
    PImage alienImage; // ships image
    float angle; // angle needed for cirlces around
    float radius; // how far away from player
    ArrayList<GameObject> gameObjects; // refernces game obj list 
    int shootTimer = 0; // Shoot timer to control firing rate

    // constructs the alienship from the gameobjects 
    AlienShip(float x, float y, PImage alienImage, ArrayList<GameObject> gameObjects) {
        super(x, y, 0, 0, 100); // calls the parent constructor 
        this.alienImage = alienImage; // loads image 
        this.angle = 0; // initialize angle it starts at 
        this.radius = 333; // how far awy from player 
        this.gameObjects = gameObjects; // assigns into the gameobjects list 
    }

    // moves the ship around player 
    void move(float playerX, float playerY) {
        angle += 0.02; // speed goes around player 
        x = playerX + cos(angle) * radius;
        y = playerY + sin(angle) * radius;
    }

    @Override
    void display() {
        imageMode(CENTER);
        image(alienImage, x, y, size, size); // Display the alien ship
    }

    
    void handleShooting(float playerX, float playerY) {
        shootTimer++; // increment the shoot timer

        if (shootTimer >= 60) { // Alien ship shoots every 60 frames
            shootProjectile(playerX, playerY); // Shoot a projectile towards the player
            shootTimer = 0; // resets timer 
        }
    }

    // Method to shoot a projectile towards the player
    void shootProjectile(float targetX, float targetY) {
        Projectile p = new Projectile(x, y, targetX, targetY);
        gameObjects.add(p); // adds new proj to the game obejcts list 
    }
}
