// Self-tiling set of three shapes, nine 30-60-90 triangles each
// Each of these shapes can be cut into one 1/sqrt(3)-size copy of all 3,
// itself included. Lee Sallows introduced the idea in 'On Self-Tiling Tile
// Sets', Mathematics Magazine 85 (2012). Found with tools/setiset_tri.cpp,
// which tries every set whose pieces sit on the grid.
// 6 of the 9 pieces are mirror images. Dissections from tools/make_set_tri.py.
//
// Pieces from setDepth d: 3^d in each big shape.
//   side = length of one grid step on the big shapes (mm)
//   gap  = space left between neighbouring pieces (mm, same at every depth)

setDepth = 2;
side = 90;           // mm (smallest grid step = side / sqrt(3)^setDepth = 30 mm)
gap = 0.8;           // mm
showOutline = false;

// Grid steps: x to the right, y up and to the right at 60 degrees
function slant(p) = [p[0] + p[1] / 2, p[1] * sqrt(3) / 2];

corners = [
    [[0, 0], [0.75, 0.4330127], [1, 0], [1, 1.732051]],
    [[0, 0], [1.5, 0.8660254], [0.75, 1.299038]],
    [[0, 0], [1.5, 0.8660254], [1.25, 1.299038], [0.5, 0.8660254]]
];
module Tile(which) { polygon(points = corners[which]); }

// How to cut each big shape, in small-piece grid steps: [x, y, turn, mirrored, which tile]
pieces = [
    [[0,0,300,1,1], [1,1,0,1,2], [0,2,0,1,0]],
    [[0,0,300,1,2], [0,1,300,1,0], [0,3,60,1,1]],
    [[-1,2,0,0,1], [0,2,180,0,0], [0,3,180,0,2]]
];

colours = ["green", "gold", "white", "red"];   // one per shape

module RecursiveCall(depth, which, k = 1)
{
    if (depth == 0)
        color(colours[which]) offset(delta = -gap / 2 / (side * k)) Tile(which);
    else
        for (p = pieces[which])
            rotate(-30) scale(1 / sqrt(3)) translate(slant(p)) rotate(p[2]) mirror([p[3], 0])
                RecursiveCall(depth - 1, p[4], k / sqrt(3));
}

places = [[0, 0], [1.35, 0], [3.2, 0]];
scale(side) for (i = [0 : 2]) translate(places[i])
{
    RecursiveCall(setDepth, i);
    if (showOutline) color("gray", 0.3) Tile(i);
}
