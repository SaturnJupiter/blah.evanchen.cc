unitsize(1.3cm);
pair[] targets = {
  (0,0),
  (1.7,0),
  (3,1),
  (5,1),
  (3,-1),
  (5,-1),
  (6.3,0),
  (8,0),
  (4,0),
};

real radius = 0.4;
for (int i=0; i<9; ++i) {
  filldraw(circle(targets[i], radius), palecyan, black+1.5);
}

void draw_implication(int i, int j, arrowbar ar) {
  pair A = targets[i];
  pair B = targets[j];
  pair P = A + radius * dir(B-A);
  pair Q = B + radius * dir(A-B);
  draw(P--Q, ar, Margins);
}

draw_implication(0, 1, EndArrow);
draw_implication(1, 2, EndArrow);
draw_implication(1, 4, EndArrow);
draw_implication(2, 3, Arrows);
draw_implication(4, 5, Arrows);
draw_implication(3, 6, EndArrow);
draw_implication(5, 6, EndArrow);
draw_implication(6, 7, Arrows);
draw_implication(1, 8, EndArrow);
draw_implication(8, 6, EndArrow);
