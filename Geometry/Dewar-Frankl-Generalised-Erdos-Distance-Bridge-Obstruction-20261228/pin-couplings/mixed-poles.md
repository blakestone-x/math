# Thin rectangles with different denominators

**28 December 2026 · Proposed proof for independent review**

[Grid guide](README.md) · [Thin rectangles](thin-squares.md) · [All powers](all-powers.md) · [Checks](check_mixed_poles.py) · [Output](mixed-poles-results.txt)

## 1. A separate denominator for each piece

Let $K$ be an imaginary quadratic field of absolute discriminant $\Delta$. Write $[m]=\{0,\ldots,m-1\}$. In some similarity coordinates let
$$
 P\subset\bigcup_j (a_j+b_j[m_{j1}]+c_j[m_{j2}]),\quad
 a_j,b_j,c_j\in K,\quad b_j,c_j\ \text{independent over }\mathbb R .
$$
Put $N=\sum_j m_{j1}m_{j2}$, $n=|P|\ge2$, $L=\log(2N)$, $W=\log L$. Fix $A,C\ge1$, $0<\beta<1/2$. Assume
$$
          n\ge N/L^A,\quad \min_{j,h}m_{jh}\ge N^\beta,\quad
                               \Delta\le L^C .
$$
Use only rational primes $p$ splitting in $K$, with the two projections $s\mapsto s_1,s_2$ to $\mathbb Q_p$ and orders $v_h(s)=v_p(s_h)$. Normalize $v_p(p)=1$ and $v_p(0)=+\infty$. For each $j,p$ set
$$
 T_{jp}=\begin{pmatrix}(b_j)_1&(c_j)_1\\(b_j)_2&(c_j)_2\end{pmatrix}.
$$
It is nonsingular by real independence. Take $t_{jp}$ the least nonnegative integer such that multiplying both coordinates of $a_j$, all entries of $T_{jp}$ and all entries of $T_{jp}^{-1}$ by $p^{t_{jp}}$ makes them integral at $p$. Assume
$$
         \prod_p p^{t_{jp}}\le L^C \quad\text{for every }j,\qquad
         \prod_{p,h}p^{\max(0,v_h(d))}\le N^C
                        \quad(0\ne d\in P-P).                              \tag{1}
$$

**Claim.** Write $D_x(P)$ for the number of distinct positive distances from $x$ into $P$. Under these assumptions
$$
               \sum_{x\in P}D_x(P)\gg_{A,C,\beta}
                                    n^2/\sqrt{\log(2n)} .                  \tag{2}
$$
There is no joint denominator bound in (1). For example in $K=\mathbb Q(i)$ one can use arbitrary rational step matrices with each entry of height at most $L^H$ for fixed $H$, and shifts with numerators of size at most $N^H$ and denominators at most $L^H$. The hypotheses on orders then hold for a suitable $C=C(H)$ by taking products of the individual denominators, using the inverse matrix formula and bounding the norms of cleared differences. The same example works in the basis $1,\sqrt{-d}$ for squarefree $d\le L^H$ by including the two basis projections and their inverse in this calculation. At split primes the two basis projections form an integral matrix with determinant $-2\sqrt{-d}$, whose valuation is zero except possibly at two.

One can have far too many denominators to clear them jointly. For instance take one piece per split $p\in[(\log M)^2,2(\log M)^2]$ with both sides $M$ and step pair $1/p,i/p$. Separate the pieces by integer translations of spacing $3M$. For large $M$, $\log N\sim2\log M$ and the product of those primes grows faster than every power of $N$ by the prime number theorem in progressions. All the conditions hold at full density, and (2) also allows arbitrary thinning down to the stated threshold.

We use [Thin rectangles](thin-squares.md) (TR) with its dependencies as proposed arguments. At small primes we replace the uniform reference on a whole side by a uniform law on a cell. The new obstruction at middle primes is that the orders can have opposite signs, with their sum zero. Even knowing the length may then give no information on which primes occur. We construct a bounded list at the pin to handle those cancellations.

## 2. Small-prime labels

Assign each site to one piece, and use the notation and choices of TR §§2,4–7 except as specified below. Take $\delta=n/N$, $B=L^{2/5}$, $Z=L^{A+C+4}$, $X=N^\theta$. This increases the lower threshold on the free tests by only a fixed power of $L$. We are always in the small-discriminant case, using a discriminant exponent larger than $C$ in TR. At $p>Z$ every piece is integral with both projections primitive since $t_{jp}=0$. Hence TR (4) for the free tests holds, including the same estimates on index classes modulo integers supported through $B$.

At $p\le B$ set $s_p=\lceil CW/\log p\rceil$. Use the common coordinates
$$
                        \pi_{ph}(x)=p^{s_p}x_h .
$$
The coarse labels $c_r$ in TR §4 now record these coordinates modulo $p^r$. The shift and step projections are integral, and for all pieces the image of the step map on $\mathbb Z_p^2$ in these coordinates contains $p^{2s_p}\mathbb Z_p^2$. Indeed $(p^{s_p}T_{jp})^{-1}p^{2s_p}$ has integral entries. Start the doubling of $r$ at
$$
                   r_0=\lceil 100(A+C+2) W\rceil
$$
and continue up to $L^{2/5}$. At each depth $r\ge r_0$ the next $r$ digits on both sides jointly are uniform in the reference law of a fixed piece given its coarse coordinates. This follows from the image inclusion and equal coset sizes. As in TR, this statement is on uniform index residues, with the Chinese remainder theorem giving independence across primes. For one pin fixed, in any original box the fraction with either prescribed projection modulo $p^r$ is $O(p^{2s_p-r})$, by counting index residues. The total deletion in TR (6) at any selected depth $k\ge r_0$ is therefore still $o(L^{-3})$ since $\delta^{-1}\le L^A$. Orders here are the orders of the scaled coordinates of the displacement.

The KL bound, choice of $k$ by averaging over doublings, likelihood cutoff and index-class trimming in TR §4 carry over without change. In particular with $Q=\prod_{p\le B}p^k$ the two inputs use subsets of density at least $\delta/8$ in index classes modulo $Q^2=N^{o(1)}$. The original coarse label law $\mu$ is used for the scores.

### Exceptional scales

We verify the changed part of TR §6. At $p\le B$, on any piece with $t_{jp}=0$, the reference marginal on each side is uniform on the cell
$$
                  p^{s_p}\mathbb Z_p\bmod p^k .
$$
For a uniform site of $P$ write $e_p$ for the probability that its assigned piece has $t_{jp}>0$. By (1), $\sum_p e_p\le CW/\log 2$. Write $I_p$ for the expected KL cost for the joint symbol at $p$ conditional on earlier symbols and the piece, relative to the reference for that piece. Then $\sum_{p\le B}I_p\le AW+\log2$ by TR §4.

On either side let $d_p$ denote the counting $\ell^1$ distance from the conditional marginal given just earlier symbols to the indicated uniform cell. Then
$$
                           \mathbb E d_p^2\ll I_p+e_p .
$$
Indeed use convexity of squared distance in the mixture over pieces. On a good piece use Pinsker and projection, and on another piece use the bound four. A far history from TR §6 has $d_p>p^{-1/10}$ on some side, since the indicated reference is a cell. For a cut at any depth the reference mass of the chosen residue is zero, one or at most $1/p$, by nesting of cells. If both it and its complement have actual mass at least $\eta=R^{-0.04}$, then $\mathbb E d_p\ge\eta-1/p$ on that side. This also applies when those masses are witnessed on the restricted ball since they are absolute masses. Thus at each of the $R^{0.8}$ exceptional primes of a witnessing scale $R$ we have $I_p+e_p\gg R^{-0.24}$. Again $R^{0.56}\ll_{A,C} W$ and the thresholds of TR §6 fit below $B$.

## 3. Middle primes with zero total order

Call $B<p\le Z$ middle primes. For a retained class $E$ in piece $i$ let $\mathcal D_E$ be the middle primes with $t_{ip}>0$. Then
$$
          |\mathcal D_E|\le 5C/2,\qquad t_{ip}\le 5C/2\quad(p>B)
$$
by (1). Use unscaled orders $j_h=v_h(y-x)$ here. Consider each ordered pair of retained classes $E,F$ with $x\in E$ the pin, $y\in F$ the target. All probabilities for this pair are normalized by $|E||F|$. The free sieve consists of the tests $j_1=0$ on $Z<p\le X$, with density factor $\Omega_f$ as in TR §2.

All class-pair estimates here precede deletion of the diagonals and the high small-prime orders of TR (6). These last losses are paid globally in §4. As in TR §5 the passing fraction is $\gg\Omega_f$. On the middle primes outside $\mathcal D_E\cup\mathcal D_F$ both projections are primitive and both orders nonnegative. TR (3)–(4) lets us require at most a bounded number of positive entries on these primes, losing an arbitrarily small constant times $\Omega_f$ by taking the bound large. We may also require $|j_h|\le J$ on **all** middle primes for a sufficiently large fixed $J=J(A,C)$. Indeed the lower bound follows from $j_h\ge-5C/2$. For the upper bound, every row of $T_{ip}$ has some entry of order at most $t_{ip}$ by multiplication by the inverse. This remains so when the index steps are multiplied by $Q^2$. Thus holding one site fixed and varying a single index bounds the unsieved fraction reaching $J$ by
$$
       O\left(\delta^{-1}\sum_{p>B} p^{-J+\lceil5C/2\rceil}\right)
                     =o(L^{-3})
$$
for large enough $J$. We used only moduli at most $Z^{J+\lceil5C/2\rceil}$ on the boxes before extending the sum. Diagonals may be deleted separately by TR (6).

### A bounded list depending just on the pin class

Choose a small constant $\xi>0$. Enlarge $\mathcal D_E$ to $\mathcal L_E$ by adjoining every middle prime outside $\mathcal D_E$ where one residue on one side modulo $p$ has probability at least $\xi$ for uniform $x\in E$. Then
$$
                          |\mathcal L_E|\ll_{A,C,\beta} 1+\xi^{-2}.
$$
Indeed each new prime contributes at least $\xi^2$ to the sum of collision probabilities on $E\times E$ outside $\mathcal D_E$. This sum is bounded by TR (3) applied with $S=Z$, dividing by $(2/5)W$.

At a middle prime outside $\mathcal L_E$ the only way to have $j_1+j_2=0$ with the two orders nonzero is to have $p\in\mathcal D_F$ and $v_h(y-x)\ge1$ on some side. Fix $p\in\mathcal D_F\setminus\mathcal L_E$ and one side. For any $y$ the last event has probability at most $\xi$ over $x$. Indeed $x_h$ is integral, so the event is empty for nonintegral $y_h$ and otherwise requires one residue.

The cost **after** the free tests is at most
$$
                      2\xi\Omega_f+O(\Omega_f/(\delta Z)).                 \tag{3}
$$
To see this let $U_f$ be the upper sieve of TR (4) and $H$ the indicator of $v_h(y-x)\ge1$. Write this latter test as
$$
                     p^t(y_h-x_h)=0\bmod p^{t+1},
                 \qquad t=\lceil 5C/2\rceil.
$$
Both scaled inputs are integral affine forms on the two index boxes. The character expansion of $H$ is an average of $p^{t+1}$ products of one phase per input. For **each** such product bound its expectation against $U_f-\bar U_f$ by $O(\Omega_f/(\delta Z))$ as in TR (4). The phases merely multiply the two input arrays by functions of modulus one, preserving their squared norms in the Gram estimate. Frequency injectivity is needed only among the free sieve frequencies. Thus the bound holds for the average, even if the auxiliary projection at the target is imprimitive. The mean term contributes at most $2\xi\Omega_f$, proving (3).

There are at most $5C$ such tests on the pair of classes. Choose $\xi$ sufficiently small and delete all their hits. The passing fraction is still $\gg\Omega_f$ on every ordered pair. This deletion is directed. The comparison upper bound only uses a free-sieve upper estimate on the input pair, valid in either orientation before these deletions.

## 4. Grouping and completion

For a fixed pin $x$ and squared length $l>0$, record both orders at every middle prime. On each remaining arm, only boundedly many middle primes have a nonzero entry, by the first paragraph of §3 and the bound on the two exceptional lists $\mathcal D_E,\mathcal D_F$. At any prime with $v_p(l)\ne0$ this entry is compulsory, since $j_1+j_2=v_p(l)$. At a prime with $v_p(l)=0$ the entry is possible only inside $\mathcal L_E$, fixed by the pin. Each entry has at most $(2J+1)^2$ possible order pairs. Hence there are boundedly many records per pin and length. Above $X$ the orders are nonnegative and (1) bounds their sum by $C/\theta$ as in TR. In $(Z,X]$ the free test fixes both orders given the length.

Group the arms by these records. For comparisons in a group, the unscaled order changes are supported through $B$. At each such prime subtracting two **scaled** orders gives exactly the unscaled difference. The common local factors cancel in $z=x+u(y-x)$. Consequently the denominator ideal norm $q(u)$ divides $Q$ as in TR (7), and the required input and output digits are covered by the coarse and fine labels of §2.

Now apply TR §§6–7. More explicitly, the lower bound after free and middle tests is uniform per class pair, so the label selections have the same reserve up to constants. In the upper integral TR (9), use just the free upper sieve on those classes. Section 2 supplies the same domination of the extra digits by a constant times Haar probability, with the original coarse laws. The truncation of the scaled orders below $k$ loses $o(L^{-3})$ before any weighting. The exceptional-scale bound and the discriminant cutoff in §2 allow the same parameter choices, including $Y<B$. Thus the interval and fixed cases of TR §7 give (2), since the number of groups is bounded uniformly. No cost from the number of distinct lists $\mathcal L_E$ is incurred.

## 5. Tests and remaining question

[The diagnostic](check_mixed_poles.py) and [saved output](mixed-poles-results.txt) check opposite signs on rotations of one length, the effect of heavy pin residues, an imprimitive character expansion and conditional lifts. They cannot establish the analytic estimates. This extension still needs the small budget per piece in (1). A natural next case is a common step pair with shifts of polynomial height whose denominators contain many distinct middle primes. The fixed bound on the number of tests in (3) then disappears. The sharp unrestricted estimate in [Erdős 604](https://www.erdosproblems.com/604) remains open.
