class Flower {

  // Attributes
  float x;
  String platform;
  String day;
  String date;
  String time;
  String reason;

  // Constructor
  Flower(float xPosition, String p, String d,
    String dt, String t, String r) {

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
      fill(#C76EE8, 100);
      // orange
    } else if (reason.equals("Asking question")) {
      fill(#F0AE4B, 100);
      // green
    } else if (reason.equals("Bored- passing time")) {
      fill(#88ED98, 100);
      // pink
    } else if (reason.equals("Responding to")) {
      fill(#F56FAE, 100);
      // white
    } else if (reason.equals("work")) {
      fill(#F56FAE, 100);
      // red
    } else if (reason.equals("Serious")) {
      fill(#F05C41, 100);
      // yellow
    } else if (reason.equals("Tiktoks/Reels/Photo")) {
      fill(#FFE355, 100);
      // blue
    } else if (reason.equals("Emotional dump")) {
      fill(#5684E5, 100);
      // teal
    } else if (reason.equals("Activity")) {
      fill(#5BE0ED, 100);
      // dark grey
    } else {
      fill(#5BE0ED, 100);
    }

    // Rotate around the flower centre
    pushMatrix();

    translate(centreX, centreY);
    rotate(angle);

    // Draw petal
    noStroke();
    ellipse(0, -55, 35, 55);

    // Draw platform image in middle
    if (img != null) {
      imageMode(CENTER);
      image(img, 0, -55, 25, 25);
    }
    popMatrix();

    if (hoveringMouse(centreX, centreY, i, total)) {
      
      fill (#F2F0E3, 240);
      rect(mouseX - 20, mouseY, 130, 60, 12);
      
      fill(0);
      textSize(15);
      textAlign(LEFT);
      text("Time: " + time, mouseX + 10, mouseY + 35);
     
    }
  }

  boolean hoveringMouse(float centreX, float centreY, int i, int total) {

    float angle = 0 + TWO_PI * i / total;

    // calculate petal centre first
    float petalXPos = centreX + sin(angle) * 55;
    float petalYPos = centreY - cos(angle) * 55;

    // calculate distance between the petal and mouse
    float dist = dist(mouseX, mouseY, petalXPos, petalYPos);

    if (dist < 27.5) {

      return true;
    } else {
      return false;
    }
  }
}
