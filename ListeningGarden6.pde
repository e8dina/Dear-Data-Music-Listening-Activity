// Dear Data 100. Each row of listening.csv is one listening observation.
final int columns = 18;
final int flowerSpacing = 36;
final int rowSpacing = 48;
final int firstFlowerX = 44;
final int firstFlowerY = 90;
final int legendX = 698;
final int legendY = 90;
final int legendSpacing = 31;

final color ink = #352642;
final color paper = #F5EFFA;
final color muted = #62536E;
final color panelColour = #EBDEF4;
final color selectedColour = #DDCBEB;

String[] moodNames = {
  "Passion", "Warm", "Happy", "Sad", "Energetic",
  "Dreamy", "Love", "Jealousy", "Chill"
};
color[] moodColours = {
  #f0356d, #ff9869, #fae396, #3496ba, #92d4ad,
  #7D59A5, #DD78A0, #242525, #7CBBDD
};

TrackFlower[] flowers;
int[] moodCounts = new int[moodNames.length];
int activeMood = -1; // -1 shows all moods at full colour.
TrackFlower pinnedFlower;
PFont bodyFont;
PFont titleFont;

void setup() {
  size(975, 618);
  surface.setTitle("Dear Data 100 | My Listening Garden");
  bodyFont = createFont("DejaVuSans-Bold.ttf", 14);
  titleFont = createFont("DejaVuSans-Bold.ttf", 42);
  loadFlowers();
}

void loadFlowers() {
  Table diary = loadTable("listening.csv", "header");
  flowers = new TrackFlower[diary.getRowCount()];

  int index = 0;
  int week = -1;
  int positionInWeek = 0;
  int gardenRow = -1;
  for (TableRow row : diary.rows()) {
    // A new diary week always starts on its own row.
    if (row.getInt("Week") != week) {
      week = row.getInt("Week");
      positionInWeek = 0;
      gardenRow++;
    } else if (positionInWeek % columns == 0) {
      gardenRow++;
    }

    float x = firstFlowerX + (positionInWeek % columns) * flowerSpacing;
    float y = firstFlowerY + gardenRow * rowSpacing;
    TrackFlower flower = new TrackFlower(row, x, y);
    flowers[index] = flower;
    if (flower.moodIndex >= 0) {
      moodCounts[flower.moodIndex]++;
    }
    positionInWeek++;
    index++;
  }
}

void draw() {
  background(paper);
  textAlign(LEFT, BASELINE);
  textFont(titleFont);
  fill(ink);
  text("MY LISTENING GARDEN", 32, 58);
  textFont(bodyFont);

  TrackFlower hovered = flowerAtPointer();
  TrackFlower focused = pinnedFlower == null ? hovered : pinnedFlower;

  for (TrackFlower flower : flowers) {
    boolean dimmed = activeMood != -1 && flower.moodIndex != activeMood;
    flower.display(dimmed, flower == focused);
  }

  drawMoodKey();
  drawTrackCard(focused);
}

void drawMoodKey() {
  noStroke();
  fill(panelColour);
  rect(legendX, 46, 245, 369, 15);
  fill(ink);
  textSize(17);
  text("Mood key", legendX + 17, 70);
  textSize(14);

  for (int i = 0; i < moodNames.length; i++) {
    int y = legendY + i * legendSpacing;
    if (i == activeMood) {
      fill(selectedColour);
      rect(legendX + 8, y - 14, 229, 27, 6);
    }
    drawBloom(legendX + 24, y, moodColours[i], 0.55f);
    fill(ink);
    text(moodNames[i], legendX + 42, y + 5);
    textAlign(RIGHT, BASELINE);
    text(moodCounts[i], legendX + 222, y + 5);
    textAlign(LEFT, BASELINE);
  }

  fill(muted);
  String status = "Click a mood to highlight it";
  if (activeMood >= 0) {
    status = moodCounts[activeMood] + " highlighted · click to clear";
  }
  text(status, legendX + 17, 389);
}

void drawTrackCard(TrackFlower flower) {
  noStroke();
  fill(panelColour);
  rect(32, 514, 911, 76, 13);
  fill(ink);
  if (flower == null) {
    textSize(19);
    text("Hover Over a Flower for Details", 50, 559);
    return;
  }

  drawBloom(58, 547, flower.petalColour, 0.75f);
  textSize(19);
  fill(ink);
  text(flower.track, 83, 543);
  textSize(14);
  fill(muted);
  text(flower.artist + "  /  " + flower.genre + "  /  " +
    flower.mood + "  /  " + flower.date + "  /  Week " + flower.week, 83, 569);
  textAlign(RIGHT, BASELINE);
  text(pinnedFlower == null ? "Click to pin" : "Pinned  /  click again to unpin", 924, 543);
  textAlign(LEFT, BASELINE);
}

TrackFlower flowerAtPointer() {
  for (TrackFlower flower : flowers) {
    if (flower.isUnderPointer()) {
      return flower;
    }
  }
  return null;
}

void mousePressed() {
  if (mouseX >= legendX + 8 && mouseX <= legendX + 237) {
    for (int i = 0; i < moodNames.length; i++) {
      if (abs(mouseY - (legendY + i * legendSpacing)) <= 13) {
        activeMood = activeMood == i ? -1 : i;
        return;
      }
    }
  }

  TrackFlower clicked = flowerAtPointer();
  pinnedFlower = pinnedFlower == clicked ? null : clicked;
}

void keyPressed() {
  if (key == 'r' || key == 'R') {
    activeMood = -1;
    pinnedFlower = null;
  }
}

// The same six-petal symbol appears in the garden, key and detail card.
void drawBloom(float x, float y, color petals, float scaleFactor) {
  pushMatrix();
  translate(x, y);
  scale(scaleFactor);
  noStroke();
  fill(petals);
  for (int i = 0; i < 6; i++) {
    ellipse(0, -7, 9, 12);
    rotate(TWO_PI / 6);
  }
  fill(#F6D784);
  ellipse(0, 0, 7, 7);
  popMatrix();
}

// One TrackFlower object stores and displays one listening observation.
class TrackFlower {
  final String track;
  final String artist;
  final String genre;
  final String mood;
  final String date;
  final int week;
  final int moodIndex;
  final color petalColour;
  final float x;
  final float y;

  TrackFlower(TableRow row, float x, float y) {
    track = row.getString("Track");
    artist = row.getString("Artist");
    genre = row.getString("Genre");
    mood = row.getString("Mood");
    date = row.getString("Date");
    week = row.getInt("Week");
    this.x = x;
    this.y = y;

    moodIndex = findMoodIndex();
    petalColour = moodIndex >= 0 ? moodColours[moodIndex] : #7B8279;
  }

  int findMoodIndex() {
    for (int i = 0; i < moodNames.length; i++) {
      if (mood.equalsIgnoreCase(moodNames[i])) {
        return i;
      }
    }
    return -1;
  }

  void display(boolean dimmed, boolean focused) {
    color petals = dimmed ? lerpColor(petalColour, paper, 0.78f) : petalColour;

    if (focused) {
      noFill();
      stroke(ink);
      ellipse(x, y, 31, 31);
    }

    drawBloom(x, y, petals, 1);
  }

  boolean isUnderPointer() {
    return dist(mouseX, mouseY, x, y) <= 16;
  }
}
