# Erdős 107 · Points in convex position

**FAILED** (screen only). No theorem or Lean file from this run.

**Statement.** Let $ES(n)$ be the least $N$ for which every $N$-point set in the real plane with no three collinear contains $n$ points that are all vertices of their convex hull. Is $ES(n)=2^{n-2}+1$ for every integer $n\ge3$? See [Erdős 107](https://www.erdosproblems.com/107) and the [archived formulation](https://github.com/google-deepmind/formal-conjectures/blob/a5c40c8cba6193737f9b491e4fb057f2c302e553/FormalConjectures/ErdosProblems/107.lean).

**Why it matters.** This is a basic quantitative Ramsey problem in discrete geometry. A counterexample with rational coordinates could be checked by determinant signs. A proof for a fixed $n$ could use an exhaustive search over order types.

**Independent papers.** [Suk, introduction](https://arxiv.org/abs/1604.08657), [Damásdi, Dong, Scheucher and Zeng, Conjecture 3](https://arxiv.org/abs/2312.01223), and [Hu, Shao and Shen, §1](https://arxiv.org/abs/2611.29344v4) each state the conjecture.

**Resolution check, 2026-12-23.** The [community index](https://github.com/teorth/erdosproblems/blob/704768c7cd0dac1ad057a8eeb6a6b1bd4b196a0f/data/problems.yaml#L1950-L1967) classifies it as falsifiable. The arXiv queries `"convex position" AND "Szekeres"` and `"Erdős-Szekeres conjecture"` found the December revision by Hu, Shao and Shen. Their AI use declaration describes ChatGPT's contribution to Lemma 4. Their upper bound $2^{n+O(n^{1/3})}$ leaves the exact formula open. GitHub searches for `Erdos-107` and `"Erdos Szekeres" "convex"` located [work on the 33-point case](https://github.com/mathdiscoveries/erdos-szekeres-33) and [an upper-bound project](https://github.com/brian-egra/erdos107-es7-le-75). No general resolution was located.

**Expert check first.** The desired polygon may contain other points. An abstract orientation pattern could refute a combinatorial strengthening while failing to be realizable in the plane.
