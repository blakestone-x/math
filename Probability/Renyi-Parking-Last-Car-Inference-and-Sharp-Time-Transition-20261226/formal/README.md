# Lean checks for lattice parking

Run `sh check.sh` with Lean 4.19.0 on the path. Both modules use only
`Std` and compile independently. The script builds in a fresh temporary
directory with warnings treated as errors, imports both modules, prints
proof dependencies via `#print axioms`, then removes the temporary build.
The only axioms reported on replay were subsets of `propext`,
`Classical.choice`, and `Quot.sound`.

All positions are integers in units of the mesh. A car starting at $x$
occupies $[x,x+k)$ with $k>0$. Layouts are predicates on integers. The
proofs quantify over arbitrary street and car lengths subject to the
stated hypotheses. These are deterministic results. No stochastic limit,
continuous model, density, or conditioning argument is formalized here.

## Parking.lean

The initial and later layouts both include virtual wall starts. The
extension hypothesis requires preservation, boundedness, separation,
and distance strictly below $3k$ between consecutive initial starts.
The nearest-neighbor searches use decidable membership in the initial
layout.

* `starts_correct`, `starts_nodup` and `starts_length` verify the full
  enumeration of available starts between consecutive starts $a,b$.
* `at_most_one`, `insertion` and `new_iff` show that a new car has two
  old neighbors, is the unique interior occupant of that gap, and
  determines the initial number of choices as one plus the two final
  free spacings. Conversely, a car whose two final neighbors were
  consecutive initially must be new. Under final jamming, `filled_iff`
  equates an initially active gap with exactly one interior occupant.
* `two_gaps`, `chains_length` and `pairs_length` give candidate lists
  for two distinct initial gaps with one to $m$ choices and left
  endpoints at most $w$ sites apart. Given the leftmost anchor, a
  shared endpoint uses a list of length $m^2$ and four distinct
  endpoints use a list of length $w m^2$. The latter overcounts.
  `two_insertions` transfers this bound to two new cars separated
  by at most $w$ sites, with anchor range $w+m-1$.

## Ownership.lean

Here $S$ contains real starts only, legal attempts are $0$ through
$N-k$, and `Framed` adds $-k,N$ when locating neighbors.
`Jammed` requires legal, separated cars and a conflict for each
legal attempt.

* `partition`, `private_unique` and `shared_unique` verify that
  every legal attempt conflicts with one car or two consecutive
  cars, with unique identification in either case.
* `predecessor` and `successor` furnish both framed neighbors $p,n$
  of any real car $x$. The proof uses the attempts $x-k$ and $x+k$
  when legal. The duplicate-free list in `private_list` consists of
  exactly the private attempts $[p+k,n-k]$, including $x$ itself,
  and has length $n-p-2k+1$.
* `shared_list` gives the exact duplicate-free list
  $[y-k+1,x+k-1]$ for consecutive real cars $x<y$. The count
  $2k-1-(y-x)$ can vanish.
* `greedy_unique` and `greedy_iff` deal with first-attempt ranks
  $T$ in the natural numbers. The greedy acceptance rule has at most
  one outcome on legal sites. For a prescribed jammed layout, the
  rule holds exactly when every private attempt $z\ne x$ comes after
  $x$ and every shared attempt $z$ comes after the earlier of its two
  cars. The rule models ordinary sequential adsorption for distinct
  ranks. The proof uses strict precedence and makes no tie-breaking
  convention.
