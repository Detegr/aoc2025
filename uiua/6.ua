$ 123 328  51 64
$  45 64  387 23
$   6 98  215 314
$ *   +   *   +

# &fras"../inputs/6"
⊸≠@\n # Prepare a mask for splitting from a newline

FIdx ← ⨂"+*"/◇⊂♭ # Turn + and * to 0 and 1 for use with switch ⨬
Star₁ ← (
  ⊜(⊜□⊸≠@ )      # Partition matrix
  ⊃(FIdx↙|⍉⋕↘)¯1 # Function indices and values
  /+⨬(/+|/×)     # Use the function index table to perform the correct operations, sum the result
)

Nums ← ≡(⍣⋕0▽⊸≠@ ↘¯1)
Star₂ ← (
  ⍉⬚@ ⊜∘              # Partition each row and transpose the matrix
  ⊜□⊸≡(¬/↧=@ )        # Split from empty rows. Box the results as there are different amount of numbers for each problem
  ⊃(≡◇(/↧FIdx)|⍚Nums) # Collect numbers and function indices
  /+⨬(◇/+|◇/×)        # Use the function index table to perform the correct operations, sum the result
)

⊃Star₁ Star₂
