$ 11-22,95-115,998-1012,1188511880-1188511890,222220-222224,1698522-1698528,446443-446449,38593856-38593862,565653-565659,824824821-824824827,2121212118-2121212124

# &fras"../inputs/2"

R ← +⊃(↧|⇡+1⌵-⊃↧↥) # Inclusive range from A to B
C ← =0/+=0⦷        # Does the second argument consist of repeating first argument

I₁ ← ⍣(≍⊃↙↘)0 ÷2⊸⧻°⋕ # Is invalid ID (part 1)
I₂ ← (
  # Is invalid ID (part 2)
  ¤°⋕                  # Convert to string
  ⬚0/↥≡◇C⊸(↙⌊÷2⧻⟜⧅□°¤) # Check if the string consists of only some prefix
)

⍚(R°⊟⊜⋕⊸≠@-)°¤°csv # Generate ranges
/◇⊂                # Flatten nested array
⊸≡⊃(I₁|I₂)         # Generate masks for both types of invalid IDs
⍜⊟≡₁(/+▽)          # Filter and sum the correct indices
⊃($Star₁|$Star₂⋅)  # Print both results
