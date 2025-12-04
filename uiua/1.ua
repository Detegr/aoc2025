$ L68
$ L30
$ R48
$ L5
$ R60
$ L55
$ L1
$ L99
$ R14
$ L82

# &fras"../inputs/1"
⊜(⊓(°¤⊚="LR"|⋕)°⊂)⊸≠@\n # Process input
⨬¯∘                     # Negate left rotates

R ← +⊃(↧|⇡+1⌵-⊃↧↥)⟜+ # Inclusive range from A to B

Star₁ ← (
  ⊂50      # Initial value
  \(◿100+) # Process rotates
  ⧻⊚=0     # Find zero points
)

Star₂ ← (
  50 # Initial value
  /+˜∧(
    ⊃+˜R       # Range and accumulator
    ⟜(▽⊸≠      # Remove current accumulator from the range
      ⧻⊚=0◿100 # Find zeroes
    )
  )
)

⊃($Star₁ Star₁|$Star₂ Star₂)
