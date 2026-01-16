

// this is the code which makes objs move in opposite direction.
void moveGameObjects(int keyCode, Player player, ArrayList<GameObject> gameObjects) {
    for (GameObject obj : gameObjects) {
        if (keyCode == LEFT) {
            obj.x += 5;
            player.currentImage = player.leftImage;
        } else if (keyCode == RIGHT) {
            obj.x -= 5;
            player.currentImage = player.rightImage;
        } else if (keyCode == UP) {
            obj.y += 5;
            player.currentImage = player.upImage;
        } else if (keyCode == DOWN) {
            obj.y -= 5;
            player.currentImage = player.downImage;
        }
    }
}

/// Handle all game objects, check for collisions and proximity to projectiles
void handleGameObjects(ArrayList<GameObject> gameObjects, Player player) {
    for (int i = gameObjects.size() - 1; i >= 0; i--) {
        GameObject obj = gameObjects.get(i);

        obj.move();  // moves the object
        obj.display();  // display the object

        // remove objects that go out of bounds
        if (obj.isOutOfBounds()) {
            gameObjects.remove(i);
        }

        // handle obstacle collisions
        if (obj instanceof Obstacle) {
            if (player.checkCollision((Obstacle) obj)) {
                
            }
        }

        // hanndle checking proximity to projectiles
        if (obj instanceof Projectile) {
            checkProximityToProjectiles(gameObjects, player);  
        }
    }
}

// Check if any projectile is in proximity to the player
void checkProximityToProjectiles(ArrayList<GameObject> gameObjects, Player player) {
    for (GameObject obj : gameObjects) {
        if (obj instanceof Projectile) { // Check if the object is a Projectile
            Projectile projectile = (Projectile) obj; // Cast the object to Projectile
            if (projectile.isPlayerInProximity(player)) { // Check if the player is within range of this projectile
                incrementScore(10); // Increment score when within radius
            }
        }
    }
}

void checkCollisions(ArrayList<GameObject> gameObjects, Player player) {
    for (GameObject obj : gameObjects) {
        if (obj instanceof Obstacle) {
            Obstacle obstacle = (Obstacle) obj;

            // make sure you can only hit obj once
            if (player.checkCollisionWith(obstacle) && !obstacle.isHit) {
                obstacle.triggerHit(); // triggers hit aniamtion
                lives--; // -1 life if hit 
                if (lives <= 0) {
                    gameOver = true; // ends game if no lives
                }
            }
        }
    }
}


// Handle level up logic and spawn new obstacles
void handleLevelUp() {
    levelTimer++;
    if (levelTimer >= 100) { // Level up every 100 frames
        level++;
        levelTimer = 0; // Reset level timer
        spawnObstacles(); // Spawn new obstacles
        incrementScore(50); // Increment score for leveling up
    }
}

// Spawn obstacles based on the current level
void spawnObstacles() {
    for (int i = 0; i < level; i++) { // Spawn obstacles based on the level
        gameObjects.add(new Obstacle(random(width), random(height), random(-2, 2), random(-2, 2), 30));
    }
}
 // Handle player and alien ship display and movement
void handlePlayerAndAlienShip() {
    player.display(); // Display the player
    alienShip.move(player.x, player.y); // Move the alien ship towards the player
    alienShip.display(); // Display the alien ship
}
