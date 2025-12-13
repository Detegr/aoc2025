$ 162,817,812
$ 57,618,57
$ 906,360,560
$ 592,479,940
$ 352,342,300
$ 466,668,158
$ 542,29,236
$ 431,825,988
$ 739,650,466
$ 52,470,668
$ 216,146,977
$ 819,987,18
$ 117,168,530
$ 805,96,715
$ 346,949,466
$ 970,615,88
$ 941,993,340
$ 862,61,35
$ 984,92,344
$ 425,690,689

D ← √/+/(ⁿ₂-)          # euclidian distance
I ← /↥⊚/↥≡₁(≡◇(/↥♭⌕)¤) # index of pair in accumulator or ¯∞ if not found
C ← (
  # Collect junction boxes into circuits
  ◡I         # Check if the current pair exists in the accumulator
  ⊸≥0        # exists-in-accumulator;index-in-accumulator
  ⨬(◌        # Pop index
    ⊂□       # Create new array in the accumulator
  | ⊃⊙⋅∘⋅∘   # index;current array;accumulator
    ⍜⊡(⍜°□⊂) # Insert into correct position
  )
)
M₁ ← (
  # Merge circuits that have common entries
  (⊕(□/◇⊂)⊸(≡◇I⟜¤)) # Partition by indices
  ▽≡◇(±⧻)⊸∘         # Remove empty groups
)
M ← ⍥(⍚◴M₁)∞ # Merge until there's no more merges available

# &fras"../inputs/8"
⋕°csv    # Parse as CSV
⟜(/+±≡⧻) # Push length to stack for second star
⧅<2      # Generate permutations of pairs
⊏⍏⊸≡D    # Sort pairs by distance

Star₁ ← (
  # ↙1000         # Take 1000 pairs
  ↙10           # Take 10 pairs (for example input)
  M ˜∧C []      # Collect circuits and merge
  ≡◇⧻           # Lenghts of circuits
  $Star₁ /×↙¯3⍆ # Multiply the largest 3 circuits
)

# Run time of this is around 11 minutes on my laptop :D
# I guess the merging should be done only when it's necessary,
# as it seems to be the slowest part
Star₂ ← (
  ⤚(⟜[] # Push empty array for accumulating
    # Run the algorithm until the boxes are all in one circuit
    ⍢(⊃(↘₁|M C⊢)  # Merge and collect 1 element at a  time
    | ⋅⊙∘         # Accumulator and length calculated earlier
      ≠⊢△⍣(°□⊢)[] # Length of the first element in the accumulator
    )
    +1⧻ # Length of the remaining array + 1
    ⊙⋅◌ # Pop extra elements from the stack
  )
  ↙₁↙¯       # The last element that caused the boxes to all merge in a single circuit
  ≡₁↙₁       # X coordinates of the last element
  $Star₂ /×♭ # Multiply together
)

⊃Star₁ Star₂
