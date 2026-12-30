# Universal module algebras of non-Lie ω-Lie algebras in all characteristics

**Status:** independently audited exact classification, modular application and explicit representations; external review and priority provisional.

[Four-page proof](manuscript.pdf) · [LaTeX](manuscript.tex) · [Verification](AUDIT.md)

For any field (including characteristic two, with alternating bracket/form), the universal associative ordinary module algebra of a finite-dimensional non-Lie ω-Lie algebra is exactly one of:

- zero;
- the field;
- a polynomial algebra in one variable;
- the enveloping algebra of the two-dimensional affine Lie algebra;
- the first Weyl algebra.

A scalar Jacobiator identity gives complete criteria without assuming a trace shift. In positive characteristic p, Weyl examples occur over every field; all finite-dimensional simple modules over an algebraically closed field have dimension 1 or p, with all central parameter families classified. Both noncommutative cases admit explicit faithful exact representation embeddings of arbitrary matrix pairs, with dimension multiplier 4p. Classical commuting-pair wildness and Weyl/Morita precedents are credited. No restricted-p or underlying ω-Lie classification claim.

Original [Chen–Zhang–Zhang–Zhuang, revised arXiv:1704.08042v2](https://arxiv.org/abs/1704.08042v2) complex module results prior; [Zusmanovich](https://arxiv.org/abs/0812.0080) ordinary module and modular questions prior. Exact diagnostic scripts: compile check_forms.cpp with C++17/O3 and run node check_forms_independent.js. Both test every 2^24 labeled bracket table for the fixed canonical F2 forms of ranks two and four; not isomorphism counts.
