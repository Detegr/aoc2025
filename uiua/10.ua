$ [.##.] (3) (1,3) (2) (2,3) (0,2) (0,1) {3,5,4,7}
$ [...#.] (0,2,3,4) (2,3) (0,4) (0,1,2) (1,2,3,4) {7,5,12,7,2}
$ [.###.#] (0,1,2,3,4) (0,3,4) (0,1,2,4,5) (1,2) {10,11,11,5,10,5}

# &fras "../inputs/10" ◌

Push ← memo(⌵+¯⬚0˜↙⊸⊙⧻°⊚)
⊜(□₃⊓(=@#|⊜(□/⊂⋕°csv°$"(_)")⊸≠@ |/⊂⋕°csv)°$"[_] _ {_}")⊸≠@\n # Parse input

# Star₁SlowerbutSimpler ← $Star₁ /+ ≡(
#   ⊃⊙⊙◌(×0)°□₃             # StartState Buttons EndState ? Machine
#   -1⧻⊢path(≡⌞◇˜Push|≍⊙⋅∘) # Find the shortest path to end state
# )

M  ← ≡□₂ ⬚0⤸0_0˜▽1⊸⧻                     # Associate unique bitmask to each row
B  ← ⍜¤(˜∧(¤ ⨬(⋅∘|⍚≠)≤◡∩((˜◇⨂1) ⊣) ⊙°¤)) # XOR the button value and mask with the first MSB conflict, if any
F₂ ← ↯[∞ ⊣△]⊸∘                           # Fix the array dimensions to 2

# WorkingSet NullSet ? Button WorkingSet NullSet
FE ← (
  ⊃(⊙⊙⋅◌ (>0/+ ◌°□₂)⊸∘ ⊃B⋅⊙∘|⋅⊙∘) # Forward elimination for a button
  ⨬(⊃(⋅⊙◌|F₂◇⊂⊢⊙⋅∘)               # Put the result in null set if it was zero
  | (⊏⍖≡◇⊣)⊸∘ F₂⊂                 # Put the result in working set and sort it by MSB bit of the value
  )                               # For the first value we need to fix the shape, otherwise sort the array
)

# PrimaryPath ? Target WorkingSet
P ← ˜∧(
  ⊃(≤∩(˜⨂1)∩(°□⊣)|⊙∘) # Find if the MSB matches
  ⨬(⋅∘|⍚≠)            # XOR if it does
)

GE ← ∧FE ⊙([] []) # Gaussian elimination

# Paths ? Machine
PS ← (
  ⟜(∩(°□⧻°□)°□₂↙₂)            # Get the number of lights and buttons
  ⊃(⍜(°□⊢)(˜□₂⊙(˜▽0)⊙⋅∘)|⋅⊙◌) # Combine zero button mask with the target
  ⍜(°□⊡₁) ⍚(⬚0˜↙°⊚)           # Expand button list to bit patterns
  °□₂↙₂                       # Target and buttons, drop out joltages
  P ⊙(GE M≡°□)                # Run gaussian elimination for (index,button) tuples
  ≠0⊃(⋅⧻|⊙∘)                  # Check if the null set is empty
  ⨬(/+°□⊢                     # If it is, return the length of primary path as it is the only one
  | ⊙(⊂⟜(◴/⊂˙⊞≠))             # Otherwise, XOR with every combination in the null set
    ≡(/+≠) ¤°□⊢               # XOR with the primary path, get lengths of paths
  )
)

Star₁ ← $Star₁ /+≡(/↧PS)
Star₂ ← ∘

⊃Star₁ Star₂
