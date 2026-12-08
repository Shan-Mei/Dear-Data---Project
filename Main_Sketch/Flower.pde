class Flower {

  // Attributes
  float x;
  String platform;
  String day;
  String date;
  String time;
  String reason;

  // Constructor
  Flower(float xPosition, String p, String d, String dt, String t, String r) {

    x = xPosition;
    platform = p;
    day = d;
    date = dt;
    time = t;
    reason = r;
  }

  // Display petal for each interaction
  void drawPetals(float centreX, float centreY, int i, int total) {

    // calculate angle of petal
    float angle = 0 + TWO_PI * i / total;

    PImage img = null;

    if (platform.equals("Messages")) {
      img = Messages;
    } else if (platform.equals("Instagram")) {
      img = Instagram;
    } else if (platform.equals("Snapchat")) {
      img = Snapchat;
    } else if (platform.equals("WhatsApp")) {
      img = WhatsApp;
    } else if (platform.equals("Facetime")) {
      img = Facetime;
    } else if (platform.equals("Phone")) {
      img = Phone;
    }

    // Petal colours - assigned to reasons

    // purple
    if (reason.equals("Gossip")) {
      fill(#C76EE8, 200);
      // orange
    } else if (reason.equals("Asking question")) {
      fill(#F0AE4B, 200);
      // green
    } else if (reason.equals("Bored- passing time")) {
      fill(#88ED98, 200);
      // pink
    } else if (reason.equals("Responding to")) {
      fill(#F56FAE, 200);
      // white
    } else if (reason.equals("work")) {
      fill(#FFFCFE, 200);
      // red
    } else if (reason.equals("Serious")) {
      fill(#F05C41, 200);
      // yellow
    } else if (reason.equals("Tiktoks/Reels/Photo")) {
      fill(#FFE355, 200);
      // blue
    } else if (reason.equals("Emotional dump")) {
      fill(#5684E5, 200);
      // teal
    } else if (reason.equals("Activity")) {
      fill(#5BE0ED, 200);
      // dark grey
    } else {
      fill(#5E6464, 200);
    }

    // petal angle around centre
    pushMatrix();
    translate(centreX, centreY);
    rotate(angle);

    noStroke();
    ellipse(0, -55, 35, 55);

    if (img != null) {
      imageMode(CENTER);
      image(img, 0, -55, 25, 25);
    }
    popMatrix();

    if (hoveringMouse(centreX, centreY, i, total)) {
      // box in screen corner to contain the time each conversation via platform happened
      fill (#F2F0E3, 250);
      rect(10, 60, 130, 60, 12);

      fill(0);
      textSize(15);
      textAlign(CENTER, CENTER);
      text("Time: " + time, 75, 90);
    }
  }

  // checks if mouse position is within each petal
  boolean hoveringMouse(float centreX, float centreY, int i, int total) {

    float angle = TWO_PI * i / total;
    float petalXPos = centreX + sin(angle) * 55;
    float petalYPos = centreY - cos(angle) * 55;
    //
    float dist = dist(mouseX, mouseY, petalXPos, petalYPos);

    if (dist < 27.5) {

      return true;
    } else {
      return false;
    }
  }
}
