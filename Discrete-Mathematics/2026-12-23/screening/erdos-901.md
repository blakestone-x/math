# Erdős 901 · Hypergraphs without Property B

**FAILED** (screen only). No theorem or Lean file from this run.

**Statement.** For $n\ge2$ let $m(n)$ be the fewest edges in a finite $n$-uniform hypergraph of chromatic number three. Determine the order of growth of $m(n)$ up to constant factors. See [Erdős 901](https://www.erdosproblems.com/901) and the [archived formulation](https://github.com/google-deepmind/formal-conjectures/blob/a5c40c8cba6193737f9b491e4fb057f2c302e553/FormalConjectures/ErdosProblems/901.lean).

**Why it matters.** This measures how few equal-size constraints can defeat every two-colouring. A finite upper bound needs an edge list and a certificate that every two-colouring makes some edge monochromatic. The question also models unsatisfiable monotone formulas, as in [Gebauer, §1](https://arxiv.org/abs/0911.0900).

**Independent papers.** [Aglave, Amarnath, Shannigrahi and Singh, §1](https://arxiv.org/abs/1602.00218), [Demidovich, introduction](https://arxiv.org/abs/1903.11708), and [Grill and Linzmayer, §1](https://arxiv.org/abs/2403.05674v3) use the equivalent minimum size without Property B.

**Resolution check, 2026-12-23.** The [community index](https://github.com/teorth/erdosproblems/blob/704768c7cd0dac1ad057a8eeb6a6b1bd4b196a0f/data/problems.yaml#L17134-L17150) lists it open. The arXiv query `"property B" AND "hypergraph"` found [Ryn and Kozik](https://arxiv.org/abs/2610.07379), who study random non-uniform hypergraphs. GitHub searches for `Erdos 901 hypergraph` and `"Property B" hypergraph` found [a SAT search for six-uniform constructions](https://github.com/joaquimmj/erdos901). The [AI contributions archive](https://github.com/teorth/erdosproblems/wiki/AI-contributions-to-Erd%C5%91s-problems) covers only through June 2026. No resolution appeared in these checks. [OEIS A392185](https://oeis.org/A392185) quotes an older lower bound of 29 for $m(5)$. Grill and Linzmayer's Theorem 1 gives 32.

**Expert check first.** Check the definition at the minimum. Delete an edge of a minimum non-two-colourable example, two-colour the remainder, and give one vertex of that edge a fresh third colour. This works for $n\ge2$ and explains the equivalence used in the papers.
