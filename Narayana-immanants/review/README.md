# Independent checks of the Narayana immanant proof

**12 December 2026 · Internal mathematical review.** I found no counterexample or fatal proof gap in Theorem 1, the tridiagonal factorization, the transfer to Hankel matrices or the three-parameter corollary. This verdict assumes the published basis and positivity results below. The review supplies two separate finite calculations. It does not establish priority or provide a proof-assistant verification.

## Alignment with the original question

[Li, Li, Yang and Zhang, Conjecture 5.1](https://arxiv.org/pdf/2107.10608#page=17) ask about coefficientwise nonnegativity for irreducible immanants on strictly increasing index lists. Theorem 1 implies this by determinant comparison and permits repetitions. The partial results described on page 1 match [Fang's abstract](https://hexagonmath.org/2612.01171v1).

## Repeated indices and basis normalization

The most sensitive point is equation (4). [Skandera and Lambright](https://dmtcs.episciences.org/articles/2703/download) use one-line words and multiplication on positions on the left, as can be seen in (27)–(30). With ordinary composition on row-to-column functions, the row stabilizer acts on the right and the column stabilizer on the left. This reverses the written order of the two parabolic subgroups, retaining the same permutations as one-line arrays. The opposite multiplication convention preserves the Kazhdan–Lusztig columns by the Hecke anti-involution fixing each simple generator.

The longest array within a matching table must decrease on each repeated row block, since interchanging an ascending pair increases its inversion count without changing the table. Its inverse must decrease on each repeated column block. Together these conditions uniquely force the array in the proof. The natural Hecke vector in (33) specializes to a sum over the distinct permutations of the double coset, each exactly once. No stabilizer factor enters. The duality of (52) therefore identifies the same tensor in two pairs of dual bases, giving (4). This includes the single-table case in which all rows agree, where the group factor is the full symmetrizer.

Here are the exponents under $q^{1/2}=v^{-2}$.

- Equation (20) agrees with [Zhang, (3.1)–(3.4)](https://arxiv.org/pdf/math/0510288#page=8), including the sign of the correction term.
- Sorting the word of the longest array moves precisely $R-E_A$ distinct-column pairs in equal rows. The resulting factor on $Z^A$ is $v^{-2(R-E_A)}$. Dividing by Zhang's normalization $v^{-R-C+2E_A}$ leaves $s=v^{C-R}$, constant over the component.
- Equation (34) scales ordinary bar by $s^2$. If $u=s^2\overline u$, then $s^{-1}u$ is invariant under ordinary bar. The correction ideal in (47) becomes $v^2\mathbb Z[v^2]$. A strict increase in Bruhat order weakly lowers every northwest count. For distinct tables, at the first differing row-major entry the corresponding northwest difference is exactly that entry difference. This gives the required triangular order. Thus [Zhang, Theorem 3.2](https://arxiv.org/pdf/math/0510288#page=9) identifies the normalized element. At $v=1$ the common scalar is one.

For the final character comparison, [Haiman, Lemma 1.1, its proof and (8.12)](https://math.berkeley.edu/~mhaiman/ftp/heckeimm/jams1.pdf) give both the sign specialization and the needed nonnegative structure and character coefficients. The conjectural statements on other characters in that paper are unnecessary.

## Quotient and factorization

For two northwest and southeast corners $(i,j),(s,t)$ with $i<s,j<t$, the crossed differences $t-i$ and $j-s$ are respectively larger and smaller than both original differences $j-i,t-s$. A forbidden original corner forces a forbidden crossed corner. All straightening steps therefore preserve the span of words with a forbidden factor. Conversely every ordered monomial containing such a factor is in the generated ideal. The surviving ordered monomials are linearly independent in the quotient. Reversal preserves the ideal. Unitriangularity on this quotient follows by projecting (3.8)–(3.9) of Zhang. A nonzero bar-invariant combination with coefficients in $v\mathbb Z[v]$ would have a largest term with a nonzero invariant coefficient in that ideal, impossible.

For $z=Z_{i,i+1}$ a northwest or southeast commutator correction containing $z$ in the original pair always has a crossed corner with difference at least two. The other pairs outside that row and column commute already. The left insertion crosses $r_i-a_{i,i+1}$ same-row factors and the right insertion crosses $c_{i+1}-a_{i,i+1}$ same-column factors. The normalization change adds $r_i+c_{i+1}-2a_{i,i+1}$ to both exponents. Their net values are $c_{i+1}-r_i$ and its negative, including when the inserted variable already has positive exponent. For $Z_{i+1,i}$ the left exponent is $r_{i+1}-c_i$. Adding a fixed unit preserves lexicographic comparisons, so the triangular uniqueness argument applies.

The diagonal step can be done entirely in the full quantum algebra before projection. Order-preserving deletion of all zero rows and columns preserves every defining relation on the retained labels. It also preserves the fixed-margin basis characterization. Apply [Zhang, Proposition 3.6](https://arxiv.org/pdf/math/0510288#page=12) on the retained square, subtract one on its diagonal, and repeat. No simultaneous sorting of rows and columns is valid or needed. After specialization and evaluation on a tridiagonal matrix, a disconnected principal determinant splits into the determinants on its consecutive components.

## Transfer and moments

A permutation $u$ assigning the slots of the sorted intermediate list to the rows forces the subsequent permutation to be $wu^{-1}$. Thus the product is in the order $\mathcal F_Y\mathcal F_X$. Every fixed intermediate assignment has precisely $\prod_b m_b!$ such lifts. In (6), for a fixed final permutation the first $a$ images specify the injection into the $b$ zero-index column slots. The remaining $b-a$ slots can be filled in $(b-a)!$ ways, each forcing the second factor. The argument covers $a=0$, $a=b$ and all repeated-column cases. For $a>b$ every summand vanishes.

The last row of $O_{n-1}$ reaches height at most $n-1$, so the displayed rectangular restriction of $P$ in (7) includes every one-step extension needed. Likewise in $H(P)_{ij}$ the intermediate height is at most $\min(i,j)$. On folding integer walks, each nonzero excursion ends with one step $1\to0$. Sign reversal preserves its weight because each excursion has as many rises as falls. The factor two therefore belongs at $P_{10}$, with no factor on a level step at zero.

For the boundary extension put $d=a+bt$, $u=ct$, $s=1+t$. The first three nontrivial moments are $d,d^2+u,d^3+2du+su$. The shifted two-by-two determinant is $u(ds-u)$, giving the asserted upper bound on $c$ when $c>0$. At $c=0$ it adds no constraint. The two parameter substitutions agree with [Li et al., Theorem 4.3](https://arxiv.org/pdf/2107.10608#page=16).

## Independent finite tests

Both files use Python 3.10+ with the standard library and import no manuscript code.

~~~sh
python3 -B bar.py | diff -u bar.txt -
python3 -B numerical.py | diff -u numerical.txt -
~~~

[Quantum check](bar.py) · [Output](bar.txt) · [Group and character check](numerical.py) · [Output](numerical.txt)

The first check reconstructs the triangular basis by straightening reversed words in the quotient. If a pending correction coefficient has to satisfy $p-\overline p=r$ with $p\in v\mathbb Z[v]$, take the positive powers of $r$ after checking its antisymmetry. It compares the result at one with (5) on 20,008 band monomials and four additional diagonal supports. It also checks **87,844 insertions** on the left and right with $v$ still indeterminate.

The second check compares permutation coefficients of products for signed integer matrices on 273 list pairs and verifies the prepended-row identity on 811. Deliberately reversing the factors fails in each tested order from three through five. The same program checks the moment recurrence through order 50 and the immanant inequality in 132 shape/list cases through order seven, using Murnaghan–Nakayama characters computed by direct rim-strip removal.
