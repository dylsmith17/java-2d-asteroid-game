
// Display the current level at the top-left corner of the screen
void displayLevel() {
    fill(255);
    textAlign(LEFT, TOP);
    text("Level: " + level, 20, 20);
}
// Display the number of lives
void displayLives() {
    fill(255); // White color for the text
    textAlign(LEFT, TOP);
    textSize(20);
    text("Lives: " + lives, 20, 50); // Position lives display on the screen (adjust coordinates as needed)
}

void displayGameOver() {
    fill(255, 0, 0);
    textAlign(CENTER, CENTER);
    textSize(40);
    text("GAME OVER", width / 2, height / 2);
    
    // Display the high score and the current round score below the Game Over text
    textSize(20);
    fill(255); // Use white color for better contrast
    text("High Score: " + highScoreManager.getHighScore(), width / 2, height / 2 + 80); // Show high score
    text("Your Score: " + currentScore, width / 2, height / 2 + 50); // Show current score
    text("Press SPACE to Restart", width / 2, height / 2 + 120); // Adjusted position for restart text
}
// Display status (level, score, lives)
void displayGameStatus() {
    displayLevel(); // Display the current level
    displayLives(); // Display the current number of lives
    highScoreManager.displayScore(); // Display the current score
}
