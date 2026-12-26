# Optimal oscillations of the nonbacktracking projection deficit

**26 December 2026 · Proposed proof with finite certificates and partial Lean checks**

[Paper](paper.pdf) · [LaTeX](paper.tex) · [Verification](VERIFY.md) · [Prior work](PRIOR.md) · [Research checkpoint](CHECKPOINT.md) · [Exact search](optimum.py)

The [preceding draft](../paper.pdf) gave the coefficient $\sqrt{8/3}$ and the next term $\log_2 n$. **The remaining bounded term oscillates even after optimization over all admissible graphs.** Its range has width about 0.131058. Multiplying the order by four repeats the limiting pattern.

![One period of the optimal residual, lowest at phase 64 and highest near 87.192.](residual.png)

## The question and proposed answer

Let the graph be connected, simple and undirected, with minimum degree at least two, excluding cycles. The first step is uniform, then the walker chooses uniformly among edges other than the one just traversed. The true hitting mean uses independent degree-distributed vertices as start and target, and includes time zero. The projected trace averages the centered arc inverse back onto vertices. Losing the arrival direction is particularly costly on long paths, where it completely determines the next move.

Write $D_n$ for $n/2$ minus the **largest** difference between the hitting mean and the projected trace. For $t=\sqrt{3n/2}$ and $x=t/2^{\lfloor\log_2(t/45)\rfloor}$, our result is

$$
D_n=\sqrt{8n/3}+\log_2 n+\log_2(3/2)-28/9+P(x)+O(n^{-1/2}).
$$

The [explicit phase function](phase.tex) has a unique minimum at $64$ and a unique maximum at $48+16\sqrt6$. After subtracting the two growing terms, the full set of subsequential limits is approximately $[-6.9104999361,-6.7794421975]$. The paper gives exact endpoints. The derivative jumps up at every dyadic phase and down at 29 quadratic irrationals in $(45,90)$.

## Why binary digits appear

1. Splitting the graph along bridges gives components with exits. A [local inequality](charge.tex) for rooted spanning trees and a [replacement argument](replace.tex) rule out all components with edges except terminal triangles in every sufficiently large minimizer.
2. Contract each triangle to a leaf of weight seven. The bridge contribution is exactly the mean distance between two independent samples of the weighted tree. Goubko's generalized Huffman theorem optimizes the tree for given degrees. A strict comparison forces binary merges until just 45 groups remain.
3. Each incomplete binary level creates at most one unequal merge. Its squared mismatch is a squared distance to the nearest multiple of a power of two. The sum over scales is a [parameter derivative of a Takagi–Landsberg function](phase.tex) combined with the function itself. Changing the final degrees alters a finite minimum of rational functions. It cannot cancel the dense derivative jumps.
4. A [signed error estimate](error.tex) controls the rounding of the long paths. This is what lets the oscillation pass back from equal leaves to the true stationary walk.

## A profile the equal-leaf problem misses

Only 25 profiles of degrees above three ever minimize the penalized terminal Wiener problem with at least 45 leaves. A further profile with **nine degree-four junctions and one degree-13 junction** ties only at the irrational maximum. No finite equal-leaf instance reaches that phase. Yet integer path lengths shift the walk costs enough for this profile to win strictly at $\Theta(\sqrt R)$ orders up to $R$. The other 25 each win at $\Theta(R)$ orders. Their proportions oscillate with a computable period on the log scale. Each ordinary profile has a **transcendental logarithmic density**. Its limiting proportions fill an interval with algebraic endpoints. For example, the proportion for seven fours and a ten ranges from $13/1221$ to $13/315$, while the logarithmic density is $\tfrac12\log_2(420/407)$. See the [rounding proof](extra.tex), [frequency theorem](frequency.tex) and [exact transition table](density.txt).

Every sufficiently large optimum has $|L-t|<20$ terminal triangles. At each of 41 leaf counts and 26 degree profiles a single unlabelled shape suffices. The [solver](optimum.py) compares at most 1,066 exact rational costs in $O(\log n)$ arithmetic operations and retains ties. **There is no effective threshold here.** At a specified finite order the default output is a collection of feasible candidates when available. The slower option certifies the optimum within the triangle family at any feasible order.

```sh
python3 optimum.py 1327189424
python3 optimum.py --all-degrees 36
```

## A transfer back to network design

Give each branching vertex of degree $d$ a price $F(d)$, with $F(3)=0$ and $F(d)\ge c>0$ for $d\ge4$. Minimize mean distance between two independent uniform leaves plus total price over unrooted trees with $K$ leaves and no subdivisions. The [general theorem](general.tex) reduces the value, within a constant depending only on $c$, to

$$
\min_{3\le d\le K}\big[2\log_2(K/d)+F(d)\big].
$$

Every optimizer has a bounded number of noncubic junctions. For prices eventually equal to $\beta\log_2 d+C+o(1/d)$ the star wins uniquely for $0<\beta<2$. A fixed number of final groups and a nonconstant oscillation suffice for $\beta\ge2$. At the critical growth rate an explicit change of just $1/d$ can turn arbitrarily many tied optimal trees into a unique star.

## Status

The graph conclusions build on the [earlier electrical and stability proof](../README.md), including its finite terminal estimate. The mathematical reductions, finite certificates, numerical examples and 18 Lean component proofs have different scopes. See [verification](VERIFY.md) and the [fresh referee report](reviews/fresh.md). All review was internal and AI-assisted. External review and priority remain open.
