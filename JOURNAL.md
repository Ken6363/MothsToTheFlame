# Moths To The Flame

## Dec 14: Start of the game
Started the project, intialized some stuff, brainstormed for a bit
Sketched a flame asset for the player

**Time taken: 5 mins**

***Art time: 5 mins***

## Dec 15: Added player, map, basic things
Made the flame using particles instead. With help from Le Lu's tutorial -> https://www.youtube.com/watch?v=mX4VP1S6ZEM

Added a dark map based on iaknihs's tutorial -> https://www.youtube.com/watch?v=PpMqg-GMInU

Made a basic prototype of a grass generation system.
Uses a tilemaplayer with a multimeshinstance2d,
Tilemaplayer is ground/terrain,
With noise generators to determine the grass generation.

<img src="MdPictures/Dec15/flame.png" alt="Picture of the flame sprite">
<img src="MdPictures/Dec15/gamedec15.png" alt="Picture of the game at the current stage" width="800px">

**Time taken: 2 hours 35 mins**

*Total time from the start: 2 hours 40 mins + 5 mins = 2 hours 45 mins*

## Dec 16: Grass generation changes

Added textures to the grass. Still have bugs.

The grass is displaying the whole sheet instead of just the part.

I'll figure it out tomorrow, and do everything tomorrow, I guess.

<img src="MdPictures/Dec16/grassglitch.png" alt="Picture of the grass glitching" width="800px">

**Time taken: 1 hour**

*Total time from the start: 3 hours 40 mins + 5 mins = 3 hours 45 mins*

## Dec 17: Speed running

Submission is due tomorrow.

I finally figured out the grass render issue.

Well, not really, I configured a lot of variables,
and I don't know which one made it work,
but it works now.

BUT The grass generation is really slow, and the grass isn't dense enough.
I don't know why it looks like that, but it's fine for now.

<img src="MdPictures/Dec17/grassnotdense.png" alt="Grass but not dense" width="800px">

Ok nvm, fixed the issue

<img src="MdPictures/Dec17/grassfix.png" width="300px">
<img src="MdPictures/Dec17/grassfixed.png" width="500px">

also added smooooth~ player movement

<img src="MdPictures/Dec17/playermovement.png" width="500px">

Added the actual moths, with movements attracting to the player

Added a basic start menu and a timer, added more moths

<img src="MdPictures/Dec17/basicmenu.png" width="500px" alt="The menu">
<img src="MdPictures/Dec17/mothsexample.jpg" width="400px" alt="Example of The Moth">

**Time taken: 3 hours 10 mins**

***Art time: 20 mins***

*Total time from the start: 6 hours 50 mins + 25 mins = 7 hours 15 mins*

## Dec 18: Morning
Uploaded to itch.io,
Updated the README and JOURNAL.

*This was supposed to be the deadline*

*Total time from the start: 6 hours 50 mins + 25 mins = 7 hours 15 mins*

## Dec 18: Afternoon
YES! Taiyaki's game jam is extended till sunday.

Worked on the grass generation system a LOT
Changed the system for diffrent types of grass from plain rng generation to terrain based.
Used Resources with a clear environment structure.
This is so that I can reuse this system easily for other generated things later.

- Categories of generated things (Grass, and later: trees, rocks, etc) ->
- Types of the same things(light grass, medium grass, dark grass, etc) ->
- Array of weights for each type on a certain terrain

I also revised the terrain based on this system.

<img src="MdPictures/Dec18/ExampleType.png" width="150px" alt="Example of a type">
<img src="MdPictures/Dec18/RevisedMap.png" width="300px" alt="The Revised Map">
<img src="MdPictures/Dec18/MapGenExample.png" width="500px" alt="Example of the new terrain map generation">

The last image shows the top half being a different biome from the bottom

**Time taken: 3 hours 20 mins**

*Total time from start: 10 hours 10 mins + 25 mins = 10 hours 35 mins*

## Dec 19: On a road trip

Currently on a road trip to calgary

Added wavy grass. Spent time tinkering with the settings
The effect is kind of subtle right now because there only grass.
Not really a big visual change.

Completely flipped the organization structure of the game upside down.
Well, more like right side up,
because it is now much more organized and usable.

Main Changes:
- Main Scene switching -> One Main Scene Manager
- [Main -> (Player, Moths, UI, Environment, etc), (Main Menu)]
-> [Main -> ((World(Player, Environment, Moths, ), Main Menu, Loading Screen))]
- Also added a Loading screen(Was not working)

During this Overhaul, I kept on running into problems but its fine now.

I also changed the graphics a bit,
because there was a bug where the darkness disapeered and stopped looking dark.

<img src="MdPictures/Dec19/ChangedGraphics.png" Width="800px">

Made a beautiful flame animation for the loading screen.
Fixed the issue of the loading screen not working.

<img src="MdPictures/Dec19/LoadingScreen.png" Width="800px">

There is an issue of the moths and the timer already loaded before the grass loading is done.
This means that time and stuff is shaved away from the start of the world.
I have fixed the Moths loading using the VisibleOnScreenTimer,
but havent fixed the timers yet.
I changed the two time scripts and combined them in the control node.

I'm implementing the stats screen.
The time ui stuffs are fixed.

**Time taken: 5 hours 20 mins**

***Art time: 35 mins***

*Total time from start: 15 hours 30 mins + 1 hour = 16 hours 30 mins* 

## Dec 20: Overnight

Currently 12am, still working.

Basically finished the scripts for the stats to be tracked.

Finished all of the scripts and the stat screen.

<img src="MdPictures/Dec19/StatsScreen.png" Width="800px">

And of course, I fell asleep, and was late to submit by 30 mins.

**Time taken: 1 hour 40 mins**

*Total time from start: 17 hours 10 mins + 1 hour = 18 hours 10 mins*

## Dec 21: Organizing the README and 

To be honest, I don't want to work on this right now.

Why? Probably because I didn't submit to the Jam on time.

So I organized the README and JOURNAL

**Time taken: 45 mins**

*Total time from start: 17 hours 55 mins + 1 hour = 18 hours 55 mins*

