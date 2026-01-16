class Projectile extends GameObject {

    Projectile(float startX, float startY, float targetX, float targetY) {
        super(startX, startY, 0, 0, 10); // Initialize with size 10
        
        // Calculate direction towards the target
        float angle = atan2(targetY - startY, targetX - startX);
        speedX = cos(angle) * 2.5; // Slower speed for projectile (half speed)
        speedY = sin(angle) * 2.5;
    }

    // Optionally override the display to give it a unique appearance
    @Override
    void display() {
        fill(0, 255, 0); // Example: Projectiles are green
        super.display();
    }
}
