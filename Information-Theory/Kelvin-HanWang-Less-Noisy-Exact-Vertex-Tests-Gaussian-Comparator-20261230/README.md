# A finite vertex test for less-noisy domination and exact Gaussian noise comparators

Given a strictly positive invertible square stochastic channel A with K inputs, and a channel Q with the same inputs and arbitrary measurable output, this paper proves that less-noisy domination is equivalent to K finite positive-semidefinite matrix tests at the input-simplex vertices. The dominated channel need not have full row rank.

For uniform replacement retaining an input with probability r, the sharp threshold follows from one (K−1)-dimensional likelihood-ratio Gram matrix per input letter. For two letters the exact formula is

**r_∗² = C/(C+4)**, where C is the maximum directed chi-square divergence over pairs of distinct input letters.

For any finite embedded Gaussian location alphabet the Gram entries are explicit exponentials of pairwise displacement dot products; regular simplexes have only two scalar threshold inequalities. All-letter finite K strength-only sufficient bound improves the recent sufficient estimate, without claiming its optimality for K > 2. Coordinatewise conditional comparison covers arbitrary input sequence laws.

**Source relationship.** [Han–Wang, arXiv:2612.47148v1](https://arxiv.org/abs/2612.47148), Proposition 5.4 and Lemma I.2, give a sufficient uniform replacement threshold and coordinatewise comparison. [Makur–Polyanskiy, DOI 10.1109/TIT.2018.2839743](https://doi.org/10.1109/TIT.2018.2839743), Theorem 1, establish the arbitrary-measurable-output chi-square characterization; Proposition 8 gives the all-prior finite matrix test, Proposition 11 uses the inverse-matrix vertex argument for two square symmetric channels, and Section VI Eq. (46) gives a general prior minimax with a sampling suggestion. These are explicit prior results. The square invertible special case follows from their method; the present scope is the arbitrary-output and potentially rank-deficient dominated channel and exact Gaussian comparators. [Hirche–Shaya](https://arxiv.org/abs/2504.16726) and [Gu–Polyanskiy](https://proceedings.mlr.press/v195/gu23b.html) concern binary extremality using other normalizations. Priority of the exact broader scope remains provisional, not a claim of exhaustive novelty.

**Files:** [TeX](manuscript.tex), [compiled proof](manuscript.pdf), [verification](VERIFICATION.md), [exact checker](verify_vertex.js) (independent exact rational diagnostic). Compile LaTeX twice with pdflatex; run the diagnostic using Node.js. The theorem is analytical; the finite diagnostic is supplemental.

No result is claimed on general diffusion band convergence, training, application performance, or exact strength-only optimality beyond binary inputs.
