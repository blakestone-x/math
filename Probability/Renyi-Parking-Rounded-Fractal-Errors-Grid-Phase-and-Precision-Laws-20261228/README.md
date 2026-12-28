# Reading a rounded street

**28 December 2026** · Optimal history recovery after random parking

[27-page paper](paper.pdf) · [Proof notes](#proofs-and-reproduction) · [Predictions, review and open questions](checkpoint.md) · [Literature comparison](literature.md) · [Editable source](paper.tex)

## One more pixel can change the power law

Cars try to park at random until none can fit. A photograph of the result tells us which cars are neighbors. It shifts each position by a random error and rounds it to a common grid. How well can anyone identify the last car?

Imagine two cameras looking at the **same parked cars with the same displacements**. They take $k$ and $k+1$ pixels per car length. One camera can align the larger error digits with integer pixels so perfectly that they reveal nothing about the remaining fractions of a pixel. In the other camera those very digits supply known fractional shifts. Occasionally two shifts agree very closely. Then a pair of outer cars can locate an unusually small opening with much better precision than the pixel width suggests.

Theorem 7 constructs one bounded error law for which the best chances satisfy

$$
S_k\sim \frac{2}{\eta},
\qquad S_{k+1}=\eta^{-4/7+o(1)}.
$$

Here $\eta=e^{-2\gamma}L/k$ grows along an explicit sequence of street lengths $L$. The relative change in resolution is $1/k=L^{-1+o(1)}$. The noise law uses independent fair bits in base eight with a sparse deterministic set of omitted positions. The base, the omissions and the distribution are fixed throughout. Only the grid changes within each pair. Both success probabilities vanish. Their **ratio grows without bound**.

The theorem gives the full leading coefficient including an oscillation. In one logarithmic period of factor 128 there is exactly one maximum and one minimum. Two certified sample values differ by a factor between 1.25419138635 and 1.25419138639. [Shape proof and integer enclosures](checks/extra.md).

## The general law behind the exponent

In the limiting Poisson experiment, suppose the fractional shifts are observed, independent, identically distributed and nonatomic. Let $D$ be their positive **correlation dimension**. Two independent shifts are within distance $x$ on the circle with probability $x^{D+o(1)}$. With $K$ guesses and $h=\eta/K\to\infty$, the optimal probability is

$$
\boxed{\mathcal S_K=h^{-(1+D)/(2+D)+o(1)}.}
$$

The converse holds too, for any positive integer list schedule. The observed exponent determines $D$. The intuition is that a fractional coincidence on scale $x$ costs about $x^D$, its chance under a late winner contributes $x$, and the expected number of competing labels contributes $x^2$. Balancing $h x^{D+2}$ at order one gives the stated power. The proof has to control all the additional information in the middle car. At special discrete phases that information really can improve the leading answer.

[Section 9](tagged.tex) gives necessary and sufficient conditions for regular variation and the exact equivalent. In particular, for one name **boundedness of $\eta^{2/3}\mathcal S_1$ characterizes square-integrable offset densities**. If the density is $f$, the limit is $6^{2/3}\Gamma(2/3)\|f\|_2^{2/3}/3$. Uniform offsets uniquely minimize that coefficient. A singular example has liminf zero and infinite limsup after the same normalization. The experiment requires knowledge of the shifts. The street proof in Theorem 7 explains how that information can emerge from the images themselves.

## A heat equation connects two optimal decisions

A different task asks for the joint probability law of all arrival times after a fixed positive scaled cutoff $\tau$. The target is the law one would predict from an exact layout. Let $\mathcal G$ be the improvement in log mean Hellinger affinity over always reporting an empty late history in the limiting model. Let $D_j=\mathcal S_j-\mathcal S_{j-1}$ denote the gain from one more name on a shortlist.

When the posterior density of a rate varies little across bounded rates in the precise mean-square sense of Theorem 1, the two decisions satisfy a planar heat identity. With $c$ the limiting ratio of scaled pixel width to the characteristic number $N$ of competing levels, a decreasing profile $Q$ of rearranged single-mark weights gives $f(x)=Q(|x|^2)$ and

$$
 \frac{\pi\sum_{j\ge1}D_j^2}{2\tau^2\mathcal G}\longrightarrow
 \frac{\langle f,\exp(\Delta/(4c))f\rangle}{\|f\|_2^2}.
$$

For a fixed nonzero limiting profile this increases strictly from zero to one as $c$ increases. The heat equation enters through the order of Poisson arrivals. At any fixed positive finite ratio a Laguerre series reconstructs the leading history coefficient from the full limiting list curve. A finite collection of increments can conceal an arbitrarily large coefficient. [Further results and counterexamples](heat.md).

## Other consequences

* **Critical rounding.** At the entropy threshold for $n$ unresolved binary difference digits, $N=\sqrt n$. The first change of regime occurs at $\eta$ of order $K\sqrt n$. A resonant base-six example exhibits another list transition at $\eta$ of order $K/[n(p(1-p))^n]$, with a nonconstant log-periodic correction in the limiting profile. The same history coefficient persists through this later transition.
* **Arithmetic.** For fair bits at the critical base, conditioning on the useful error paths still leaves a uniform phase. Some other bases retain information about the grid. In a separate regime with readable digits, a rational grid of denominator $q$ approaches the continuous law through a transition at $q$ of order $\eta^{1/3}$. Two choices with exactly the same corrected outer-span channel can differ in full optimal success by a factor tending to $2-1/q$.
* **Finite checks.** A simple span rule on 12,000 paired simulated streets with a single error digit had mean success 1.60% at 64 pixels per car and 3.52% at 65. This is a check on the effect in finite data. The sparse infinite-digit theorem has its own proof.

## Proofs and reproduction

| Files | Contents |
| --- | --- |
| [Manuscript](paper.pdf) · [Main source](paper.tex) · [Section 9](tagged.tex) | Models, optimal decisions, heat identity, camera laws, finite street comparison, consecutive resolutions and the general dimension theorem |
| [Heat](heat.md) | Exact inverse, instability, endpoint laws, smooth counterexamples and review |
| [Coarse pixels](coarse-pixels.md) | Full estimates for the critical, onset and rare-word regimes |
| [Phase](phase.md) | Conditional arithmetic, calibration and exceptional sets |
| [Checks](checks/README.md) · [Interval proof](checks/extra.md) | Simulations, transforms, integer bounds and figure generation |
| [Lean](formal/README.md) · [Axiom transcript](formal/axioms.txt) | Finite formal results and their scope |
| [Checkpoint](checkpoint.md) · [Prior work](literature.md) · [Checksums](SHA256SUMS) | Research history, limitations, comparisons and reproducibility |

These are proposed analytical proofs, open for independent review. Formal verification covers finite ingredients. The infinite-process theorems and finite-street limits remain outside Lean. The heat kernel, Laguerre projection, correlation integral and regular variation theorems have established precedents. The proposed contribution is the connection to these optimal recovery problems. Priority is unconfirmed.
