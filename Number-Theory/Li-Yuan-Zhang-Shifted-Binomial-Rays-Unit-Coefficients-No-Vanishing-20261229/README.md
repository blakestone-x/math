# Shifted binomial rays: nonvanishing without a primitive-root condition

[Three-page manuscript (PDF)](manuscript.pdf) · [LaTeX](manuscript.tex) · [Verification](VERIFICATION.md).

For coprime a>b>0 and any prime p not dividing ab(a−b), every arbitrary integral shift of binomial(an+c,bn+d) attains every residue modulo p at arbitrarily large proper indices. The proof reduces shifted nonvanishing to a signed-digit representation, then eliminates a cyclic orbit obstruction by a two-consecutive-state argument.

This answers the coefficient-unit branch of [Li–Yuan–Zhang arXiv:2612.43690v1](https://arxiv.org/abs/2612.43690), Problem 6.8, in particular p≤a when p generates only a proper subgroup modulo prime a. It also covers composite coprime a,b. He–Yuan already proved shifted nonvanishing for p>a, and Guo–Krattenthaler for zero upper shift. Source high-digit extension and unshifted residue results are prior. Cases p dividing b or a−b remain open in the source's setting; no full Problem 6.8 claim. AI-assisted, two independent mathematical hard audits, priority provisional.

[End-to-end Lean proof of arbitrarily large proper nonzero coefficients](lean/README.md): 35 local declarations and 70 independent module/importer axiom reports; actual Nat.choose modulo p, all shifts and all index lower bounds, no admission. The stronger recurrence of every residue remains prose-audited.
