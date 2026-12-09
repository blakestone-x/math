# Finite phase reduction for the 5,2,1,1 nine-cycle deficit family

**Proposition.** A diameter nine-cycle with at most eight distances and deficits of multiplicity `(5,2,1,1)` has only finitely many possible supports up to similarity. This is a reduction to finitely many algebraic phases, **not their exclusion**. It uses no bound on diameter multiplicity or on total point count.

Use the [odd-trunk angle reduction](../diameter-odd-trunk-two-deficits.md). Label the fivefold deficit A and the twofold deficit B, and put `u=−exp(−iA)`, `v=−exp(−iB)`. The other two deficits are singletons. Cut at these two singleton turns into two unit-edge blocks, with internal words x,y on A,B. Orient so x is the shorter word, hence has at most three letters, and identify simultaneous reversal of the two words. The exact ledger has 48 binary block pairs. The shorter block has at most four edges and cannot sum to zero: one unit vector is nonzero, two or four require antipodal pairs, and three require an equilateral triple. No two proper star edge directions are parallel because a strictly intermediate cumulative deficit lies in `(0,π)`. For three consecutive edges an equilateral triple would require an adjacent turning angle of 2π/3 (or its negative), outside the strict physical interval `(2π/3,π)`. In any true cycle the other block sum is also nonzero.

Let S(u,v),T(u,v) be the two normalized edge sums from prefix monomials. Write `F*=F(1/u,1/v)`. With the first block beginning in direction one, the second begins in `p=−S/T`. The necessary polynomial constraint is
```
S S* − T T* = 0,
```
clearing only monomials. The polynomial is nonzero: the two block lengths in numbers of edges sum to nine and cannot agree, so evaluation at u=v=1 detects their unequal squared counts. Its two unknown singleton steps are `p/a`, `1/(pb)`, where a,b are the final normalized monomials of the two blocks. Its vertices are the partial sums of the corresponding unit edge sequence.

The checker factors this norm polynomial for all 48 pairs. It removes vertical factors, which are only `u²+u+1` and `u⁴+u³+u²+u+1`. The former has no phase with `0<A<π/5`, and the latter's closest upper-semicircle root to −1 is the forbidden endpoint A=π/5. This strict aperture for A follows from five positive repeated deficits and the three additional positive deficits summing with them to π.

For each nonvertical irreducible factor H, compute the four unit steps and the 36 squared distances in `Q(u)[v]/(H)`. This tests exact identities of the original rational functions; their original denominators are monomials and the nonzero block sums S,T and their conjugates. A denominator that is identically zero on the factor makes the physical chart impossible. An identity in the function field, after clearing these original denominators, is a polynomial divisibility by H in `Q[u,v]` by primitivity and Gauss's lemma, so it holds also on special fibers where a reduced coefficient had a pole.

| Outcome of normalized factor | Count |
|---|---:|
| Vertical | 11 |
| Repeated turn step | 24 |
| Zero turn deficit | 3 |
| Coincident vertices or noncycle unit chord | 3 |
| 15 formal squared distances | 1 |
| 16 formal squared distances | 3 |
| 17 formal squared distances | 6 |
| 18 formal squared distances | 7 |
| 19 formal squared distances | 7 |

Only 24 factors survive. On each select any nine formally distinct squared labels. A physical support with at most eight distances must make one of the 36 pair differences zero. Each such difference is nonzero in the function field; its original numerator therefore has a nonzero v-resultant with H. This gives a finite list of candidate u roots, without needing to know which collision occurs. For a fixed candidate u, H cannot specialize to the zero polynomial in v: H is a primitive nonvertical irreducible polynomial in `Q[u,v]`, so the coefficients have no common algebraic root. There are finitely many v roots, and each determines the normalized core. This proves the scope of the proposition. Fully projecting the finite roots and excluding the remaining supports is separate work.

**Replay:** run `python verify.py | diff -u replay.txt -` using SymPy 1.14. It regenerates all block pairs and every algebraic outcome in the table; the finiteness implication is the above exact resultant argument.
