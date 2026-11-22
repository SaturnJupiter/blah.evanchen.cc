size(15cm);
usepackage("amsmath");
defaultpen(fontsize(11pt));
pair origin = (0,0);

pair v1 = (4,1);
pair v2 = (1.6,2);
pair w = (-2,3.3);

picture base;
picture west, east;

fill(west, origin--v1--(v1+w)--w--cycle, palecyan);
fill(west, shift(v1)*(origin--v2--(v2+w)--w--cycle), paleblue);
fill(east, origin--(v1+v2)--(v1+v2+w)--w--cycle, palegreen);

dot(base, "$\mathbf{0}$", origin, dir(225));
dot(base, "$\mathbf{v}_1$", v1, dir(270));
dot(base, "$\mathbf{v}_1 + \mathbf{v}_2$", v1+v2, dir(315));
dot(base, "$\mathbf{w}$", w, dir(180));
dot(base, v1+w);
dot(base, v1+v2+w);

draw(base, "$+\mathbf{w}$", origin--w, dir(225), black, EndArrow,  Margins);
draw(base, "$+\mathbf{w}$", v1--(v1+w), black, EndArrow, Margins);
draw(base, "$+\mathbf{w}$", (v1+v2)--(v1+v2+w), black, EndArrow, Margins);

add(west, base);
add(east, base);

picture pic;
for (int flag=0; flag<=1; ++flag) {
  pic = flag == 0 ? west : east;
  pen bpen = blue + (flag == 0 ? solid : dashed);
  arrowbar barr = flag == 0 ? EndArrow : None;
  draw(pic, flag == 0 ? "$+\mathbf{v}_1$" : "", origin--v1, bpen, barr, Margins);
  draw(pic, flag == 0 ? "$+\mathbf{v}_2$" : "", v1--(v1+v2), bpen, barr, Margins);
  draw(pic, flag == 0 ? "$+\mathbf{v}_1$" : "", w--(v1+w), bpen, barr, Margins);
  draw(pic, flag == 0 ? "$+\mathbf{v}_2$" : "", (v1+w)--(v1+v2+w), bpen, barr, Margins);

  pen gpen = deepgreen + (flag == 0 ? dashed : solid);
  arrowbar garr = flag == 0 ? None : EndArrow;
  draw(pic, flag == 0 ? "" : "$+\mathbf{v}_1+\mathbf{v}_2$", origin--(v1+v2), dir(160),  gpen, garr, Margins);
  draw(pic, flag == 0 ? "" : "$+\mathbf{v}_1+\mathbf{v}_2$", w--(v1+v2+w), dir(160), gpen, garr, Margins);
}

label(west, "$\boxed{\mathbf{v}_1 \wedge \mathbf{w} + \mathbf{v}_2 \wedge \mathbf{w}}$", (3,-2));
label(east, "$\boxed{(\mathbf{v}_1 + \mathbf{v}_2) \wedge \mathbf{w}}$", (3,-2));

add(west);
add(shift(12,0)*east);
