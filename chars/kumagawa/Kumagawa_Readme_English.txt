Thank you for downloading Misogi Kumagawa.

There are probably various shortcomings, but I hope you enjoy him.
I am not very familiar with fighting games, so please contact me with requests regarding balance or similar matters.
I referred to various characters while making Misogi Kumagawa. My sincere thanks to their creators.

For M.U.G.E.N version 2002.04.14.
Noncommercial modifications are freely permitted. (I might incorporate your changes back into my version...)
Reuse of images in the SFF 7001 series is prohibited because they are materials from Nico Nico Commons.
Use images and audio at your own risk.

INITIAL SETTINGS
----------------
Open the included kumagawa_-2.cns to change the following settings:
AI settings
Automatic power meter gain settings
Starting power meter settings
Special gauge position
Performance settings, including Resurrection limits
AT Field durability and related settings
+ and - screw activation switches (unlock certain moves from the start)
Negative Perfection switch (cannot be defeated except by meter-consuming moves)
Final Boss switch (certain moves no longer fail)
Naked Apron instant-kill switch (makes the Naked Apron super an instant-kill move)

BASIC ACTIONS
-------------
Light attack: a
Medium attack: b
Heavy attack: c
Taunt: x
Dash: 66
Backstep: 44
Air dash: airborne 6+y
Air jump: airborne 8+y
Fast fall: airborne 2+y

SPECIAL ACTIONS
---------------
AT Field: y (also usable while guarding)
Deploys a barrier that follows you for a limited time. You are invincible while it is active; attacking removes it.
When struck, it emits a pushback hitbox and automatically extends its duration.
Taking physical strikes reduces the special gauge. At zero, you become unable to act for a while and your power meter drops to zero.
In kumagawa_-2.cns, you can adjust AT Field durability or make it unbreakable.

Resurrection: activates automatically when health reaches zero if conditions are met.
Requires the + screw on the special gauge to be lit and at least one bar of power.
The number of uses and amount of health restored can be configured in kumagawa_-2.cns.

SPECIAL MOVES
-------------
Screw In: 236+a or b
Screw In (air): airborne 236+a or b
Screw Uppercut: 623+a or b
Screw Down: 214+a or b
Screw Kick: 421+a or b
Supercooling: 22+a or b

SUPER MOVES (1 BAR)
-------------------
Gate of Nejiron: 236+c (also airborne)
Gungnir's Screw: 623+c
Strike the Weak Point: 214+c
Naked Apron: 421+c
  Once per match in single battles; once per round in other modes.
  Naked Apron hit reaction animation: 88260
  Naked Apron enraged hit reaction animation: 88261
Punishment: 41236+x while the + screw is lit.

SUPER MOVES (2 BARS)
--------------------
It's All Fiction!!: 41236+a
Blade That Slays Even Magical Beasts: 41236+b
Hero's Sword (Minus version): 41236+c
Blade of Reckless Courage: press c during Hero's Sword (Minus version) while the + screw is lit.
Wedge: 41236+y (also airborne) while the - screw is lit.

SUPER MOVES (3 BARS)
--------------------
Book Maker: 632146+a while the - screw is lit. Once per round.
Without Showing Off: 632146+b while both + and - screws are lit.
  Additional attack: x+y when health is below 30% and at least two bars remain.

SUPER MOVES (6 BARS)
--------------------
Book Maker + All Fiction: 632146+c while both screws are lit, no Resurrection uses remain, and health is below 30%.
  In Final Boss mode, the remaining Resurrection uses condition is removed.
  In single and tag battles, becomes available after winning one round (configurable).

CANCEL ROUTES
-------------
Dash > 5a
Dash > 5c
Dash > Jump

Jump > Landing > Jump
Jump > Landing > Dash
Jump > Landing > Backstep
Jump > Landing > AT Field
Jump > Landing > Naked Apron

Backstep > Dash

Guard > AT Field
Guard > Gungnir’s Screw

Taunt > Backstep
Taunt > AT Field



Standing attack > Screw InA,B

Crouching attack > Screw UppercutA
Crouching attack > Screw UppercutB (on block)
Crouching attack > Jump

Air attack > Air jump
Air attack > Air dash
Air attack > Fast fall
Air attack > Screw In(Air )A,B
Air attack > Air Gate of Nejiron
Air attack >  > Air Wedge

Air attack > Landing > Dash
Air attack > Landing > 5a
Air attack > Landing > 2a
Air attack > Landing > 2b
Air attack > Landing > Taunt
Air attack > Landing > Screw DownA,B
Air attack > Landing > Screw KickB — requires a certain combo count
Air attack > Landing > Gate of Nejiron
Air attack > Landing > Strike the Weak Point
Air attack > Landing > Blade That Slays Even Magical Beasts
Air attack > Landing > Hero’s Sword (Minus version)
Air attack > Landing > Without Showing Off

Ground attack > Backstep
Ground attack > Taunt
Ground attack > SupercoolingA,B
Ground attack > Screw KickA,B — requires a certain combo count
Ground attack > Gate of Nejiron
Ground attack > It’s All Fiction!!
Ground attack > Blade That Slays Even Magical Beasts
Ground attack > Without Showing Off

Screw InA,B > Taunt
Screw InA,B > Backstep
Screw InA,B > Screw DownA,B
Screw InA,B > Screw KickA,B — requires a certain combo count
Screw InA,B > Gate of Nejiron
Screw InA,B > Strike the Weak Point
Screw InA,B > Blade That Slays Even Magical Beasts
Screw InA,B > Book Maker — when Final Boss switch is on
Screw InA,B > Without Showing Off

Screw InA > Hero’s Sword (Minus version)

Screw In(Air )A,B > Air jump
Screw In(Air )A,B > Air dash
Screw In(Air )A,B > Fast fall
Screw In(Air )A,B > Air Gate of Nejiron
Screw In(Air )A,B > Air Wedge

Screw In(Air )A,B > Landing > Dash
Screw In(Air )A,B > Landing > 5a
Screw In(Air )A,B > Landing > 2a
Screw In(Air )A,B > Landing > 2b
Screw In(Air )A,B > Landing > Taunt
Screw In(Air )A,B > Landing > Screw DownA,B
Screw In(Air )A,B > Landing > Screw KickA,B — requires a certain combo count
Screw In(Air )A,B > Landing > Gate of Nejiron
Screw In(Air )A,B > Landing > Strike the Weak Point
Screw In(Air )A,B > Landing > Blade That Slays Even Magical Beasts
Screw In(Air )A,B > Landing > Hero’s Sword (Minus version)
Screw In(Air )A,B > Landing > Without Showing Off

Screw UppercutA,B > ja
Screw UppercutA,B > jc
Screw Uppercut(Air )A,B > Air jump
Screw Uppercut(Air )A,B > Air dash
Screw Uppercut(Air )A,B > Fast fall
Screw Uppercut(Air )A,B > Air Gate of Nejiron
Screw Uppercut(Air )A,B > Air Wedge

Screw UppercutA,B > Landing > Taunt
Screw UppercutA,B > Landing > Screw DownA,B
Screw UppercutA,B > Landing > Screw KickA,B — requires a certain combo count
Screw UppercutA,B > Landing > Gate of Nejiron
Screw UppercutA,B > Landing > Strike the Weak Point
Screw UppercutA,B > Landing > Blade That Slays Even Magical Beasts
Screw UppercutA,B > Landing > Hero’s Sword (Minus version)
Screw UppercutA,B > Landing > Without Showing Off

Screw KickA > Taunt
Screw KickA > Jump
Screw KickA > Screw InA
Screw KickA > Gate of Nejiron
Screw KickA > Blade That Slays Even Magical Beasts
Screw KickA > Without Showing Off

SupercoolingA,B > Jump

Gate of Nejiron > Dash
Gate of Nejiron > Blade That Slays Even Magical Beasts
Gate of Nejiron > Hero’s Sword (Minus version)
Gate of Nejiron > Book Maker
Gate of Nejiron > Without Showing Off

Air Gate of Nejiron > Air jump
Air Gate of Nejiron > Air dash
Air Gate of Nejiron > Fast fall
Air Gate of Nejiron > Air Wedge

Gungnir’s Screw > Jump
Gungnir’s Screw > Gate of Nejiron
Gungnir’s Screw > Blade That Slays Even Magical Beasts
Gungnir’s Screw > Without Showing Off

It’s All Fiction!! > Dash
It’s All Fiction!! > Screw UppercutB
It’s All Fiction!! > Gate of Nejiron
It’s All Fiction!! > Blade That Slays Even Magical Beasts
It’s All Fiction!! > Without Showing Off

Blade That Slays Even Magical Beasts > Gate of Nejiron
Blade That Slays Even Magical Beasts > Hero’s Sword (Minus version)
Blade That Slays Even Magical Beasts > Without Showing Off
Blade That Slays Even Magical Beasts > Book Maker + All Fiction

Wedge > Naked Apron
Wedge > Strike the Weak Point
Wedge > Hero’s Sword (Minus version)
Wedge > Without Showing Off



SPECIAL SYSTEMS
---------------
Counterattack: hitting an opponent during their attack increases damage.

Misogi System
A special gauge that rises or falls depending on corresponding actions. It has two types: Abnormality and Minus.

Abnormality points accumulate through aggressive actions. Once enough points accumulate, the + screw lights up and unlocks moves such as Resurrection.
Points are gained by:
- Approaching the opponent
- Attacking
- Performing combos
- The opponent reacting appropriately to the Naked Apron super

Minus points accumulate through passive actions. Once enough points accumulate, the - screw lights up and unlocks moves such as Book Maker.
Points are gained by:
- Moving away from the opponent
- Guarding
- Being hit by combos
- Taunting
- Having the AT Field struck
- Failing certain moves

Both screws can be set to start lit in kumagawa_-2.cns.

SPECIAL PALETTES
----------------
7P and above: reduced combo damage scaling.
8P and above: reduced knockback scaling.
9P and above: health restrictions on moves are removed. The additional attack for Without Showing Off and Book Maker + All Fiction can be used even at 30% health or higher if other conditions are met.
10P and above: constantly replenishing/full power meter (Gejimayu).

UPDATE HISTORY
--------------
2015/06/30
- Initial release.
2015/07/02
- Fixed an infinite combo with Screw Kick B, an effect bug with Screw Down B, and a bug allowing unlimited Book Maker uses per round.
- Landing recovery can now be jump-canceled; crouching attacks can no longer be jump-canceled on block; reduced recovery when Blade That Slays Even Magical Beasts fails.
2015/07/04
- Fixed resolution of some cut-in images.
- Changed some cancel routes for Screw Kick A and Blade That Slays Even Magical Beasts, adjusted knockback, and changed the latter's counter-hit behavior.
2015/07/08
- Added the follow-up attack for Without Showing Off; adjusted Resurrection.
2015/07/28
- Adjusted Resurrection and normal attack hit pushback.
2015/09/02
- Nerfed Gungnir's Screw.
- Adjusted Book Maker + All Fiction requirements.
- Adjusted some cancel routes and combo scaling.
- Adjusted Taunt, Screw Kick B, and Blade That Slays Even Magical Beasts.
- Guarding is no longer possible while AT Field is deployed.
- Guts (60% damage reduction at 30% health or below) now functions when the - screw is lit.
- Added and rearranged special palettes.
- Added air dash, air jump, and fast fall.
- Added aerial Gate of Nejiron super.
- Added Blade of Reckless Courage super and Supercooling restraint move.
- Added a setting for the health restored by Resurrection.
- Added Negative Perfection switch (cannot be defeated except by meter-consuming moves).
- Added Final Boss switch (Hero's Sword and similar moves no longer fail).
2015/09/15
- Fixed aerial combo bugs.
- Adjusted startup, hitboxes, presentation, and cancel routes of some moves.
- Adjusted behavior when AT Field breaks.
- Added cut-in images.
- Added basic AI.
- Added AI level and always-on AI switches.
- Added automatic power meter gain switch.
2015/09/23
- Minor basic AI adjustments.
- Minor performance adjustments to Supercooling and aerial Gate of Nejiron.
- Fixed combo scaling issues in tag battles.
- Fixed MUGEN freezing when Book Maker and Without Showing Off hit simultaneously in tag battles.
- Added cut-ins.
2015/09/27
- Adjusted basic AI.
- Fixed Screw Kick B issues in tag battles.
- Adjusted Screw Kick B performance.
- Added a Guts setting.
- Added the requirement to win one round before Book Maker + All Fiction can be used in single/tag battles (configurable).
- With Final Boss mode enabled, Book Maker + All Fiction can be used even if Resurrection uses remain.
2015/10/12
- Fixed a bug where Ajimu-san did not appear in the intro.
- Adjusted basic AI, made minor performance changes, and fixed bugs.
- An aura now appears when both screws are lit and health is 30% or below.
- Added cut-ins.
2018/06/19
- Added Naked Apron instant-kill switch.
- Added Punishment and Wedge.
- Changed the previous Naked Apron hit reaction to the enraged Naked Apron hit reaction.
- Added a new Naked Apron hit reaction.
- Adjusted Gate of Nejiron and Strike the Weak Point.
2020/01/12
- Fixed a freeze when the opponent branches into a Naked Apron hit reaction that has not been implemented.

SPECIAL THANKS
--------------
ASCII Media Works
J.C.STAFF
Nitroplus
Type-Moon
French-Bread
Ecole
SNK
wolf, しゅみみ (Shumimi)
Gorori, nk104, livertad
kn
kdng
みｒ, リアス式海岸, 島村鰐, えぬえ, Jinny, マスク, rioriot
Everyone at Nico Nico Douga and the pixel art board.

BUG REPORTS AND REQUESTS
------------------------
otika1089@gmail.com

Translator's note: English move names are descriptive translations, except established names such as Book Maker and All Fiction. Original creator handles are retained where romanization is uncertain. Inputs use fighting-game numpad notation, assuming the character faces right.
