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
};

real radius = 0.4;
for (int i=0; i<8; ++i) {
  filldraw(circle(targets[i], radius), palecyan, black+1.5);
}

void draw_implication(int i, int j, bool bidir) {
  pair A = targets[i];
  pair B = targets[j];
  pair P = A + radius * dir(B-A);
  pair Q = B + radius * dir(A-B);
  draw(P--Q, bidir ? Arrows : EndArrow, Margins);
}

draw_implication(0, 1, false);
draw_implication(1, 2, false);
draw_implication(1, 4, false);
draw_implication(2, 3, true);
draw_implication(4, 5, true);
draw_implication(3, 6, false);
draw_implication(5, 6, false);
draw_implication(6, 7, true);
