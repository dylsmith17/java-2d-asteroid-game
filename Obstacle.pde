class Obstacle extends GameObject {
    boolean isHit = false;        // checks if hit 
    int animationTimer = 0;       // duration of animation
    int maxAnimationDuration = 30; // frames of animation

    Obstacle(float x, float y, float speedX, float speedY, int size) {
        super(x, y, speedX, speedY, size);
    }

    @Override
    void display() {
        if (isHit) {
            // collision animtion 
            int flashSize = size + animationTimer * 3; // how big explosion is 
            int alpha = (int)map(animationTimer, 0, maxAnimationDuration, 255, 0); // the fade out of an
            
            fill(255, 0, 0, alpha); // uses alpha for opacity 
            ellipse(x, y, flashSize, flashSize); // draws circles for animaiton
            
            animationTimer++; // so animatiom ends 
            
            if (animationTimer >= maxAnimationDuration) {
                isHit = false;         // reloads hit status aftr animation fin 
                animationTimer = 0;    // reloads timer 
            }
        } else {
            // normal display when not being hit 
            fill(255, 100, 100); // casual red ball
            ellipse(x, y, size, size); // red ball
        }
    }

    
    void triggerHit() {
        if (!isHit) { 
            isHit = true; 
            
        }
    }
}
