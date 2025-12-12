$ 3-5
$ 10-14
$ 16-20
$ 12-18
$ 
$ 1
$ 5
$ 8
$ 11
$ 17
$ 32

# &fras "../inputs/5"
⊜□¬⊸⦷"\n\n"                # Split from the empty line
∩°□°⊟                      # From array to stack
⊓(⊜(⊜⋕⊸≠@-)⊸≠@\n|¤⊜⋕⊸≠@\n) # Parse both

Step ← (
  ⊏⍏⊸≡↘1           # Sort by end index
  ⟜(-1⟜(+1-)°⊟⊡¯1) # Push begin-1 and size of last range
  ⍜(≡↘₁)≡↧         # Remove overlaps by truncating rest of the ranges
  ▽⊸≡(≥0-°⊟)       # Remove invalid ranges
)

Star₁ ← $Star₁ /+/↥≡(↧⊓⌟≥≤°⊟) # Sum of IDs that fall in range
Star₂ ← $Star₂ /+⍢(Step|>0⧻)  # Call step as long as there are valid ranges and sum the result

⊃Star₁ Star₂
