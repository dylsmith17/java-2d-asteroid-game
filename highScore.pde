class HighScore {
    int currentScore = 0; 
    int highScore = 0; 
    String highScoreFile = "highscore.txt"; 

    
    HighScore() {
        loadHighScore(); 
    }

    // Load high score from file
    void loadHighScore() {
        String[] score = loadStrings(highScoreFile);
        if (score.length > 0) {
            highScore = Integer.parseInt(score[0]); // Set high score from file
        }
    }

    
    void updateScore(int score) {
        currentScore += score; 
    }

    // updates the new highscore if current score greater than the last highscore
    void saveHighScore() {
        if (currentScore > highScore) { 
            highScore = currentScore; 
            saveStrings(highScoreFile, new String[]{Integer.toString(highScore)}); // Save high score
        }
    }

    // Reset current score
    void resetScore() {
        currentScore = 0; // Reset current score
    }

    // Get current score
    int getCurrentScore() {
        return currentScore; // Return the current score
    }

    // Get high score
    int getHighScore() {
        return highScore; // Return the high score
    }

    // Display current score on screen
    void displayScore() {
        fill(255);
        textAlign(RIGHT, TOP);
        text("Score: " + currentScore, width - 20, 20);
    }
}
