# Eighth-term tail audit

**PASS · 12 December 2026 · revised carry search · external review pending**

The revised manuscript and programs support the proposed formula for every integer $h\ge 15000$, conditional on the project's earlier formulas for the first seven terms. The cutoff is sufficient. The proof does not locate the last exception below 15000.

## A defect found and corrected

The first draft restricted the current coefficient to $[-h,h]$ before a lower carry had finished changing it. That inference was unjustified. The revised fifth page bounds the entire carry vector first, then permits $[-h-100,h+100]$ on a provisional coefficient. I checked the new norm estimate, the positive diagonal and the extrema of the ratios of affine functions. The archived output now records 252,548 one-copy and 100,880 two-copy choices at the target, plus 206,520 one-copy choices at the smaller witness. Each search has zero survivors.

The additional [verifier](verify.py) replaces that exclusion argument with a separate one. It imports the basis and digit constructors, independently validates the old-weight relations using the ordinary polynomial tables, and uses no exclusion, forward-difference or coverage routines from the source package.

For $h=H+600j$ bound each affine function $f(j)=f_0+f_1j$ relative to $h$ by $U(f)=\max(|f_0|/H,|f_1|/600)$. For a positive diagonal take the minimum of the corresponding two ratios, denoted $L_i$. Put $K=\max_i|z_i|$. In descending order form

$$
 A_i=\frac{1+U(md_i)+\sum_{k>i}U(B_{ik})A_k}{L_i},
 \qquad
 C_i=\frac{\mathbf1_{i>1}/H+\sum_{k>i}U(B_{ik})C_k}{L_i}.
$$

The final bound $|D_i|\le h$ and the pending term $-z_{i-1}$ imply $|z_i|\le A_i+C_iK$ by induction. Rational arithmetic proves $\max C_i<1$ and $K\le\max A_i/(1-\max C_i)<19$ for all 1,800 rays. The verifier tries every carry from $-19$ to $19$. Each finalized affine coefficient splits the interval of possible $j$ by sign. Subtract its magnitude from the corresponding remaining budget. A provisional coordinate must fit the resulting interval of budgets enlarged by 19 on each side. This search excludes every ray, including the smaller witness at multiplicity one. The signed subdivision is independent of the manuscript's subset test.

## Coverage and the integer minimum

- Cancelling common terms leaves the two budgets $h$ and $h-m$. Padding with zeros gives sufficiency. The six relations generate the integer kernel by their successive $-1$ entries. Eight separate evaluations on each ray verify the polynomial identities with the old ordinary tables, since their degrees are at most seven.
- The model input check recomputes all 600 residue assignments, the active contact signs, all increments and the complete error multisets at the large starting orders. The quantity $600B-hA$ is constant along each ray, including the negative entries on the subdiagonal.
- In the box cover, $z_6\le m$ and $q\ge1$ prevent negative cost at the top. Including zero in each error hull makes multiplication by $15000/h$ safe for either error sign. Replacing $q$ by its candidate upper bound loses only coverage. A removed trial shift can never by itself certify a leaf. The closed midpoint subdivisions have no gap, and the program throws on unresolved boxes. The local leaves check all contacts, their strict lower signs and the inactive budget. The worst-case inequalities then imply all the active rows for a surviving digit vector. I reproduced the full C++ traversal under undefined-behavior sanitization as well as the normal build. I did not implement a second global subdivision algorithm.
- The digit minimization is over the unrestricted integer lattice satisfying those rows. In the eight-row case lowering slack five decreases digit six and preserves digit seven. In the seven-row case subtracting two from positive slack one when available decreases digit five and leaves the two higher digits alone. No additional box constraint is needed for either reduction. The equalities for digit seven, the inverse checks, both finite enumerations and the translation by the increment give the claimed minimum. Canonical digits compare in reverse lexicographic order, as required.

## Periods and signs

The ordinary polynomial identity was checked on eight different orders on each progression from those used for interpolation. I expanded each signed difference in ordinary powers of $h-H$, using the binomial theorem. All nonzero coefficients have one sign and the constant is nonzero. The wrap from residue 599 to zero is included. The eight coefficient periods are 30, 300, 300, 600, 600, 600, 600, 600. A putative different eventual period would equate constituent polynomials on infinite arithmetic progressions and therefore induce a cyclic symmetry. The value has least quasiperiod 600, and the sign pattern has least period 300.

The decrease classes are $0,4,10,14,20$ modulo 30 and eleven additional classes $23,58,73,88,103,109,173,208,223,238,253$ modulo 300. These are disjoint, giving density $61/300$. The negative control at order 95 confirms that naive backward extrapolation fails.

## Replay

From this audit directory inside the tail package, run

```sh
bash ../replay.sh > /tmp/eighth-replay.txt
diff -u replay.txt /tmp/eighth-replay.txt
python3 -B verify.py .. > /tmp/eighth-verify.txt
diff -u verification.txt /tmp/eighth-verify.txt
g++ -std=c++17 -O2 -Wall -Wextra -fsanitize=undefined -fno-sanitize-recover=all ../cover.cpp -o /tmp/cover-check
/tmp/cover-check < ../models.txt | diff -u ../coverage.txt -
```

The standard replay used the existing main-branch sixth and seventh tables. This review checks consistency of the inputs with those results and does not independently establish their greediness.
