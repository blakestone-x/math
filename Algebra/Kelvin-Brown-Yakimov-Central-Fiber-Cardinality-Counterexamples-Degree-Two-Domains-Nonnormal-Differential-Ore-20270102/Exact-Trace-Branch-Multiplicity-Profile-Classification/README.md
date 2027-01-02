# Exact trace-branch multiplicity profiles for prime affine PI algebras

**January 2, 2027 · internally audited research manuscript · external review pending**

[Read the complete paper (PDF)](paper.pdf) · [LaTeX source](paper.tex) · [Verification record](VERIFICATION.md)

## Main result

Let $A$ be a prime affine PI algebra finite over its center, over an algebraically closed field of any characteristic. Fix a central maximal ideal, let $n$ be the PI degree, $b$ the number of distinct maximal ideals of the trace center above it, and $d_i$ the dimensions of its distinct simple modules.

The possible trace-branch multiplicity profiles $M=(a_{ji})$ are exactly those satisfying:

1. Every row has weighted sum $\sum_i a_{ji}d_i=n$.
2. Every column occurs in at least one row.
3. The bipartite incidence graph is connected.
4. Rows are pairwise distinct.

Every permissible profile can be realized **by a domain**, even when the characteristic divides $n$. An explicit construction starts with an Azumaya domain built from Weyl algebras and a quantum torus, then pinches prescribed matrix fibers.

The sharp bound for $b\ge2$ is

$$\sum_i d_i^p \le 1+b(n-1)^p \qquad (p\ge1).$$

In particular:
- Simple-module count and distinct-dimension sum at most $1+b(n-1)$.
- Semisimple quotient dimension at most $1+b(n-1)^2$.
- Both are attained by explicit affine domains.
- The feasible numerical triples $(n,b,s)$, where $s$ is either the number of distinct simple modules or the sum of their dimensions, are exactly $s\le1+b(n-1)$ and $b\le\binom{n+s-1}{s-1}$ for $n\ge2$. In degree one, $b=s=1$.

## What this corrects

Brown–Yakimov, *Azumaya loci and discriminant ideals*, Theorem 3.1(a) (2018), states an unconditional central-fiber cardinality bound $s\le n$. The degree-two domain examples here have $b+1$ distinct one-dimensional simples in a central fiber for arbitrary $b$. Thus the trace-center branch count cannot be discarded.

This generalizes the [pinned degree-two predecessor](https://github.com/blakestone-x/math/tree/300ab588c16a146aad0fbaabec098fc9022756b0/Algebra/Kelvin-Brown-Yakimov-Central-Fiber-Cardinality-Counterexamples-Degree-Two-Domains-Nonnormal-Differential-Ore-20270102). It does **not** refute Braun's 1985 determinant additivity theorem for trace-closed rings, nor claim connectivity or trace linkage are new. The paper credits Braun, Müller, Braun–Warfield, Lenagan–Letzter, and Burban–Drozd. The new scope is complete simultaneous profile realizability and sharp branch-sensitive bounds.

## Reproduce

```sh
sha256sum -c MANIFEST.sha256
python3 check_profiles.py
pdflatex -interaction=nonstopmode -halt-on-error paper.tex
pdflatex -interaction=nonstopmode -halt-on-error paper.tex
```

The Python diagnostic uses exact integer arithmetic and standard libraries. It supplements the general proofs; it is not a substitute for them. No Lean formalization or external peer-review acceptance is claimed.
