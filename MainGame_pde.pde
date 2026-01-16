

// global variables linked to main 
ArrayList<GameObject> gameObjects;
Player player;
AlienShip alienShip;
HighScore highScoreManager; 

// Games  state starting variables 
int level =1;
boolean gameOver =false;
int levelTimer =0;
int currentScore =0;
int lives =5;

// Setup game
void setup() {
    size(888, 666); // Set window size
    initializeGame(); // Group game initialization
}

// Game initialization
void initializeGame() {
    player = new Player(width / 2, height / 2); // initializes player at center
    gameObjects = new ArrayList<GameObject>(); // initializes game objects array
    alienShip = new AlienShip(width / 2 + 100, height / 2, loadImage("AlienImage.png"), gameObjects);
    initializeStars(); // Initialize background stars
    highScoreManager = new HighScore(); // Initialize HighScore instance
    spawnObstacles(); // Spawn initial obstacles
}

// Game loop
void draw() {
    background(0); // black background
    displayScrollingStars(); // displays my scrolling stars animation 

    if (!gameOver) {
        updateGameLogic(); // grouped logic 
        displayGameStatus(); // grouped hud 
    } else {
        displayGameOver(); // when gameover screen shows
        highScoreManager.saveHighScore(); // Save high score if game is over
    }
}

// Update game logic
void updateGameLogic() {
    handlePlayerAndAlienShip(); // handle player and alien ship logic
    handleGameObjects(gameObjects, player); // handle game objects logic
    handleLevelUp(); // check for level ups
    checkCollisions(gameObjects, player); // Check for collisions
    checkProximityToProjectiles(gameObjects, player); // Check for proximity to projectiles

    alienShip.handleShooting(player.x, player.y); // Alien ship shooting logic
}

  

// increments score and updaes highscore 
void incrementScore(int points) {
    currentScore += points; // updates score
    highScoreManager.updateScore(points); // sends score to highscore manager to check if higher 
}



// key pressed for handling of gameobj and player and when game over it resets w space
void keyPressed() {
    if (gameOver && key == ' ') {
        resetGame(); // Restart the game if space is pressed
    } else {
        moveGameObjects(keyCode, player, gameObjects); // Move objects and change player image based on input
    }
}

// Reset game sta te
void resetGame() {
    gameOver = false;
    level = 1;
    currentScore = 0;
    lives = 5;
    highScoreManager.resetScore();
    gameObjects.clear(); // Clear game objects
    spawnObstacles(); // Spawn new obstacles
}
