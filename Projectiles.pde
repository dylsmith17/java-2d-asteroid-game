 class Projectile extends GameObject {
    float radius = 50; // the radius for where the player gains points close to projectile  

    Projectile(float startX, float startY, float targetX, float targetY) {
        super(startX, startY, 0, 0, 10); // calls parent construtor 
        // Calculate direction towards target
        float angle = atan2(targetY - startY, targetX - startX);
        speedX = cos(angle) * 1.25; // speed of proj x 
        speedY = sin(angle) * 1.25; // speed of proj y 
    }

    @Override
    void display() {
        fill(0, 255, 0); // Color of the projectile
        ellipse(x, y, size, size); // Draw the projectile
    }

    // Method to check if the player is in proximity of the projectile
    boolean isPlayerInProximity(Player player) {
        float distance = dist(x, y, player.x, player.y); // Calculate distance between projectile and player
        return distance < radius; // Return true if within radius
    }
}
