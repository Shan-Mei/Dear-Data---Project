PImage Messages;
PImage Instagram;
PImage Snapchat;
PImage WhatsApp;
PImage Facetime;
PImage Phone;

Table data;
int totalPlatforms = 0;

ArrayList<DataPoint> points = new ArrayList<DataPoint>();
ArrayList<String> dates = new ArrayList<String>();

String[] days = {
  "Mon", "Tues", "Wed", "Thur", "Fri", "Sat", "Sun"
};

int[] dayPositions = {75, 225, 375, 525, 675, 825, 975};

void setup() {
  
  size(1050, 840);
  
  Messages = loadImage("Messages.png");
  Instagram = loadImage("Instagram.png");
  Snapchat = loadImage("Snapchat.png");
  WhatsApp = loadImage("WhatsApp.png");
  Facetime = loadImage("Facetime.png");
  Phone = loadImage("Phone.png");
  
  data = loadTable("data.csv", "header");
  
  for (TableRow row : data.rows()) {
   
    totalPlatforms++;
    
    String day = row.getString("Day of week");
    String date = row.getString("Date");
    String time = row.getString("Time");
    String platform = row.getString("Platform");
    String reason = row.getString("Reason");
    
    // storing each date once
    if (!dates.contains(date)) {
      dates.add(date);
    }
    // find x-position for weekday
    float x = 0;
    
    for (int i = 0; i < days.length; i++) {
     
      if (day.equals(days[i]) || (day.equals("Tues") && days[i].equals("Tues"))) {
        x =  dayPositions[i];
        break;
      }
    }
    DataPoint point = new DataPoint(
     x, platform, day, date, time, reason);
     
     points.add(point);
  }
  println("Total interactions: " + totalPlatforms); // <-- prints total number of platform interactions
}

void draw() {
 
 background(#EDEACB);
 
 drawDayGrid();
 
 displayFlowers();
}

void drawDayGrid() {
  
   textAlign(CENTER);
  textSize(20);
  fill(#456B78);

  for (int i = 0; i < days.length; i++) {

    float x = dayPositions[i];

    text(days[i], x, 40);

    stroke(#B7E0E5);
    strokeWeight(1);
    line(x, 60, x, height);
  }
  noStroke();
}

void displayFlowers() {
  
 for (int d = 0; d < dates.size(); d++) {
   String currentDate = dates.get(d);
   ArrayList<DataPoint> dayPoints = new ArrayList<DataPoint>();
   
   // collect all interactions for this date
   for (DataPoint point : points) {
     if (point.date.equals(currentDate)) {
       dayPoints.add(point);
     }
   }
   // sorting interactions from earliest to latest
   for (int i = 0; i< dayPoints.size(); i++) {
     
     for (int j = i +1; j < dayPoints.size(); j++) {
       
       DataPoint first = dayPoints.get(i);
       DataPoint second = dayPoints.get(j);
       
       if (first.time.compareTo(second.time) > 0) {
         
         dayPoints.set(i, second);
         dayPoints.set(j, first);
       }
     }
   }
   if (dayPoints.size() > 0) {
     
     // find flower center
     float centreX = dayPoints.get(0).x;
     
     // position each week on a separate row
     int week = (d + 2) / 7;
     float centreY = 170 + week * 265;
     
     // draw one petal for each interaction
     for (int i = 0; i < dayPoints.size(); i++) {
       
       dayPoints.get(i).displayPetal(
       centreX, centreY, i, dayPoints.size()
       );
     }
     // Draw the date circle in the middle
     noStroke();
     fill(#AF9B7F);
     stroke(#20143E);
     strokeWeight(1.5);
     ellipse(centreX, centreY, 65, 65);

     // Display date
      noStroke();
      fill(#F7E8D4);
      textAlign(CENTER, CENTER);
      textSize(17);
      text(currentDate, centreX, centreY);
    }
  }
}
