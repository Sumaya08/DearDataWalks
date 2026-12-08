// ArrayList = a flexible list that can store many Walk objects
ArrayList<Walk> walks = new ArrayList<Walk>();

// How many walks are currently visible on screen
int visibleWalks;


int page = 0;
int weeksPerPage = 6; 


// Stores the hover information text
String hoverText = "";

//array to store circle position
float[] weekX;
float[] weekY;


void setup() {

  // Creates an sketch window
  size(1100, 900);

Table table = loadTable("walks.csv", "header");

//loop
for (TableRow row : table.rows()) {

//creates walk object 
  walks.add(
    new Walk(
      row.getInt("Duration"),
      row.getString("Pace"),
      row.getInt("Turns"),
      row.getString("Surface"),
      row.getInt("Breaks")
    )
  );
}

visibleWalks = walks.size();

int walksPerWeek = 7;

int totalWeeks =
  ceil(walks.size() / float(walksPerWeek));
  
//array to store week positions
  weekX = new float[totalWeeks];
  weekY = new float[totalWeeks];

for (int i = 0; i < totalWeeks; i++) {

  weekX[i] =
    200 + (i % 4) * 220 +
    random(-40, 40);

  weekY[i] =
    170 + (i / 4) * 220 +
    random(-40, 40);
}

}
void draw() {

  background(#F0DCEE);

  hoverText = "";

  int walksPerWeek = 7;

  int totalWeeks =
  ceil(visibleWalks / float(walksPerWeek));

int startWeek = page * weeksPerPage;
//stop loop after all weeks visible

int endWeek =
  min(
    startWeek + weeksPerPage,
    totalWeeks
  );

//each circle (week) drawn
for (int week = startWeek;
     week < endWeek;
     week++) {

  int pageWeek = week - startWeek;

float centreX =
  170 + (pageWeek % 3) * 240;

float centreY =
  180 + (pageWeek / 3) * 240;

    float radius = 60;

    stroke(#FFFAFE);
    strokeWeight(3);
    noFill();

    circle(
      centreX,
      centreY,
      radius * 2
    );

    fill(#917FCE);
    textAlign(CENTER);
    textSize(12);

//week label
    text(
      "Week " + (week + 1),
      centreX,
      centreY + 90
    );

//assign walks to week
    int startIndex =
      week * walksPerWeek;

    int endIndex =
      min(
      startIndex + walksPerWeek,
      visibleWalks
      );

    for (int i = startIndex;
         i < endIndex;
         i++) {

      Walk walk = walks.get(i);

      float angle =
        map(
          i - startIndex,
          0,
          walksPerWeek,
          0,
          TWO_PI
        );

      drawWalk(
        walk,
        centreX,
        centreY,
        radius,
        angle,
        i + 1
      );
    }
  }

//show box hovering over walk
  if (!hoverText.equals("")) {

    fill(255);
    stroke(0);

    rect(
      mouseX + 15,
      mouseY + 15,
      180,
      110,
      10
    );

    fill(0);

    textAlign(LEFT);

//display walk informartion
    text(
      hoverText,
      mouseX + 25,
      mouseY + 35
    );
  }

// PAGE NUMBER
//calculate total pages needed
int totalPages =
  ceil(
    ceil(walks.size() / 7.0)
    / float(weeksPerPage)
  );

//page numbers
text(
  "Page " + (page + 1)
  + " / "
  + totalPages,
  width/2,
  680
);

// ===== KEY BOX =====

fill(#F0D5E5);
stroke(#FFFFFF);
strokeWeight(3);
rect(820, 110, 230, 420, 15);

fill(#FFFFFF);
textAlign(LEFT);
textSize(22);
text("KEY", 835, 145);

textSize(18);

text(
  "Colour = Pace\n\n" +
  "Blue = Slow\n" +
  "Pink = Moderate\n" +
  "Purple = Fast\n\n" +
  "Length = Duration\n" +
  "Longer line = Longer walk\n\n" +
  "Squiggles = Turns\n" +
  "More squiggles = More turns\n\n" +
  "Wiggle size = Surface\n" +
  "Small = Pavement\n" +
  "Medium = Grass\n" +
  "Large = Gravel",
  835,
  190
);

//buttons

fill(#C488B6);
stroke(#FFFFFF);
strokeWeight(3);
rect(450, 600, 120, 60);

fill(#FFFFFF);
textSize(20);
textAlign(CENTER, CENTER);
text(" Previous page ", 510, 630);

fill(#B288C4);
rect(600, 600, 120, 60);

fill(#FFFFFF);
text("Next page", 660, 630);

fill(0);
textSize(18);

}

//button clicking 
void mousePressed() {

  int totalPages =
    ceil(
      ceil(walks.size() / 7.0)
      / float(weeksPerPage)
    );

  // Previous
  if (mouseX > 450 &&
      mouseX < 570 &&
      mouseY > 600 &&
      mouseY < 660) {

    if (page > 0) {
      page--;
    }
  }

  // Next
  if (mouseX > 600 &&
      mouseX < 720 &&
      mouseY > 600 &&
      mouseY < 660) {

    if (page < totalPages - 1) {
      page++;
    }
  }
}

void drawWalk(

  Walk walk,      // Current walk being drawn
  float cx,       // Circle centre x
  float cy,       // Circle centre y
  float radius,   // Circle radius
  float angle,    // Position around circle
  int walkNumber

) {

  // PACE = COLOUR

  if (walk.pace.equals("slow")) {

    stroke(#BDCBF0); // blue
  }
  else if (walk.pace.equals("moderate")) {

    stroke(#E09AB4); // dark prink
  }
  else {

    stroke(#917FCE); // prurple
  }


  // SURFACE = WIGGLE HEIGHT

  float amplitude;

  if (walk.surface.equals("pavement")) {

    // Small wiggles
    amplitude = 5;
  }
  else if (walk.surface.equals("grass")) {

    // Medium wiggles
    amplitude = 15;
  }
  else if (walk.surface.equals("gravel")) {

    // Large wiggles
    amplitude = 25;
  }
  else {

    amplitude = 10;
  }

  // DURATION = PATH LENGTH

  float pathLength = walk.duration * 0.7;

  noFill();
  strokeWeight(2);


  beginShape();

  float finalX = 0;
  float finalY = 0;

  // Move along the path

  for (float d = 0; d <= pathLength; d += 4) {

    // TURNS = WIGGLE FREQUENCY

float turnsVisual =
  map(
    walk.turns, 0, 20, 0, 4
);

float wave =
  sin(
    map(
      d,
      0,
      pathLength,
      0,
      TWO_PI * turnsVisual
    )
  ) * amplitude;

    // Move inward from the circle edge

    float r = radius - d;

    // Stop paths overlapping

    if (r < 8) {
    r = 8;
}


    // X position

    float x =

      cx +
      cos(angle) * r +

      // Adds wiggle sideways

      cos(angle + HALF_PI) * wave;

    // Y position

    float y =

      cy +
      sin(angle) * r +

      // Adds wiggle sideways

      sin(angle + HALF_PI) * wave;

    vertex(x, y);

    // Remember the last point

    finalX = x;
    finalY = y;
  }

  endShape();

 
  // HOVER DETECTION
//measure distance between mouse and endpoint

  float hoverDistance =

    dist(
    mouseX,
    mouseY,
    finalX,
    finalY
    );

  // If mouse is close to endpoint

  if (hoverDistance < 20) {

    hoverText =

      "Walk #" + walkNumber + "\n\n" +

      walk.duration + " mins\n" +

      walk.pace + " pace\n" +

      walk.turns + " turns\n" +

      walk.surface + "\n" +

      walk.breaks + " breaks";

    // Small dot showing selected walk

    noStroke();
    fill(0);

    circle(
      finalX,
      finalY,
      12
      );
  }
}



// WALK CLASS

class Walk {

  // Variables that store one walk's data

  int duration;
  String pace;
  int turns;
  String surface;
  int breaks;

  // Constructor creating new walk

  Walk(

    int duration,
    String pace,
    int turns,
    String surface,
    int breaks

  ) {

    // "this" means this object's variables

    this.duration = duration;
    this.pace = pace;
    this.turns = turns;
    this.surface = surface;
    this.breaks = breaks;
  }
}
