# The Stone conjecture on minimum waiting

**Proposed name for this project.** The conjecture concerns the cost of an entire schedule. The earlier optimization of the chance of requiring every round addresses only one of its tails. No claim of priority attaches to the name.

## 1. A precise target

A proper cone is a closed convex cone with nonempty interior and no line. Call it homogeneous when invertible linear transformations preserving it act transitively on its interior. Write $a\prec b$ when the difference $b-a$ is interior. Sample $N$ sites independently and uniformly by affine volume within a full interval $(0,x)$, $x$ interior. For a homogeneous cone all such intervals are equivalent for the sampled order. Let $H_N(K)$ be the fewest simultaneous batches needed when predecessors must finish before their successors start. This equals the largest chain cardinality. In the all-predecessor parity intervention model this is also the least number of batches at any fixed global error below one half, even for classically adaptive simulators with quantum memory. This last point requires independent interventions and final access to the records.

**Stone conjecture on minimum waiting.** For each dimension $D\ge3$, every proper homogeneous cone $K$ of that dimension, every integer $N\ge2$ and every $2\le h\le N$,
$$
\Pr\{H_N(L_D)\ge h\}\ \le\ \Pr\{H_N(K)\ge h\},
\qquad L_D=\{(t,z):t\ge\|z\|_2\}.
$$
The conjecture asserts stochastic minimization of round count. It implies minimization of every increasing loss depending only on the number of rounds. The dimension, sampling rule, cone class and preservation criterion are all fixed. It does not assert that all relations of a Lorentz order can be embedded as a subset of those of a competing order.

## 2. What is proved in this draft

The proofs are in height.md and coupling.md. They use Vinberg's structure theory for homogeneous cones.

- At $h=N$ the inequality holds for every $N$. For each $N$ and all sufficiently large $D$, the argument covers every $h$. At $N\le4$ it covers all dimensions and all thresholds.
- The expectation inequality holds in a further range, including $N-2\le0.08\,2^{D/2}$. This bound is sufficient and may be quite conservative.
- For any sample size the Lorentz order maximizes the expected count of immediately executable sites. It minimizes the number of predecessors of a uniformly chosen site in stochastic order. It also minimizes the stochastic length of the path made by following a uniformly chosen predecessor at each step.
- The analogous conjecture for every increasing property of the entire directed graph is false. The tube construction in coupling.md gives an explicit class of separating events, ruling out the simple strategy of coupling the Lorentz graph inside the other graph by deleting edges.

Thus even a proof for every one-site backlog cannot complete the Stone conjecture by itself. A longest path is chosen after seeing the whole sample. Its competing paths are correlated. Another natural extrapolation, removing homogeneity but retaining a single arbitrary window, fails already for pairs. In a cone over a square in three dimensions the central window has pair fraction $9/40$, less than the Lorentz $8/35$. Maximizing over windows repairs the pair inequality, as proved separately in dynamics.md.

## 3. A direct attempt at disproof

The accompanying program stone.cpp sampled dimensions 3, 4, 5 and 6 at sizes 5, 8, 16, 32, 64, 128 and 256. It compared the Lorentz cone, a Lorentz cone of dimension one less times a ray, and the coordinatewise order. The last two coincide in dimension three and were counted once. This product is the closest homogeneous competitor in the pair bound in height.md. It need not be the closest in schedule height. The experiment does not include all types of homogeneous cones.

For the Lorentz component in dimension $d$, its uniform window is sampled by choosing one of the two halves at random and the smaller distance of the time coordinate to an endpoint as $U^{1/d}/2$. The spatial location is uniform in the ball of that radius. The orthant uses independent uniform coordinates. Sorting on the first coordinate gives a topological order. A dynamic program computes the maximum chain length ending at each site. The first five trials of every setting were checked against the reverse recursion with no pruning.

The sweep used **1,603,250 synthetic orders across 77 settings**. Each family pair comparison uses the same number of replicates per family. Across 49 comparisons the Lorentz mean was smaller every time. At $D=4,N=256$, the sample means were 6.541 rounds for Lorentz, 6.878 for the product, and 7.163 for the orthant over 1,150 independent synthetic orders per model. The standard errors for the two differences from Lorentz were approximately 0.029 each.

Of 3,514 tail comparisons, 179 strictly favored Lorentz, 3 went the other way, and 3,332 were ties, often because neither sample entered a rare tail. All three adverse differences amounted to a single count. A simultaneous 95 percent check found no statistically resolved violation. Specifically, apply the Dvoretzky–Kiefer–Wolfowitz inequality with Massart's constant [1] to all 77 empirical distributions, using the half-width
$$
b_R=\sqrt{\frac{\log(2\cdot77/0.05)}{2R}}
$$
for $R$ independent replicates and a union bound. A reversal would have to exceed $2b_R$ for these equal-size comparisons. This check is conservative, particularly in the tails. The three small reversals are preserved in the archive. Absence of a detected violation is not a proof of stochastic dominance.

## 4. Why this is a useful target

If proved, the conjecture would replace a criterion about the rare event that everything must run in series with a comparison of all deadline risks. It would be compatible with several logically independent selection mechanisms in this collection. Even a positive solution would not establish that nature optimizes a deadline, or that physical time is an execution trace.

[1] P. Massart, [The Tight Constant in the Dvoretzky–Kiefer–Wolfowitz Inequality](https://doi.org/10.1214/aop/1176990746), Annals of Probability 18 (1990).
