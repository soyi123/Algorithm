
int[][] table = {
  { 6,  7, 12, -5,  5,  3, 11, 3},
  {-8, 10, 14,  9,  7, 13,  8, 5},
  {11, 12,  7,  4,  8, -2,  9, 4}
};

// 조약돌 배치 패턴 4가지
int[][] patterns = {
  {1, 0, 0},
  {0, 1, 0},
  {0, 0, 1},
  {1, 0, 1}
};

String[] patternNames = {
  "P1", "P2", "P3", "P4"
};

int n = 8;

// DP 배열과 이전 패턴 저장
int[][] dp;
int[][] parent;

// 최적의 배치 경로
int[] selectedPattern;

int maxSum = 0;
boolean solved = false;


// 프로그램 초기 설정
void setup() {
  size(950, 680);
  textSize(16);
  calculateDP();
}


// 두 패턴이 서로 호환되는지 확인
boolean isCompatible(int p1, int p2) {

  for (int r = 0; r < 3; r++) {
    if (patterns[p1][r] == 1 &&
        patterns[p2][r] == 1) {
      return false;
    }
  }

  return true;
}


// 특정 열과 패턴의 점수 계산
int getValue(int col, int pattern) {

  int sum = 0;

  for (int r = 0; r < 3; r++) {
    if (patterns[pattern][r] == 1) {
      sum += table[r][col];
    }
  }

  return sum;
}


// Dynamic Programming 실행
void calculateDP() {

  dp = new int[n][4];
  parent = new int[n][4];

  // 첫 번째 열 초기화
  for (int p = 0; p < 4; p++) {
    dp[0][p] = getValue(0, p);
    parent[0][p] = -1;
  }

  // 두 번째 열부터 DP 계산
  for (int col = 1; col < n; col++) {

    for (int p = 0; p < 4; p++) {

      int best = Integer.MIN_VALUE;
      int bestPrevious = -1;

      // 이전 열의 패턴과 호환성 검사
      for (int q = 0; q < 4; q++) {

        if (isCompatible(p, q)) {

          int candidate = dp[col - 1][q];

          if (candidate > best) {
            best = candidate;
            bestPrevious = q;
          }
        }
      }

      // 현재 열의 최대 점수 계산
      dp[col][p] = best + getValue(col, p);
      parent[col][p] = bestPrevious;
    }
  }

  // 마지막 열에서 최대값 찾기
  maxSum = Integer.MIN_VALUE;
  int bestPattern = -1;

  for (int p = 0; p < 4; p++) {
    if (dp[n - 1][p] > maxSum) {
      maxSum = dp[n - 1][p];
      bestPattern = p;
    }
  }

  // 최적 경로 역추적
  selectedPattern = new int[n];

  int current = bestPattern;

  for (int col = n - 1; col >= 0; col--) {
    selectedPattern[col] = current;
    current = parent[col][current];
  }

  solved = true;
}


// Processing 화면 출력
void draw() {

  background(245);

  fill(30);
  textSize(25);
  text("Pebble Placement Problem", 40, 45);

  textSize(15);
  fill(90);
  text("Dynamic Programming - 3 x N Table", 40, 75);

  // 입력 테이블 표시
  fill(30);
  textSize(19);
  text("Input Table", 40, 120);

  float startX = 80;
  float startY = 150;
  float cellW = 90;
  float cellH = 45;

  // 테이블 그리기
  for (int r = 0; r < 3; r++) {

    for (int c = 0; c < n; c++) {

      float x = startX + c * cellW;
      float y = startY + r * cellH;

      if (solved &&
          patterns[selectedPattern[c]][r] == 1) {
        fill(100, 190, 130);
      } else {
        fill(255);
      }

      stroke(180);
      rect(x, y, cellW, cellH);

      fill(30);
      textAlign(CENTER, CENTER);
      text(table[r][c], x + cellW / 2,
           y + cellH / 2);
    }
  }

  // 최적 패턴 표시
  if (solved) {

    fill(30);
    textAlign(LEFT, CENTER);
    text("Selected Patterns:", 40, 330);

    for (int c = 0; c < n; c++) {
      textAlign(CENTER, CENTER);

      fill(30);
      text(patternNames[selectedPattern[c]],
           startX + c * cellW + cellW / 2,
           365);
    }
  }

  // DP 테이블 표시
  fill(30);
  textAlign(LEFT, CENTER);
  textSize(19);
  text("DP Table", 40, 410);

  for (int p = 0; p < 4; p++) {

    fill(30);
    textAlign(LEFT, CENTER);
    text(patternNames[p], 40, 450 + p * 35);

    for (int c = 0; c < n; c++) {

      fill(255);
      stroke(190);

      float x = startX + c * cellW;
      float y = 430 + p * 35;

      rect(x, y, cellW, 30);

      fill(30);
      textAlign(CENTER, CENTER);
      text(dp[c][p], x + cellW / 2,
           y + 15);
    }
  }

  // 최종 결과 표시
  fill(30);
  textAlign(LEFT, CENTER);
  textSize(21);

  text("Maximum Sum: " + maxSum, 40, 600);

  fill(70, 130, 90);
  textSize(15);
  text("Green cells represent selected pebbles.",
       40, 635);

  textAlign(LEFT, BASELINE);
}


// 마우스 클릭 시 DP 다시 실행
void mousePressed() {
  calculateDP();
}
