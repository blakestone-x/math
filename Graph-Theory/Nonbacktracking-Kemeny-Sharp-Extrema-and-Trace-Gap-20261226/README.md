# How slowly can a walk with memory move?

**Follow-up · 26 December 2026.** [The sharp projection deficit](Sharp-Projection-Deficit-20261226/README.md) proposes $\min\mathcal D=\sqrt{8n/3}+\log_2 n+O(1)$ and improves the binary construction at bounded order. [New paper](Sharp-Projection-Deficit-20261226/paper.pdf). The original manuscript and checkpoint below record the earlier stage.

**26 December 2026 · Proposed proofs, with partial Lean verification.**

[Paper and figures, PDF](paper.pdf) · [LaTeX](paper.tex) · [Prior work](PRIOR.md) · [Research checkpoint](CHECKPOINT.md) · [Verification](VERIFY.md) · [Lean](lean/README.md)

Imagine two crowded rooms connected by a corridor. A walker that can turn around immediately takes a long time to get through a long, thin corridor. A walker forbidden to retrace its last step goes straight through. What should replace the corridor to make the second walker as slow as possible?

Our answer is a chain of fully connected groups of four. Each introduces enough opportunities to turn around indirectly to compensate for using four vertices. Even allowing the walker to forget its last step occasionally changes the answer twice.

![Two dense ends, each containing about a third of the vertices, connected by four-cliques joined by single bridges. Crossings are not vertices.](connector.png)

## The sharp law

Fix a connected simple undirected graph with $n$ vertices, minimum degree at least two and at least one vertex of higher degree. Take the first step uniformly. At each subsequent step forget the incoming direction with probability $s$ and choose uniformly from all neighbors. Otherwise exclude the neighbor just visited. The probability of actually reversing at degree $d$ is $s/d$.

For each of the following five quantities separately, our proposed maximum is

$$
\max_{|V|=n} K_s=\frac{C(s/(2-s))}{54}n^3+O(n^2),
\qquad
\max_{|V|=n} K_0=\frac{n^3}{297}+O(n^2).
$$

| Quantity | Convention |
|---|---|
| Directed-edge Kemeny constant | Trace of the centered inverse on ordered adjacent pairs |
| Actual vertex first-hit mean | Independent degree-stationary start and target, time zero included |
| Projected trace | Compress the centered inverse to functions of the tail vertex |
| Singular relaxation time | Reciprocal smallest positive singular value of $I-P$ on arcs |
| Real-part relaxation time | Reciprocal smallest positive real part of an eigenvalue of $I-P$ on arcs |

The error is uniform for $0\le s\le1$. The spectral results concern the generator. A periodic chain can have zero absolute eigenvalue gap. Pure cycles are excluded because at zero forgetting the two directions form separate classes.

![Upper envelope of resistance per vertex. The four-clique wins up to s about 0.1218, the triangle up to about 0.4772, then the path.](transition.png)

The vertical scale is resistance per connector vertex. The path continues to win up to $s=1$. Put $x=s/(2-s)$, $a=(1+3x)/(3+x)$, $b=(1+2x)/(2+x)$. The three alternatives, in the order in which they win, are

$$
C(x)=\max\left\{
\frac{b+b(a+b)/(a+3b)}4,\quad
\frac{a+a(a+x)/(2a+x)}3,\quad x\right\}.
$$

[Theorem 9](phase.tex) gives exact polynomials for both transitions. At a tie, any mixture of the tied units in the middle third attains the leading term. For fixed $s$, a graph within $O(n^2)$ of the maximum has two connected regions of $n/3+O(\sqrt n)$ vertices each with $O(n)$ missing edges each. All but $O(1)$ of the remaining vertices belong to winning units on the route between them. The units can occur in several runs. The exact finite maximizers remain open.

## The translation and what it adds

* **Memory becomes resistance.** At zero forgetting, give edge $ij$ resistance $1-1/d_i-1/d_j$, contracting zero edges. This assignment was already announced by Zixuan He. The new extremal step is a universal bound of $2/11$ ohms per vertex and a description of the near-equality cases. A four-clique between bridges contributes $5/22$ internally plus $1/2$ at its two bridge ends. The proof rules out every more complicated block by a shortest-cycle argument. See [the electrical reduction](electric.tex), [block bound](blocks.tex) and [stability proof](global.tex).
* **Projection error becomes a spanning-tree question.** Forgetting only at the target turns the projected trace into true first hitting. The change in the flow objective is a variance on the target's incident edges. The two inward currents at opposite ends of an edge sum to its inclusion probability in a weighted spanning tree. [Theorem 2 and Lemma 8](gap.tex) give $\max(K_{\rm hit}-K_{\rm tr})=n/2-\Theta(\sqrt n)$. The [follow-up](Sharp-Projection-Deficit-20261226/README.md) proposes the exact square-root and logarithmic coefficients.
* **One real mode causes the cubic delay.** A symmetric compression estimates the singular relaxation time to additive $O(n)$ on every graph. Each nonreal eigenvalue $\lambda$ has $(1-\operatorname{Re}\lambda)^{-1}\le8n^2$. The [spectral proof](spectral.tex) isolates a real eigenvalue accounting for the entire leading arc trace on extremal sequences.
* **A network can specify a walk.** [Proposition 11](design.tex) gives a reverse construction and a variational formula for first hitting any nonempty proper target set. Under a budget on normalized endpoint resistance reductions a pure choice at each site is optimal for an integer total. Under a budget on actual exclusion probabilities a nine-vertex graph favors randomization by exactly $16/15$ steps.

## Priority and status

Li, Sun and Yang [§6](https://arxiv.org/abs/2612.12817v1) asked for the sharp asymptotics and extremal families. Breen, Kempton, Knudson and Shumway [§5, Question 3](https://arxiv.org/abs/2510.06650v1) asked about the projection error. **He already announced** a reduction of the first question to a constant in $[2/11,1/4]$, coarse stability, and linear order for the second. Jin Xu uses the same resistance on suppressed links at fixed cycle rank. The ordinary-walk endpoint and the partial-backtracking process also have substantial prior literature.

We found no earlier statement of the matching $2/11$ upper bound, the two changes of optimal connector, or the square-root deficit. Three of He's relevant deposits were unavailable beyond public abstracts. The [comparison](PRIOR.md) is provisional. These are mathematical arguments with internal AI reviews, reproducible checks and machine-checked component lemmas. External review and full formal verification remain open.
