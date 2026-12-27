# Extremes on a walk, stable clocks and aging

**27 December 2026 · Proposed theorems for specialist evaluation**

[Paper](paper.pdf) · [Editable source](paper.tex) · [Companion estimates](../paper.pdf) · [Internal reviews](reviews) · [Continuation](../../HANDOFF.md)

A walker in a rough random landscape waits longer in higher places. Long after it starts, how likely is it to be in the same neighborhood if one waits another fraction of its age? Even when the neighborhood stays small, the probability stays positive. Being at the *same site* is less likely. The difference measures the internal shape of the high places. On a finite grid we can also see when the system loses memory of its age.

## Results and scope

Use the discrete Gaussian free field with the killed visit covariance divided by $2/\pi$, so its bulk variance is $\log N+O(1)$ in a square of side $N$. Start in the macroscopic interior. The jump chain is simple random walk with a mean holding time $\exp(\gamma X)$ at field value $X$. On the infinite lattice pin the field at the origin and start there. On the torus join opposite sides for the walk while keeping the field Dirichlet. Fix $\gamma>2$, $\alpha=2/\gamma$, $\theta>0$. Write

$$
T=\log N,\quad m=2T-\tfrac54\log(1+T),\quad b_N=2T e^{\gamma m},\quad E_N=b_N(1+T)^{\gamma/2}.
$$

* [Theorems 1 and 2](intro.tex) give the marked Poisson limit for extremes **on the range** of the independent walk through exit. Center at $m$. Conditional on the limiting field and reference Brownian path, the time intensity is proportional to the critical Liouville clock measure. In each cluster the scaled occupation marks at every fixed offset coincide in the limit, with exponential law of rate $\pi$. The clock in units of $b_N$ converges to an independent stable subordinator of index $\alpha$ run at critical Liouville time. These are limits of conditional laws given the field, in probability under the projection coupling.
* [Theorem 9](pinned.tex) gives the conditional probability that the infinite-lattice positions at times $t,(1+\theta)t$ are within any deterministic $R(t)\to\infty$ of each other. Up to an error vanishing in mean absolute value it equals $1-(1-A)\mathbf1_{\{\log(t/b_R)>\gamma G_R\}}$, where $G_R$ is the harmonic average at the start on a square of side approximately $R$, and $A$ is the probability that a $\mathrm{Beta}(\alpha,1-\alpha)$ variable is below $1/(1+\theta)$. Averaging gives a Gaussian transition. The iterated large-time then large-radius limit is $A$.
* [Theorem 11](microscopic.tex) gives $A k_\gamma(d)$ for every fixed displacement $d$ in the infinite-lattice limit. For the Biskup–Louidor decoration $\psi$ in these units, set $Q=\sum_z e^{-\gamma\psi_z}$, $p(z)=e^{-\gamma\psi_z}/Q$. Bias the decoration law by $Q^\alpha$. Then $k_\gamma$ is the law of the difference of two conditionally independent offsets distributed as $p$.
* [Theorem 7](range-aging.tex) and [Theorem 12 and Corollary 13](range-long.tex) cover the torus at all deterministic $t_N=o(E_N)$, including the effect of the initial wait. For $\log t_N/\sqrt T\to\infty$ the fixed displacement limit is again $A k_\gamma(d)$. For $t_N=o(b_N)$ the results apply also with killing.
* [Theorem 14](equilibrium.tex) gives the transition at times $s E_N$ and the limit beyond equilibrium. The sequence of inverse positive eigenvalues at speed $E_N$ converges in law in $\ell^1$ to the positive eigenvalues of the diagonal of whole-field cluster masses divided by $\pi$, compressed off constants in the weighted space. This yields random conditional two-time probabilities at specified times. At infinite rescaled time the averaged fixed displacement probability tends to $(1-\alpha) k_\gamma(d)$.

## Comparison and route through the proof

[Cortines, Louidor, Ma and Svejda](https://arxiv.org/abs/2608.13361v2), Theorem 1.1, prove torus aging for proximity in a range of longer pre-equilibrium times. Sections 1.5.2 and 1.5.3 raise shorter scales and the pinned model. Those questions motivate this work. The gradient-dependent transition probabilities in Section 1.5.1 remain outside its scope. [Cortines, Gold and Louidor](https://arxiv.org/abs/1711.01360) already obtain a spatial K-process in the topology of convergence in measure at the equilibrium scale. Such path convergence alone does not determine the probability of an exact displacement at two fixed times.

The [ballot calculation](fine-tail.tex) uses [Gufler and Louidor](https://arxiv.org/abs/2012.11467) for the law of a high maximum in a small square with prescribed harmonic background. [Coarse weights](coarse.tex) converge to critical area with logarithmic energy control. [Separation](separation.tex) compares high visited sites even to competitors the walk missed. [First hits and occupations](walkmarks.tex) give the cancellation between the extra factor $\log N$ in the high point intensity and the small probability of visiting each point. The [limit argument](limit.tex) then uses conditional independence. At equilibrium use the [whole-field theorem](https://arxiv.org/abs/1606.00510) and center the Green operator with the actual random stationary weights.

## Verification

These are paper proofs with internal adversarial checks at several stages. Specialist review and a conclusive priority assessment are outstanding. No stochastic limit in this paper is Lean-certified. Run the following here with TeX Live, Python and SymPy.

```sh
set -o pipefail
latexmk -pdf -halt-on-error -outdir=/tmp/range-extremes paper.tex
python3 -B verify.py | diff -u checks.txt -
```

[Exact checks](verify.py) reproduce [the transcript](checks.txt) for four small torus Green identities and the compressed spectral calculation for two through nine clusters. These examples check normalizations and algebra only.
