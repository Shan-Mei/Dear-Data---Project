class DataPoint {

  // Attributes
  float x;
  String platform;
  String day;
  String date;
  String time;
  String reason;

  // Constructor
  DataPoint(float xPosition, String p, String d,
    String dt, String t, String r) {

    x = xPosition;
    platform = p;
    day = d;
    date = dt;
    time = t;
    reason = r;
  }

  // Display petal for each interaction
  void displayPetal(float centreX, float centreY, int i, int total) {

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

    // Choose petal colour
    if (platform.equals("Messages")) {
      fill(#5AB2B1, 100);
    } else if (platform.equals("Instagram")) {
      fill(250, 86, 220, 100);
    } else if (platform.equals("Snapchat")) {
      fill(250, 244, 43, 100);
    } else if (platform.equals("WhatsApp")) {
      fill(91, 232, 84, 100);
    } else if (platform.equals("Facetime")) {
      fill(#5F5652, 100);
    } else {
      fill(250, 86, 45, 100);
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
  }
}
