# Independent audit: removing small summands

**2026-12-17 · PASS for the stated scope.** Internal analytic review, not external peer review or a formal verification. No priority assessment.

Reviewed `theorem.md` SHA-256 `0b1e85f4fe4a086b15f90b07b1acae26460511c900a1351aa47b4d82b4b02425`. I fetched both commit-pinned inputs and checked the dependencies used: 3389 (SHA-256 `b3cfbec0680263446e65e56193aa4980b6d849aaa0a6e3f96d18c1f935d7300c`) and 3381 (SHA-256 `36fc17fa92256062afcea979c0471a3cb590a378ece26f18122edd78242af84d`).

## Argument checks

1. **Elementary split.** Every representation count is at most \(P\). When \(P\ge t\) the lower bound \(t\max a_i\) on the truncated sum forces at least two active coordinates by strict positivity of the deficit. Expanding only the active product gives the required contradiction if the popular level is empty, including \(s=2\). The whole-support argument needs no lower bound on individual sizes. Its equality criterion includes periodicity of all summands, not just the quotient cardinality.

2. **Active parameters.** For \(s\ge3\) the margins and complementary-tuple count in 3389 give \(D_0+T_0<tg\) and \(T_0\ge gm\), not just a bound on \(D_0\). Its finite model preserves the relevant counts and period. For \(s=2\), the filled level size in 3381 gives \(D_0+T_0=t(g+w-t)\), and subtracting \((t-w)(g-t)\) leaves \(gw\). The proof does not assume \(g\le q\) prematurely.

3. **Convolution and translates.** With repeated small sums retained, \(r(z)\) is the arithmetic mean of the \(B\) numbers \(B f(z-v)\). Concavity gives the required direction after summing. If \(Bw\ge t\), the truncated contribution of each active low count is at least \(tf/w\); this contradicts the strict active budget. When \(M>0\) in the pair case, \(w>t/2\) now forces \(B=1\) and hence a singleton because \(k\ge3\). Its penalty \(tc\ge t(t-1)\) is incompatible with the pair bound \(D_0\le q^2/4\). Thus \(g\le q\) in both cases. Distinct translates of \(Z\) would add at least a full period of \(q\) labels, which the budget forbids. Varying one small coordinate at a time is valid even when its sums collide with other tuples.

4. **Largest low multiplicity.** Off the common translate every one of the \(B\) active contributions is at most \(m\), giving \(R\le Bm<t\); translating a maximizing point of \(f\) by any one admissible shift gives \(R\ge m\). Summing over the complement, rather than maximizing there, gives the exact identity \(BT_0\). Re-expanding the difference of the two deficit bounds yields (2), with both terms nonnegative.

5. **Rigidity.** The positive coefficient \(t-Bm\) forces \(g=h\) at equality, and the active estimate (4) must itself be sharp. For \(s\ge3\) this is exactly the equality input in 3389. For \(s=2\), strict \(g>t\) forces \(w=m\); the identity \(M=0,\ g=q\) gives zero holes. At a maximizing low label each tagged outlier can occur at most once. There are exactly \(m\) such outliers for \(m\) pairs, excluding pairs of two outliers. Translating the opposite cores covers the whole low coset with \(m\) pairs per point, exhausting \(T_0=hm\). Every small shift is identical modulo \(H\), so the translated low cosets agree and the multiplicity is \(Bm\) at every point, with no residual support.

6. **Sharpness.** In the product construction the last slice requires all \(s-1\) nonfinal active coordinates to choose their nonzero slice; the final coordinate is determined after the \(m\) choices in the first. Every earlier slice leaves at least two freely varying full coordinates, giving at least \(h\) representations. This also works at \(s=2\). Removing exactly the last slice gives stabilizer \(H\), and the sum of active sizes is \(sh+m+s-2\), so the full deficit is exactly (1).

As non-probative diagnostics I also checked direct convolutions of small cyclic sets and structured families, including mixed cases with strict \(R<Bm\) and equality cases with as many as five active sets. These checks are not used to infer the theorem.
