
import java.util.*;

// Number of vertices
int V = 6;

// Vertex positions
float[] nodeX = {150, 350, 550, 150, 350, 550};
float[] nodeY = {150, 150, 150, 400, 400, 400};

String[] nodeNames = {"A", "B", "C", "D", "E", "F"};

// Edge list
ArrayList<Edge> edges = new ArrayList<Edge>();

// Minimum Spanning Tree
ArrayList<Edge> mst = new ArrayList<Edge>();

// Union-Find parent array
int[] parent;
int[] rank;

int totalWeight = 0;
boolean completed = false;

String resultText = "Press RUN to execute Kruskal's Algorithm.";


// Initialize
void setup() {
  size(750, 650);

  // Create weighted graph
  edges.add(new Edge(0, 1, 4));
  edges.add(new Edge(0, 2, 3));
  edges.add(new Edge(1, 2, 2));
  edges.add(new Edge(1, 3, 5));
  edges.add(new Edge(2, 3, 3));
  edges.add(new Edge(2, 4, 6));
  edges.add(new Edge(3, 4, 1));
  edges.add(new Edge(3, 5, 5));
  edges.add(new Edge(4, 5, 2));

  resetAlgorithm();
}


// Initialize Union-Find
void initializeUnionFind() {
  parent = new int[V];
  rank = new int[V];

  for (int i = 0; i < V; i++) {
    parent[i] = i;
    rank[i] = 0;
  }
}


// Find operation with path compression
int find(int x) {

  if (parent[x] != x) {
    parent[x] = find(parent[x]);
  }

  return parent[x];
}


// Union operation with rank
boolean union(int a, int b) {

  int rootA = find(a);
  int rootB = find(b);

  if (rootA == rootB) {
    return false;
  }

  if (rank[rootA] < rank[rootB]) {
    parent[rootA] = rootB;
  }
  else if (rank[rootA] > rank[rootB]) {
    parent[rootB] = rootA;
  }
  else {
    parent[rootB] = rootA;
    rank[rootA]++;
  }

  return true;
}


// Kruskal's Algorithm
void kruskal() {

  resetAlgorithm();
  initializeUnionFind();

  // Sort edges by increasing weight
  Collections.sort(edges, new Comparator<Edge>() {
    public int compare(Edge a, Edge b) {
      return Integer.compare(a.weight, b.weight);
    }
  });

  // Select edges without creating a cycle
  for (Edge e : edges) {

    if (union(e.src, e.dest)) {

      mst.add(e);
      totalWeight += e.weight;

      println("Selected: " +
        nodeNames[e.src] + " - " +
        nodeNames[e.dest] +
        " Weight: " + e.weight);

      if (mst.size() == V - 1) {
        break;
      }
    }
    else {
      println("Rejected: " +
        nodeNames[e.src] + " - " +
        nodeNames[e.dest] +
        " (Cycle detected)");
    }
  }

  if (mst.size() == V - 1) {
    completed = true;
    resultText = "Minimum Total Weight: " + totalWeight;
  }
  else {
    resultText = "Graph is not connected.";
  }

  println("---------------------------");
  println(resultText);
}


// Reset algorithm
void resetAlgorithm() {

  mst.clear();
  totalWeight = 0;
  completed = false;

  resultText = "Press RUN to execute Kruskal's Algorithm.";
}


// Check whether an edge belongs to MST
boolean isSelected(Edge e) {

  for (Edge selected : mst) {

    if (selected == e) {
      return true;
    }
  }

  return false;
}


// Draw the program
void draw() {

  background(245);

  // Title
  fill(30);
  textAlign(CENTER, CENTER);
  textSize(27);

  text("Minimum Spanning Tree", width / 2, 40);

  textSize(16);
  fill(100);

  text("Kruskal's Algorithm", width / 2, 75);

  // Draw all edges
  for (Edge e : edges) {

    if (isSelected(e)) {
      stroke(40, 170, 90);
      strokeWeight(5);
    }
    else {
      stroke(180);
      strokeWeight(2);
    }

    line(
      nodeX[e.src], nodeY[e.src],
      nodeX[e.dest], nodeY[e.dest]
    );

    // Edge weight
    float midX = (nodeX[e.src] + nodeX[e.dest]) / 2;
    float midY = (nodeY[e.src] + nodeY[e.dest]) / 2;

    fill(30);
    noStroke();
    ellipse(midX, midY, 28, 28);

    fill(255);
    textSize(13);
    text(e.weight, midX, midY);
  }

  // Draw vertices
  for (int i = 0; i < V; i++) {

    fill(80, 140, 220);
    stroke(40);
    strokeWeight(2);

    ellipse(nodeX[i], nodeY[i], 55, 55);

    fill(255);
    textSize(20);
    text(nodeNames[i], nodeX[i], nodeY[i]);
  }

  // Result information
  fill(30);
  textSize(19);

  text("Selected Edges: " + mst.size(),
       width / 2, 500);

  text("Minimum Cost: " + totalWeight,
       width / 2, 530);

  fill(80);
  textSize(14);

  text(resultText, width / 2, 560);

  // Buttons
  drawButton(210, 590, 140, 40,
             "RUN", color(50, 150, 90));

  drawButton(400, 590, 140, 40,
             "RESET", color(130));
}


// Draw button
void drawButton(float x, float y,
                float w, float h,
                String label, color buttonColor) {

  fill(buttonColor);
  noStroke();

  rect(x, y, w, h, 8);

  fill(255);
  textAlign(CENTER, CENTER);
  textSize(16);

  text(label, x + w / 2, y + h / 2);
}


// Mouse click event
void mousePressed() {

  // Run button
  if (mouseX >= 210 && mouseX <= 350 &&
      mouseY >= 590 && mouseY <= 630) {

    kruskal();
  }

  // Reset button
  else if (mouseX >= 400 && mouseX <= 540 &&
           mouseY >= 590 && mouseY <= 630) {

    resetAlgorithm();
  }
}


// Edge class
class Edge {

  int src;
  int dest;
  int weight;

  Edge(int src, int dest, int weight) {
    this.src = src;
    this.dest = dest;
    this.weight = weight;
  }
}
