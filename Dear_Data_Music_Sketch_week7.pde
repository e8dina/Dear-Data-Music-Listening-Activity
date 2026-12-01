String[] moods = {
  "Chill", "Chill", "Passion", "Energetic",
  "Sad", "Dreamy", "Dreamy", "Energetic",
  "Sad", "Passion",
  "Dreamy", "Chill", "Passion", "Chill", "Passion",
  "Energetic", "Energetic", "Passion", "Energetic",
  "Energetic", "Energetic", "Energetic", "Energetic",
  "Passion", "Energetic", "Chill",
  "Energetic", "Chill", "Energetic", "Chill",
  "Love", "Sad", "Warm", "Dreamy", "Energetic", "Energetic", "Energetic", "Energetic", 
  "Energetic", "Happy", "Energetic","Energetic", "Energetic", "Dreamy", "Sad", "Sad", "Passion", "Passion", "Sad", "Sad", "Sad", "Love", "Love", "Love", "Love", "Energetic", "Passion", "Happy",
  "Energetic", "Energetic", "Love", "Sad", "Passion", "Energetic", "Sad", "Love", "Love", "Passion", "Chill", "Energetic", "Sad", "Sad", "Sad", "Sad", "Sad", "Sad", "Sad", "Sad", "Sad", "Sad",
  "Sad", "Sad", "Sad", "Sad", "Sad", "Chill", "Dreamy", "Sad", "Sad", "Chill"
};

Flower[] flowers;

void setup() {
  size(900, 2000);

  flowers = new Flower[moods.length];

  for (int i = 0; i < moods.length; i++) {
    float x = 100 + (i % 8) * 100;
    float y = 130 + (i / 8) * 130;

    flowers[i] = new Flower(x, y, moods[i]);
  }
}

void draw() {
  background(245, 233, 238);

  fill(40);
  textSize(30);
  textAlign(CENTER);
  text("MUSIC LISTENING ACTIVITY", width/2, 50);

  for (int i = 0; i < flowers.length; i++) {
    flowers[i].display();
  }
}

class Flower {
  float x;
  float y;
  String mood;

  Flower(float x, float y, String mood) {
    this.x = x;
    this.y = y;
    this.mood = mood;
  }

  void display() {

  if (mood.equals("Passion")) fill(190, 63, 204);
  else if (mood.equals("Warm")) fill(237, 150, 69);
  else if (mood.equals("Happy")) fill(235, 225, 136);
  else if (mood.equals("Sad")) fill(13, 96, 168);
  else if (mood.equals("Dreamy")) fill(99, 230, 221);
  else if (mood.equals("Energetic")) fill(133, 143, 237);
  else if (mood.equals("Love")) fill(232, 109, 195);
  else if (mood.equals("Jealousy")) fill(0);
  else if (mood.equals("Chill")) fill(130, 193, 237);

    noStroke();

    ellipse(x, y-15, 25, 25);
    ellipse(x, y+15, 25, 25);
    ellipse(x-15, y, 25, 25);
    ellipse(x+15, y, 25, 25);

    fill(255, 220, 100);
    ellipse(x, y, 18, 18);
  }
}
