
import java.util.*;

// Graph data
ArrayList<ArrayList<Integer>> graph;

// Node positions
float[] nodeX = {350, 180, 520, 100, 260, 440, 610};
float[] nodeY = {130, 250, 250, 430, 430, 430, 430};

// Node information
String[] nodeNames = {"A", "B", "C", "D", "E", "F", "G"};

boolean[] visited;
int[] visitOrder;

int orderCount = 0;

String resultText = "Select BFS or DFS to start.";
String algorithmName = "Graph Traversal";


// Initialize program
void setup() {
  size(750, 600);

  graph = new ArrayList<ArrayList<Integer>>();

  for (int i = 0; i < 7; i++) {
    graph.add(new ArrayList<Integer>());
  }

  // Create graph edges
  addEdge(0, 1);
  addEdge(0, 2);
  addEdge(1, 3);
  addEdge(1, 4);
  addEdge(2, 5);
  addEdge(2, 6);
  addEdge(3, 4);
  addEdge(4, 5);

  visited = new boolean[7];
  visitOrder = new int[7];

  resetGraph();
}


// Add an undirected edge
void addEdge(int a, int b) {
  graph.get(a).add(b);
  graph.get(b).add(a);
}


// Reset graph
void resetGraph() {
  for (int i = 0; i < 7; i++) {
    visited[i] = false;
    visitOrder[i] = -1;
  }

  orderCount = 0;
  resultText = "Select BFS or DFS to start.";
  algorithmName = "Graph Traversal";
}


// Breadth First Search
void BFS(int start) {

  resetGraph();

  algorithmName = "Breadth First Search";

  Queue<Integer> queue = new LinkedList<Integer>();

  visited[start] = true;
  queue.add(start);

  while (!queue.isEmpty()) {

    int current = queue.poll();

    visitOrder[current] = orderCount;
    orderCount++;

    for (int next : graph.get(current)) {

      if (!visited[next]) {
        visited[next] = true;
        queue.add(next);
      }
    }
  }

  showResult();
}


// Depth First Search
void DFS(int start) {

  resetGraph();

  algorithmName = "Depth First Search";

  dfsRecursive(start);

  showResult();
}


// Recursive DFS
void dfsRecursive(int current) {

  visited[current] = true;

  visitOrder[current] = orderCount;
  orderCount++;

  for (int next : graph.get(current)) {

    if (!visited[next]) {
      dfsRecursive(next);
    }
  }
}


// Display traversal result
void showResult() {

  resultText = "Traversal Order: ";

  for (int i = 0; i < orderCount; i++) {

    for (int j = 0; j < 7; j++) {

      if (visitOrder[j] == i) {

        resultText += nodeNames[j];

        if (i < orderCount - 1) {
          resultText += " -> ";
        }
      }
    }
  }

  println(algorithmName);
  println(resultText);
  println("--------------------------------");
}


// Draw program screen
void draw() {

  background(245);

  // Title
  fill(30);
  textAlign(CENTER, CENTER);
  textSize(27);
  text("BFS and DFS Graph Traversal", width / 2, 40);

  textSize(14);
  fill(100);
  text("Starting Node: A", width / 2, 75);

  // Draw edges
  stroke(150);
  strokeWeight(3);

  for (int i = 0; i < 7; i++) {

    for (int next : graph.get(i)) {

      if (i < next) {
        line(
          nodeX[i], nodeY[i],
          nodeX[next], nodeY[next]
        );
      }
    }
  }

  // Draw nodes
  for (int i = 0; i < 7; i++) {

    if (visited[i]) {
      fill(80, 180, 120);
    } else {
      fill(220);
    }

    stroke(70);
    strokeWeight(2);

    ellipse(nodeX[i], nodeY[i], 55, 55);

    fill(30);
    textAlign(CENTER, CENTER);
    textSize(19);
    text(nodeNames[i], nodeX[i], nodeY[i]);

    // Visit order
    if (visited[i]) {

      fill(30);
      textSize(12);

      text(
        visitOrder[i] + 1,
        nodeX[i],
        nodeY[i] + 38
      );
    }
  }

  // Algorithm name
  fill(30);
  textSize(19);
  text(algorithmName, width / 2, 490);

  // Result
  fill(50);
  textSize(15);
  text(resultText, width / 2, 520);

  // Buttons
  drawButton(120, 550, 140, 35, "BFS", color(70, 140, 220));
  drawButton(305, 550, 140, 35, "DFS", color(60, 170, 110));
  drawButton(490, 550, 140, 35, "RESET", color(150));
}


// Draw button
void drawButton(
  float x, float y,
  float w, float h,
  String label,
  color buttonColor
) {

  fill(buttonColor);
  noStroke();

  rect(x, y, w, h, 8);

  fill(255);
  textAlign(CENTER, CENTER);
  textSize(15);

  text(label, x + w / 2, y + h / 2);
}


// Handle mouse click
void mousePressed() {

  // BFS button
  if (mouseX >= 120 && mouseX <= 260 &&
      mouseY >= 550 && mouseY <= 585) {

    BFS(0);
  }

  // DFS button
  else if (mouseX >= 305 && mouseX <= 445 &&
           mouseY >= 550 && mouseY <= 585) {

    DFS(0);
  }

  // Reset button
  else if (mouseX >= 490 && mouseX <= 630 &&
           mouseY >= 550 && mouseY <= 585) {

    resetGraph();
  }
}
