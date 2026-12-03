TrackFlower[] flowers;

void setup() {
  size(900, 650);

  Table diary = loadTable("listening.csv", "header");
  flowers = new TrackFlower[diary.getRowCount()];

  int index = 0;
  for (TableRow row : diary.rows()) {
    float x = 56 + (index % 15) * 56;
    float y = 120 + (index / 15) * 72;
    flowers[index] = new TrackFlower(row, x, y);
    index++;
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

class TrackFlower {
  float x;
  float y;
  String mood;
  String track;
  String artist;
  String genre;
  String date;
  int week;

  TrackFlower(TableRow row, float x, float y) {
    this.x = x;
    this.y = y;
    mood = row.getString("Mood");
    track = row.getString("Track");
    artist = row.getString("Artist");
    genre = row.getString("Genre");
    date = row.getString("Date");
    week = row.getInt("Week");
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
