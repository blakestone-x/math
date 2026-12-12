# Degree-six diameter stars: exclusion of the full progression

**Proposition.** A 17-point counterexample to the first question of Erdős–Pach #132 cannot have a diameter-degree-six vertex whose six diameter neighbors form a full arithmetic progression of angles. This excludes the first of the two residual arc types from [the degree-six narrowing](diameter-degree-six-rank-one.md). The other arc type, a union of two translates of a common three-term progression, is not tested here.

By the [diameter-cover reduction](README.md) a putative counterexample has eight distinct distances and diameter vertex-cover number at least four. Normalize the diameter to one, the degree-six vertex to the origin, and its neighbors to \(1,z,\ldots,z^5\), where \(z=e^{i\theta}\) and \(0<\theta<\pi/15\) by the strict arc bound. The five squared chord lengths \(s_j=2-z^j-z^{-j}\), \(1\le j\le5\), are strictly increasing. Together with one they leave only two additional squared lengths, whose values are not used below. Any extra point has radius \(r<1\) since the origin has exactly six diameter neighbors.

## Geometric reduction to monotone incidences

For every extra point \(p\) of argument \(\phi\), the diameter inequality \(|p-z^k|\le1\) gives \(\cos(\phi-k\theta)\ge r/2>0\). Choose the representative \(\phi\) in \((5\theta-\pi/2,\pi/2)\); the positivity constraints at \(k=0,5\) justify this common interval. The minimum cosine among the six rays is at an arc endpoint. If \(|p-z^k|=1\), some arc endpoint must therefore be a diametral neighbor of \(p\). In fact an internal neighbor cannot realize the minimum since \(|\phi-k\theta|\) is strictly smaller than the greatest endpoint deviation at any internal k. Reflect so the contacted endpoint is \(k=0\). The negative choice of \(\arccos(r/2)\) for \(\phi\) would violate the inequality at \(k=5\), so \(\phi=\arccos(r/2)>\pi/3>5\theta\). Hence the six squared distances strictly decrease from the contacted endpoint. The other five use at least three of the five known nonunit lengths: each of the two unknown values can occur at most once in this monotone list. The checker below excludes every such endpoint contact at \(r<1\).

Now the diameter-cover assumption provides a diameter not incident to the origin, and by the first case it cannot meet an arc neighbor either. Its two endpoints \(p,q\) are extra points. The two extreme spokes \([0,1]\) and \([0,z^5]\) both cross \([p,q]\), because disjoint diameter segments cross. The arguments of \(p,q\) lie in the same common interval above, in which the side of a spoke line is determined by the sign of the difference of the arguments. Opposite sides of both spokes therefore put one argument below 0 and the other above \(5\theta\). For the latter, the six distances to the arc anchors strictly decrease and are all less than one. They include at least four known short lengths. The checker excludes such a monotone point too, finishing the full-progression case.

## Exact four-incidence check

For three strictly ordered indices \(i<j<k\) with prescribed squared distances \(d_i,d_j,d_k\), use \(p,q=\overline p\) as two coordinates and put \(a_\ell=z^\ell,b_\ell=z^{-\ell}\). Subtraction gives the linear equations
\[
 \begin{split}
 (b_j-b_i)p +(a_j-a_i)q&=d_i-d_j,\\
 (b_k-b_i)p +(a_k-a_i)q&=d_i-d_k .
 \end{split}
\]
Their determinant \(\Delta\) is nonzero at a legitimate phase: the three distinct circle anchors are not collinear. Let \(U,V\) be the Cramer numerators for \(p,q\). The absolute equation and any fourth prescribed short value \(d_\ell\) then require
\[
 \begin{split}
 UV-\Delta((d_i-1)\Delta+b_iU+a_iV)&=0,\\
 (d_i-d_\ell)\Delta-(b_\ell-b_i)U-(a_\ell-a_i)V&=0.
 \end{split}
\]
These are integer Laurent polynomials in z. Their common factor is computed exactly after clearing powers of \(z\ne0\). The checker removes only verified factors of \(z^m-1\), \(m\le30\), which have no phase in the allowed interval, and factors vanishing at \(UV-\Delta^2=0\), which would give radius one. It verifies the integer factorizations recompose and the cyclotomic divisibilities hold. When a norm equation is an identity the checker allows it unless the unit-radius equation is also an identity, and otherwise starts from the fourth equation. No modular calculation or numerical phase test is needed.

For contact enumerate the initial unit plus two later short values and then a further short hit, requiring strict decreasing order. For crossing enumerate four increasing indices and four decreasing labels from the five short values. The exact results are:

| Case | Initial choices | Norm identities, all unit-radius | Norm rows after phase filtering | Rows with a fourth hit | Fourth hits before radius filter | Survivors |
|---|---:|---:|---:|---:|---:|---:|
| Contact | 100 | 0 | 100 | 19 | 45 | 0 |
| Crossing | 75 | 24 | 36 | 0 | 0 | 0 |

**Replay.** With Python 3 and SymPy, run `python diameter-degree-six-ap6.py | diff -u diameter-degree-six-ap6-replay.txt -`. The output splits the identity column into total identities and identities of unit radius.
