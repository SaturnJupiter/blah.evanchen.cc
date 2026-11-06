"""
Generate the 3x3 Lights Out figures used in src/lights-out.typ.
Run via `make lights-out` (or `make`) from the repository root.

The sprites (lit cell, unlit cell, star, finger) are copied from
media/lo-illustration.svg so the figures match that picture's style.

Outputs (in the same directory as this script):
  lo-grid.svg       3x3 board, all lights off, cells numbered 1-9
  lo-1.svg ...      board after selecting cell k from the all-off position
  lo-9.svg          (i.e. the lit cells are the move vector m_k)
  lo-press-1.svg    all-off board with cell 1 about to be selected
  lo-puzzle.svg     example puzzle p from the text (solved by selecting 2, 3, 6)
  lo-puzzle-m2.svg  p after selecting 2
  lo-sol-1.svg ...  solution of p step by step: each board marks the next
  lo-sol-4.svg      cell to select, and the last board is all off
  lo-arrow.svg      blue arrow, same height as the boards (for sequences)
"""

from pathlib import Path

N = 3
CELL = 50
FINGER_SCALE = 0.6

# Bounding box of the bare board (including its drop shadow), plus a small
# margin for strokes. Boards are cropped to this so there is no blank space;
# the box only grows when the finger sticks out past the board.
PAD = 2
BOARD_MIN = -PAD
BOARD_MAX = N * CELL + 6 + PAD
# Extent of TheFinger relative to its tip, before scaling.
FINGER_LEFT, FINGER_RIGHT, FINGER_DOWN = 54.3, 9.7, 101.7

DEFS = """\
\t<defs>
\t\t<radialGradient id="RadialGradientGreenlight"
\t\t\tcx="25" cy="25" r="26" fx="25" fy="25" gradientUnits="userSpaceOnUse">
\t\t\t<stop style="stop-color:#99ff99;stop-opacity:1" offset="0" />
\t\t\t<stop style="stop-color:#4ce54c;stop-opacity:1" offset="0.7" />
\t\t\t<stop style="stop-color:#00cc00;stop-opacity:1" offset="1" />
\t\t</radialGradient>
\t\t<rect id="Greenlight"
\t\t\tx="0" y="0" width="50" height="50" rx="8" ry="8"
\t\t\tstyle="fill:url(#RadialGradientGreenlight);stroke:#000000;stroke-width:2" />
\t\t<rect id="LightOut" width="50" height="50" rx="8" ry="8" x="0" y="0"
\t\t\tstyle="fill:#006600;stroke:#000000;stroke-width:2" />
\t\t<!-- star centered at (25,25) -->
\t\t<path id="PressHere" transform="translate(-500,-200)"
\t\t\td="M 525,203 C 526.06366,203 527.92616,212.55213 528.93776,212.88081 C 529.94936,213.2095 537.07076,206.57642 537.93128,207.20163 C 538.79179,207.82683 534.68399,216.64942 535.30919,217.50993 C 535.9344,218.37045 545.59456,217.19003 545.92324,218.20163 C 546.25193,219.21322 537.74287,223.93634 537.74287,225 C 537.74287,226.06366 546.25193,230.78678 545.92324,231.79837 C 545.59456,232.80997 535.9344,231.62955 535.3092,232.49007 C 534.68399,233.35058 538.79179,242.17317 537.93128,242.79837 C 537.07076,243.42358 529.94936,236.7905 528.93776,237.11919 C 527.92617,237.44787 526.06366,247 525,247 C 523.93634,247 522.07384,237.44787 521.06224,237.11919 C 520.05064,236.7905 512.92924,243.42358 512.06872,242.79837 C 511.20821,242.17317 515.31601,233.35058 514.69081,232.49007 C 514.0656,231.62955 504.40544,232.80997 504.07676,231.79837 C 503.74807,230.78678 512.25713,226.06366 512.25713,225 C 512.25713,223.93634 503.74807,219.21322 504.07676,218.20163 C 504.40544,217.19003 514.0656,218.37045 514.6908,217.50993 C 515.31601,216.64942 511.20821,207.82683 512.06872,207.20163 C 512.92924,206.57642 520.05064,213.2095 521.06224,212.88081 C 522.07383,212.55213 523.93634,203 525,203 z"
\t\t\tstyle="fill:#ffd800;stroke:#bb6600;stroke-width:1;stroke-linecap:butt;stroke-linejoin:miter;stroke-miterlimit:4" />
\t\t<!-- fingertip at (0,0) -->
\t\t<path id="TheFinger" transform="translate(-525,-223)"
\t\t\td="M 509.2485,324.67866 C 512.09064,312.18307 510.92072,312.17195 518.11527,299.46127 C 525.29046,286.78485 537.08653,277.38371 533.45086,272.03564 C 529.90089,266.8136 521.2351,276.64974 521.2351,276.64974 C 521.2351,276.64974 533.18538,268.99994 528.52082,262.84929 C 523.95601,256.83017 513.32253,268.56849 513.32253,268.56849 C 513.32253,268.56849 526.51449,258.56574 520.29383,253.39164 C 514.07318,248.21756 506.04618,262.76968 506.04618,262.76968 C 506.04618,262.76968 519.06771,243.0559 521.10633,239.81044 C 523.04145,236.72975 531.40634,227.25366 525.79384,223.21398 C 519.96026,219.01518 509.16404,235.25298 504.40748,241.5895 C 499.56472,248.04083 497.53725,250.36939 494.97457,252.94224 C 493.74974,254.17193 488.5689,261.92953 490.66313,256.23361 C 492.60161,250.96126 490.34954,234.54415 484.19901,232.26295 C 478.04847,229.98175 478.63093,238.70721 479.32058,244.21832 C 479.32263,255.25907 475.23848,268.3727 473.61886,273.07514 C 472.04206,277.65326 471.2446,287.75931 471.80617,295.25448 C 472.37811,302.88817 470.78292,307.64044 470.78292,307.64044"
\t\t\tstyle="fill:#e99b6b;stroke:#000000;stroke-width:1" />
\t</defs>
"""

LABEL_STYLE = (
    "font-size:24px;font-weight:bold;font-family:Liberation Sans,Arial,Helvetica,sans-serif;"
    "text-anchor:middle;fill:#dd0000;stroke:#ffffff;stroke-width:3;"
    "stroke-linejoin:round;paint-order:stroke"
)


def neighbors(k: int) -> set[int]:
    """Cells toggled by selecting cell k (1-indexed, row-major)."""
    r, c = divmod(k - 1, N)
    out = {k}
    for dr, dc in ((-1, 0), (1, 0), (0, -1), (0, 1)):
        rr, cc = r + dr, c + dc
        if 0 <= rr < N and 0 <= cc < N:
            out.add(rr * N + cc + 1)
    return out


def board(lit: set[int], selected: int | None) -> str:
    size = N * CELL
    x0 = y0 = BOARD_MIN
    x1 = y1 = BOARD_MAX
    if selected is not None:
        r, c = divmod(selected - 1, N)
        cx, cy = c * CELL + CELL / 2, r * CELL + CELL / 2
        x0 = min(x0, cx - FINGER_SCALE * FINGER_LEFT - PAD)
        x1 = max(x1, cx + FINGER_SCALE * FINGER_RIGHT + PAD)
        y1 = max(y1, cy + FINGER_SCALE * FINGER_DOWN + PAD)
    w, h = x1 - x0, y1 - y0
    lines = [
        '<?xml version="1.0" encoding="UTF-8" standalone="no"?>',
        (
            '<svg xmlns="http://www.w3.org/2000/svg" '
            'xmlns:xlink="http://www.w3.org/1999/xlink" version="1.1"'
        ),
        f'\twidth="{w:g}" height="{h:g}" viewBox="{x0:g} {y0:g} {w:g} {h:g}">',
        DEFS,
        (
            f'\t<rect width="{size}" height="{size}" rx="8" ry="8" x="6" y="6" '
            'style="fill:#cccccc;stroke:none" />'
        ),
        (
            f'\t<rect width="{size}" height="{size}" rx="8" ry="8" x="0" y="0" '
            'style="fill:#cccccc;stroke:#000000;stroke-width:2" />'
        ),
    ]
    for k in range(1, N * N + 1):
        r, c = divmod(k - 1, N)
        sprite = "Greenlight" if k in lit else "LightOut"
        lines.append(
            f'\t<use xlink:href="#{sprite}" '
            f'transform="translate({c * CELL},{r * CELL})" />'
        )
    for k in range(1, N * N + 1):
        if k == selected:
            continue
        r, c = divmod(k - 1, N)
        x, y = c * CELL + CELL / 2, r * CELL + CELL / 2 + 8.5
        lines.append(f'\t<text x="{x}" y="{y}" style="{LABEL_STYLE}">{k}</text>')
    if selected is not None:
        r, c = divmod(selected - 1, N)
        x, y = c * CELL, r * CELL
        cx, cy = x + CELL / 2, y + CELL / 2
        lines.append(
            f'\t<use xlink:href="#PressHere" transform="translate({x},{y})" />'
        )
        lines.append(
            f'\t<use xlink:href="#TheFinger" '
            f'transform="translate({cx},{cy}) scale({FINGER_SCALE})" />'
        )
    lines.append("</svg>")
    return "\n".join(lines) + "\n"


def arrow() -> str:
    """The blue arrow from lo-illustration.svg, vertically centered on the board.

    It has the same height as a board, so sizing both by height lines them up.
    """
    y = N * CELL / 2 - 10
    return (
        "\n".join(
            [
                '<?xml version="1.0" encoding="UTF-8" standalone="no"?>',
                (
                    f'<svg xmlns="http://www.w3.org/2000/svg" version="1.1" '
                    f'width="40" height="{BOARD_MAX - BOARD_MIN}" '
                    f'viewBox="0 {BOARD_MIN} 40 {BOARD_MAX - BOARD_MIN}">'
                ),
                (
                    f'\t<polygon transform="translate(0,{y})" '
                    'points="23,0 40,10 23,20 23,14 0,14 0,6 23,6" '
                    'style="fill:#0000ff;stroke:none" />'
                ),
                "</svg>",
            ]
        )
        + "\n"
    )


def main() -> None:
    here = Path(__file__).resolve().parent
    (here / "lo-grid.svg").write_text(board(set(), None))
    for k in range(1, N * N + 1):
        (here / f"lo-{k}.svg").write_text(board(neighbors(k), None))
    (here / "lo-press-1.svg").write_text(board(set(), 1))
    # Example puzzle in the text, solved by selecting 2, 3, 6.
    puzzle = neighbors(2) ^ neighbors(3) ^ neighbors(6)
    (here / "lo-puzzle.svg").write_text(board(puzzle, None))
    (here / "lo-puzzle-m2.svg").write_text(board(puzzle ^ neighbors(2), None))
    state = puzzle
    for i, k in enumerate((2, 3, 6), start=1):
        (here / f"lo-sol-{i}.svg").write_text(board(state, k))
        state ^= neighbors(k)
    assert not state
    (here / "lo-sol-4.svg").write_text(board(state, None))
    (here / "lo-arrow.svg").write_text(arrow())
    # Print the move vectors, handy for checking the table in the text.
    for k in range(1, N * N + 1):
        v = [1 if i in neighbors(k) else 0 for i in range(1, N * N + 1)]
        print(f"m_{k} = <{','.join(map(str, v))}>")


if __name__ == "__main__":
    main()
