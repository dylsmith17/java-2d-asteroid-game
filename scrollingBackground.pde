int numStars = 100; 
float[][] stars;    // holds star positions and sizes
float scrollSpeed = 1.5; 

// Initialize the stars with random positions and sizes
void initializeStars() {
    stars = new float[numStars][3]; // Each star has an x, y position, and a size
    for (int i = 0; i < numStars; i++) {
        stars[i][0] = random(width);  // Random x pos
        stars[i][1] = random(height); // Random y pos
        stars[i][2] = random(1, 5);  // the size is random between 1 and 5 pixels
    }
}

// Display and scroll the stars
void displayScrollingStars() {
    fill(255); // color of stars
    noStroke();
    
    for (int i = 0; i < numStars; i++) {
        ellipse(stars[i][0], stars[i][1], stars[i][2], stars[i][2]); // Draw each star

        // stars move down
        stars[i][1] += scrollSpeed;

        // stars that go out screen respawn at top in a cycle 
        if (stars[i][1] > height) {
            stars[i][0] = random(width); // New random x position
            stars[i][1] = 0;             // Reset y position to the top
        }
    }
}
