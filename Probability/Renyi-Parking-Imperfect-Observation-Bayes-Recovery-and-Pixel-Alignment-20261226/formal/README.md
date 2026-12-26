# Lean checks for rounded observations

Run `sh check.sh` with Lean 4.19.0 on the path. The six source modules
use only `Std`. The script compiles them in a temporary directory with
warnings treated as errors. It then runs `Check.lean`, which imports the
results and prints the axioms of 107 public theorems. The replay reported
only subsets of `propext`, `Classical.choice` and `Quot.sound`.

These proofs concern integer geometry and finite decision experiments.
They quantify over arbitrary grid resolutions. The finite geometry
applies to measurements of given coordinates and assumes no particular
arrival law. The continuous parking process, the limiting experiment,
stochastic convergence, numerical quadrature and any claim about
optimal asymptotic success remain outside this formalization.

## Quantization.lean

All distances are in a common fine unit. A car has length $k$, bins
have positive width $D$, and the report at $X$ is
$\beta(X)=\lfloor(X-s)/D\rfloor$ for an integer origin $s$. This convention
also handles negative coordinates. The residue is $u_X=(X-s)\bmod D$.
Write $k=qD+p$ with $0\le p<D$, so the dimensionless phase is $p/D$.

For starts $A,B,C$ let $x=B-A-k$, $y=C-B-k$, $w=x+y$ and
$i=\beta(B)-\beta(A)-q$, $j=\beta(C)-\beta(B)-q$, where $\beta(\cdot)$ denotes the bin
function. The statement `report_eq_code` uses the central residue
$r=u_B$ to give

$$
 (i,j)=\left(-\left\lfloor\frac{r-p-x}{D}\right\rfloor,
                \left\lfloor\frac{r+p+y}{D}\right\rfloor\right).
$$

* `residual_error`, `error_lt`, and `estimate_eq` prove that
  $D(i+j)-2p-w=u_A-u_C$. The absolute error is strictly below $D$.
  `reported_order` separates true slacks when the reported sums differ
  by at least two. `true_order` works in the other direction for a
  true slack margin of at least $2D$.
* For $a=p+x-Di$ and $b=Dj-p-y$, the exact compatible residues form the
  integer interval $[\max(0,a,b),D+\min(0,a,b))$.
  `compatible_iff`, `origins_nodup`, `mem_origins`, and `origins_length`
  give a duplicate-free enumeration of all origins in a period and
  their count $[D-\max(0,a,b)+\min(0,a,b)]_+$. The statements
  `feasible_iff` and `reflect_code` give the three simultaneous error
  tests and the symmetry under swapping the two sides.

## MinimumSpan.lean

Let $m=D-((2k)\bmod D)$. The minimum possible span is
$\lfloor 2k/D\rfloor$. The theorem `minimum_iff` characterizes this event
by $u_A+w<m$. For a given $w\ge0$ precisely $[m-w]_+$ of the $D$ origins
report this span. Counting each total slack once gives the triangular
sum $m(m+1)/2$ in `minimum_mass`. The extra $+1$ belongs to the integer
count.

For a second enumeration, `splitTotal` counts origins and the $w+1$
possible integer splits $x+y=w$ together. The theorem `split_symmetry`
shows invariance under exchanging the reported sides. At minimum span
the sole pair is $(0,0)$ if $2p<D$. If $2p\ge D$, the two reports
$(0,1)$ and $(1,0)$ each have count $(w+1)[m-w]_+/2$, by
`minimum_split` and `minimum_halves`.

The results `split_bound` and `interior_count` prove

$$
 \operatorname{splitTotal}(D,k,w,i,j)
 \le D[D-|D(i+j)-2p-w|]_+,
$$

with equality whenever both excesses are at least two. The proof sums
first over the central residue. For each fixed residue the allowed
splits form the intersection of two length-$D$ integer intervals,
clipped to $[0,w]$. The clipping has no effect in the equality regime.

The theorem `large_count_bound` shows that for fixed nonnegative gaps
$x,y$, at most $x+y$ of the $D$ possible central residues have some
excess at least two. The proof counts their complement in one interval
and accounts for the common origin.

## Bayes.lean and Observation.lean

A sample is a finite list of states with nonnegative integer masses and
labels. The total mass of correct classifications is maximized over
arbitrary deterministic decision functions. Dividing by positive total
mass gives the success probability, and rational masses can first be
scaled to integers. The formal scores are unnormalized.

* `Bayes.pullback`, `attainable` and `value_mono` prove that every rule
  after deterministic coarsening can be simulated before it, that a
  maximum exists, and that coarsening cannot improve the maximum.
  `no_loss_iff` and `strict_loss_iff` characterize equality and strict
  loss. Equality holds exactly when each set of merged observations
  has a common label of maximum mass, allowing ties.
* For full ordered photographs, `nested_photograph` groups $j$ successive
  fine bins by Euclidean division for every positive integer $j$.
  `Observation.nested_mono` and `nested_no_loss` apply the decision
  result directly to arbitrary histories mapped to lists of starts.
  `no_local_coarsener` shows why retaining only adjacent differences
  need not suffice to implement the grouping.
* `factor_iff` and `Observation.universal_iff` characterize the
  comparison over **all** integer lists and all finite binary tasks.
  A grid of width $E$ and origin $t$ is deterministically recoverable
  from $(D,s)$ exactly when $E$ is a positive integer multiple of $D$
  and $t-s$ is a multiple of $D$. The same condition is necessary
  and sufficient for universal Bayes dominance by $(D,s)$.
  `strict_witness` and `nonnested_examples` give finite synthetic tasks.
  Their labels are unrestricted. They imply no specific comparison for
  last-arrival probabilities under a parking law.

## Compression.lean

The finite auxiliary hypothesis `ProductMixture` requires each label's
reported weights to be a finite mixture of products of the split counts.
Under this hypothesis `reduce_value` verifies lossless compression by
sorting each pair and grouping all pairs with both entries at least two
and the same sum. This is a separate model assumption. One common
random origin in a finite street need not produce a product of counts.

The theorem `split_advantage` gives a strict counterexample to discarding
both entries in favor of their sum alone. Use $D=4$, $k=10$, total slack
3 or 6, and keep the reports of sum two. Unit mass per split and origin
gives weights $(1,10,1)$ and $(3,8,3)$ on $(0,2),(1,1),(2,0)$.
The optimal labels disagree. This is a finite classification problem
for the true slack class.

## Staircase.lean

The combinatorial part of the multiple-transition theorem works for all strictly increasing natural alphabets with successive values at least tripling. The file proves distinct costs and distinct consecutive difference pairs for sorted nonconstant triples, including the alphabet starting at zero and continuing with powers of three. It bounds the number of distinct minimum costs in the general finite model and proves that the sparse construction attains the bound n(n+1)(n+2)/6 − n. The theorem `four_table` checks the complete list of 16 pairs and costs on {0,1,3,9}. These are the candidate boundary locations. The analytical argument connecting each cost to a change in optimal recovery is in the paper.

The recorded [axiom report](axioms.txt) comes from this directory's check script.
