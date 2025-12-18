$ 7,1
$ 11,1
$ 11,7
$ 9,7
$ 9,5
$ 2,5
$ 2,3
$ 7,3
FloodPoint ← [1 2]

# &fras"../inputs/9" ◌
# FloodPoint ← [100 100]

⋕°csv

Compress ← ≡⊟⊃(⍜⍆⊛≡↙₁|⍜⍆⊛≡↘₁) # Compress coordinate space

A ← /×+1⌵- # Calculate an area from two coordinate pairs
# Generate missing points between two points
R ← (
  /-    # Size of range to generate
  +¬⊸≠0 # Make 2D-ranges have 1 for the second dimension
  ≡₁⇡   # Generate ranges
  ⊂0_0  # Add [0 0] point because negative ranges don't include it
)

Perimeter ← (
  ⊸↯⊸(+1_0△)       # Duplicate the first element as the last to make ⧈2 include the last range as well
  ⧈(□R)2           # Generate missing points for each pair of points
  ◴ /◇⊂ ⍚(/◇⊂ ≡₁+) # Dig rank-1 arrays of points out of nested boxed arrays, deduplicate
)

C ← /⊂≡⊟⊸(⍜⊢⇌⍉⍜⊢⇌) # corner-points-of-rectangle ? all-four-points-of-rectangle

FloodFill ← (
  Step ← ↥⟜(↥↥↥↥⊃(∘|↻₁|↻₋₁|≡↻₁|≡↻₋₁))⊸(×⊙¬)
  FirstPoint ← ⊙◌ ⍜⊡1 ⊙(×0) ⇌
  ↥⍥Step∞ ⊸FirstPoint
)

Fence ← (
  # Build a "fence" outside the perimeter shape
  # Used to determine that the rectangle is valid
  # No points of the fence must be present in a valid rectangle
  ⍜°⊚(
    FloodFill FloodPoint                 # Flood fill the shape
    ⌝↘¯⟜⌝↘1_1                            # Pad the array
    ⟜(↥↥↥⊃(≡↻1↻¯1|≡↻1↻1|≡↻¯1↻1|≡↻¯1↻¯1)) # Shift to all 4 directions
    ×¬                                   # Filter out points that fall in the shape
  ) Perimeter
)

Star₁ ← $Star₁ /↥/↥˙⊞A

# This is slooooow again (around 9 minutes on my laptop)
# as it calculates all rectangles instead of stopping at the largest one.
# However, doing a loopy algorithm in Uiua in a way that would somehow memoize
# the coordinates that were already checked was too hard for me...
Star₂ ← (
  ⊃(˙⊞A                          # Areas of all pairs
  | Compress                     # Compressed coordinates
    ⊃(˙⊞(□Perimeter C⊟) ≡⌞+[1 1] # Generate points of potential rectangles adding 1,1 to every coordinate to take the padding into account
    | Fence)
    ⟜(         # Array of 1/0 indicating if a point is included in the fence
      ◴/◇⊂/⊂   # Deduplicated points of sides of potential rectangles
      ⟜≡₁⌟(˜∊) # Is this point included in the fence
    )
    ⍜(/⊂)⍚₁⌟˜⨂    # Map deduplicated coordinates to the validity list
    ≡₋₂⌟(=0/+⊏°□) # For original coordinates, pick a value from the validity list, check that no points are in the fence area
  )
  ×           # Filter out areas that are not valid
  $Star₂ /↥/↥ # Get the largest rectangle
)

⊃Star₁ Star₂
