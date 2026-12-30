# The filtered polynomial space vanishing on regular points of finite affine actions

For a finite effective abelian affine action on an n-dimensional space over F_q, with cyclic Sylow subgroup in characteristic p, the nonregular locus is a union of simultaneously coordinate-zero proper subspaces, namely the distinct nonempty prime-order fixed loci F_i. We give a complete degree-compatible tensor basis for functions supported on that union. Writing r_J for the codimension of the intersection of the F_i indexed by a nonempty J, the associated graded series is

H(t) = Σ_{∅≠J} (−1)^{|J|+1} t^{(q−1)r_J}(1+t+⋯+t^{q−1})^{n−r_J}.

The least nonzero degree is (q−1) times the minimum fixed-locus codimension. Every function of that degree is a nonzero linear combination of the indicators of the distinct minimum-codimension loci, which are independent. If there are no fixed loci, all points are regular and the vanishing space is zero.

The binary odd-order cyclic classification is exact: degree≤2 gives no nonzero vanishing function unless a fixed locus of codimension two exists; if so, it is unique and its indicator is the only nonzero such function, of polar rank two. For q≥4 no nonzero function of degree≤2 vanishes on the regular points under the general theorem. All degrees refer to reduced polynomial functions, not arbitrary formal polynomials with zero evaluation.

**Source and limits.** [Ercan–Güloğlu, arXiv:2612.43996v1, Lemma 2.1](https://arxiv.org/html/2612.43996v1) already establishes cyclic regular-orbit existence (crediting Giudici–Praeger–Spiga) and the coprime odd-prime bilinear-polar rank-one classification using Alon's grid argument. The full filtered series is the proposed extension. We recover the odd-prime result, do not extend that polar formulation to nonprime fields, and make no new Fitting-height claim. No general nonabelian action or noncyclic modular Sylow theorem.

**Evidence.** Two independent analytic cold audits passed all scopes. The exact JS checker passed 1,962 invertible cyclic affine generators, 9,356 degree comparisons, including 1,020 modular fixtures, 688 empty prime fixed-locus occurrences, 378 all-regular actions, and 879 fixtures with a nonzero supported degree≤2 function. Checks are prime-field cyclic only; the proof supplies the full result.

The literature/registry screen through December 29, 2026 found no equivalent filtered formula among inspected sources. Classical finite-field arrangement counts and the source lemma are explicitly prior. Priority provisional; not external peer-reviewed or formally verified.

[Manuscript](manuscript.pdf) · [LaTeX](manuscript.tex) · [Verification](VERIFICATION.md) · [Exact checker](checker.js)