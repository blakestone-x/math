# Erdős 170 · Restricted sparse rulers

**FAILED** (screen only). No theorem or Lean file from this run.

**Statement.** Let $F(N)$ be the smallest number of marks $A\subseteq\{0,\ldots,N\}$ such that every distance $1,\ldots,N$ occurs as a difference of two marks. Determine $c=\lim_{N\to\infty}F(N)/\sqrt N$. See [Erdős 170](https://www.erdosproblems.com/170) and the [archived formulation](https://github.com/google-deepmind/formal-conjectures/blob/a5c40c8cba6193737f9b491e4fb057f2c302e553/FormalConjectures/ErdosProblems/170.lean).

**Why it matters.** Measuring every lag using few samples matters for covariance estimation and sensor placement. A proposed finite ruler is easy to check by forming its differences. An asymptotic upper bound additionally needs a way to build arbitrarily long rulers with controlled costs.

**Independent papers.** [Wichmann, *A note on restricted difference bases*](https://doi.org/10.1112/jlms/s1-38.1.465) gives a classical construction. [Saarela and Vanhatalo, Definitions 6–7 and §3](https://arxiv.org/abs/2408.16335) study the extremal function via partial words. [Maity and Musco, Definition 3 and discussion after Proposition 1](https://arxiv.org/abs/2011.09986) explain how improving the leading constant translates into sampling gains. See also [Cheng and Chen, Supplement S3](https://arxiv.org/abs/2606.11110).

**Resolution check, 2026-12-23.** The [community index](https://github.com/teorth/erdosproblems/blob/704768c7cd0dac1ad057a8eeb6a6b1bd4b196a0f/data/problems.yaml#L3163-L3180) lists it open. Searches on arXiv for `"sparse rulers"` and GitHub for `Erdos 170 sparse ruler` found 2026 progress including the [AI-generated parity argument](https://github.com/schulzee/sparse-rulers-170) and a [formal upper-bound project](https://github.com/rolottr/erdos-170-sparse-rulers). The latter reports $c^2\le 2.436776638249$ after rounding up and discusses [Iansen's tighter numerical result](https://doi.org/10.5281/zenodo.25358315). No determination of the exact constant was located.

**Expert check first.** Both endpoints must occur, and all marks must lie in the interval. Several similar papers allow arbitrary integer marks. Also distinguish $c$ from $c^2$ when comparing bounds.
