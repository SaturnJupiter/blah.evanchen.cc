size(6cm);
usepackage("amsmath");
defaultpen(fontsize(11pt));
pair origin = (0,0);

pair v = (4,1);
pair w = (2,3);
dot("$\mathbf{0}$", origin, dir(225));
dot("$\mathbf{v} = a\mathbf{e}_1 + b\mathbf{e}_2$", v, dir(-45), red);
dot("$\mathbf{w} = c\mathbf{e}_1 + d\mathbf{e}_2$", w, dir(135), red);
dot("$\mathbf{v}+\mathbf{w}$", v+w, dir(45));
label("$ad-bc$", (v+w)/2, blue);
fill(origin--v--(v+w)--w--cycle, opacity(0.1)+lightcyan);
draw(origin--v, EndArrow, Margins);
draw(origin--w, EndArrow, Margins);
draw(v--(v+w), EndArrow, Margins);
draw(w--(v+w), EndArrow, Margins);
