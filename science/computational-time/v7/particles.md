# A third-order prediction for branching and selection

A population has room for $N$ members. Each member produces a random family at positions measured relative to its own. Only the $N$ rightmost children in the entire population survive. A rare family near the front may change where the whole population will be thousands of generations later. How much does a finite population slow the front?

## Statement and scope

Start all particles at zero. Use independent copies of a fixed family law for different parents and generations. Assume a bounded number of children, at least one almost surely and at least two with positive probability, and bounded displacements. Write
$$
 \psi(t)=\log\mathbb E\sum_j e^{t X_j},\quad
 \theta\psi'(\theta)=\psi(\theta),\quad
 v=\psi'(\theta),\quad D=\pi^2\theta\psi''(\theta)/2 .
$$
Here $X_j$ are the displacements in one family. Assume a finite solution $\theta>0$ and $D>0$. Let $v_N$ denote the almost sure limiting speed at fixed $N$. Put $L=\log N$. We propose
$$
 \boxed{\displaystyle v_N
    =v-\frac{D}{(L+3\log L)^2}+O(L^{-3})
    =v-\frac{D}{L^2}+\frac{6D\log L}{L^3}+O(L^{-3}).}
$$
In particular $\sqrt{D/(v-v_N)}=L+3\log L+O(1)$. All logarithms are natural unless specified. The implicit constants may depend on the family law. No density of the jumps or independence of siblings is required. The separate [Gaussian extension](gaussian.md) treats two independent normal displacements.

The coefficient 3 was predicted in the physics literature. [Brunet, Derrida, Mueller and Munier](https://arxiv.org/abs/cond-mat/0512021) proposed an effective width for fluctuating fronts in 2006. [Julien Berestycki, Conjecture 84](https://www.stats.ox.ac.uk/~berestyc/Articles/EBP18_v2.pdf#page=78) records the third-order term. [Mallein, equation (5.2)](https://www.math.univ-toulouse.fr/~bmallein/publications/hdrBMallein.pdf#page=103) states the velocity prediction in this setting. For earlier rigorous leading-order results see [Bérard and Gouéré](https://arxiv.org/abs/0811.2782) and the discussion in [the upper bound](binary-upper.md). The claim for review is a proof of this precision for the stated models. We have no general result for extinction, heavy tails, the front's fluctuation process or the genealogy. A targeted search did not establish priority.

## Where the three enters

A centered walk confined to a strip of width $w$ has a leading decay rate of order $w^{-2}$. After compensating for that decay, a transition between fixed neighborhoods of the walls at a specified late generation has mass of order $w^{-3}$. There are order $w^3$ possible generations over which a rate error of order $w^{-3}$ stays affordable. This suggests looking for success across a window of that length.

The [upper bound](binary-upper.md) enumerates downward records in a coordinate measuring distance behind the front. After a large excursion it remembers the last high particle and forgets the path to it. The cost of this freedom scales as $Nw^3e^{-w}$. In the [lower bound](binary-lower.md), the cost of losing a useful trajectory to competing children scales as $e^w/(Nw^3)$ per ordered pair of seeds. Balancing the two costs gives $w=\log N+3\log\log N+O(1)$. Either bound alone would leave room for a different correction.

## Referee priorities

First check that a shortened record still preserves its weight when witnesses are concatenated, especially with tied particles. Next check the separated-bin bound for the killed walk and the factor $w^{-3}$ in the competitor sum. Finally check that the lower-bound windows are tested on the same unmodified process. They need no independence across windows. A polynomial loss anywhere in these estimates could change the coefficient under examination.
