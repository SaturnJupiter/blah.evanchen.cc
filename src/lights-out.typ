#import "@local/evan:1.0.0":*

= Bonus Chapter: Lights Out <ch-lights-out>

_This chapter is an aside and can be safely skipped._

Here's Wikipedia's description, except I replaced $5$ with $n$:

#quote[
  Lights Out is an electronic game released by Tiger Electronics in 1995.
  The game consists of an $n times n$ grid of lights.
  When the game starts, a random number or a stored pattern of these lights is switched on.
  Pressing any of the lights will toggle it and the adjacent lights.
  The goal of the puzzle is to switch all the lights off.
]

Here's a picture of someone trying to play for $n=5$:

#figure(
  image("/media/lightsout.svg", width: auto),
  caption: [Illustration of the Lights Out game.
  (Figure in #link("https://commons.wikimedia.org/wiki/File:LightsOutIllustration.svg")[public domain].)],
) <fig-lightsout>
