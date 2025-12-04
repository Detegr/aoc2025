$ 987654321111111
$ 811111111111119
$ 234234234234278
$ 818181911112111

# &fras "../inputs/3"

# joltsize iter output ? joltsize iter
J ← (
  -1                      # joltsize -= 1
  ⊃(∘|⊸↘¯)                # drop joltsize-1 from the end of the array
  ⊃(∘|↘+1/↧⊚⌕⊸/↥⋅⊙∘|/↥⋅∘) # drop max index+1 from iter, push max value to stack for output
)

Jolts ← ≡(⋕⍥J⊸∘) # Get all joltages using the first argument as the size

⊜∘⊸≠@\n                # Parse input
∩/+⊃(Jolts 2|Jolts 12) # Get jolts of the two sizes and sum
⊃($Star₁|$Star₂⋅)      # Print both results
