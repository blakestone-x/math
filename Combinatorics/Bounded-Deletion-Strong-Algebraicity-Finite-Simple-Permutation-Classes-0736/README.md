# Bounded deletion preserves strong algebraicity for finite-simple permutation classes

**Status:** independently internally audited general theorem, not external peer review or formal Lean verification. Priority is provisional. Blake Stone's AI-assisted mathematical research.

Every permutation class C with finitely many simple permutations has the following closure property: for each fixed t, the class of permutations that can be reduced to C by deleting at most t entries is strongly algebraic. **Every subclass** of that extended class has an algebraic ordinary generating function.

The proof builds effective finite algebraic equations for finitely specified subclasses, using bounded minimal deletion witnesses, inclusion–exclusion, and finite marked substitution profiles. It also gives algebraic generating functions for exact minimum deletion distance and bounded minimal-witness multiplicities. Labeled well-quasi-order supplies finite relative bases for arbitrary subclasses.

The existing 231/321 almost-avoidance theorem of Zixuan He is credited; this is the broader algebraicity closure, not a claim of priority on those two conjecture clauses and not a claim that the GF always lies in the Catalan quadratic field.

[Paper PDF](paper.pdf) · [LaTeX source](paper.tex) · [Independent cold audit](AUDIT.md) · [Prior-art comparison](PRIOR-ART.md) · [Checksums](SHA256SUMS)

Reproduction: run pdflatex paper.tex twice with standard TeX Live.
