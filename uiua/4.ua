$ ..@@.@@@@.
$ @@@.@.@.@@
$ @@@@@.@.@@
$ @.@@@@..@.
$ @@.@@@@.@@
$ .@@@@@@@.@
$ .@.@.@.@@@
$ @.@@@.@@@@
$ .@@@@@@@@.
$ @.@.@@@.@.

# &fras"../inputs/4"
=@@⊜∘⊸≠@\n

Pad ← ⌝↘¯⟜⌝↘1_1
Pad # Pad the input array

Papers ← (
  ⧈(/+♭ ⍜(⊡1_1)0) 3_3 # Take 3x3 subarrays, zero out the center
  ×<4                 # Take only the ones that have less than four neighbors
  Pad                 # Pad the result array
)

Star₁ ← $Star₁ /+♭ Papers              # Count the papers
Star₂ ← $Star₂ /+♭×⊸(¬⍥(×⟜(¬Papers))∞) # Remove papers, run until fixed point

⊃Star₁ Star₂
