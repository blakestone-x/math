# An explicit onset bound for the four-run phases

The classification in [four-run phases](https://github.com/blakestone-x/math/blob/67666328eed1961f72931e4b22afc6e710ab423d/Golden-permutation-patterns/four-run-phases.md) applies for every \(n=4m+d\) with \(m\ge 10^{14}\). This is a conservative uniform **certified cutoff**, not the smallest onset. The proof converts the leading-term argument into coefficient bounds; it does not enumerate permutations of those sizes.

Write \(t,\rho,\beta,C,M_o\) as in the phase analysis. Normalize the coefficient of budget \(m\) in a transfer by multiplying by \(\rho^m\). Superscripts identifying normalized coefficients are omitted below. We use \(1/8<\rho<1/6\) (since \(1.83<t<2\)).

## A quantitative transfer bound

In the order of the three ranks, write \(M_o(\rho z)=A+zB\), with \(A\) the strict upper triangular matrix of ones and \(B\) the lower triangular matrix of \(\rho\)'s including its diagonal. Put
\[
 H=(I-A)^{-1}=\begin{pmatrix}1&1&2\\0&1&1\\0&0&1\end{pmatrix},
 \qquad T=HB=\rho\begin{pmatrix}4&3&2\\2&2&1\\1&1&1\end{pmatrix}.
\]
The unrestricted normalized transfer coefficients are the entries of \(T^mH\). For \(u=(1,t^{-1},t^{-2})\), the matrix \(K_{ij}=T_{ij}u_j/u_i\) is stochastic. Every entry is at least \(1/t^4>1/16\) (check the displayed \(T\)); its total-variation contraction factor is at most \(\theta=13/16\), by taking out common row mass \(3/16\). Hence each coefficient \(f_m=(T^mH)_{ij}\) satisfies \(0\le f_m\le8\), and its limit satisfies
\[
 |f_m-f_\infty|\le8\theta^m.
\]
Indeed \(f_m=u_i\sum_k(K^m)_{ik}H_{kj}/u_k\), where the values being averaged lie in \([0,8]\). The same bounds hold for transposed and permuted orientations. Summing over both endpoints gives an unrestricted three-color coefficient bound 72. An unrestricted transfer on at most two colors has total coefficient mass at \(\rho\) less than 8, including both endpoint sums: the two-color inverse has denominator \((1-\rho)^2-\rho\ge19/36\) and the numerator entries are at most one. For one color the same bound is immediate.

For the two distinct orientations, let \(N\) be the entrywise geometric mean of \(M_+(\rho)\) and \(M_-(\rho)\). With \(s=\sqrt\rho\), it has right vector \((1,s,s)\) and left vector \((1,1/s,1/s)\), both of eigenvalue \(\eta=2s+s^2\). Direct substitution verifies this. Since \(s<81/200\), \(\eta<39/40\); both eigenvectors have largest-to-smallest ratio less than three. Thus the total normalized path weight of length \(j\) from any one start under \(N\) or \(N^\top\) is at most \(3(39/40)^j\). Summing over starts and lengths gives mass at most 360, for which we use the round bound 400.

## An explicit change-point error bound

For an orientation-changing merge, use the exact earliest-minimizer tests from the four-run proof. We have \(-2\le\kappa\le4\) and \(-3\le k=\kappa-D_b\le4\). If an outward segment ends at a violating edge, its accumulated reward relative to its starting reward is at most 8: the threshold differences are at most 7, the suffix starts in \(\{-1,0,1\}\), and a step is in \(\{-1,0,1\}\). Tilt its weight by \(\rho^{S/2}\), where \(S\) is the accumulated reward. The tilted transfer is \(N\) or \(N^\top\); removing the tilt on an offending segment multiplies its weight by at most \(\rho^{-4}<4096\). Hence the total normalized weight of offending segments of length greater than \(\ell\), from a fixed start, is at most
\[
 E_\ell=500000(39/40)^\ell.
\]
Use \(\ell=2000\).

For each choice of global endpoints, cut-edge colors, and direction, truncate the outward tests after \(\ell\) steps on each side. On one side, the normalized count of paths added by this relaxation at any budget is at most \(8E_\ell\): sum offending segment weights, then bound unrestricted continuations at each residual budget by eight. The other side has coefficients at most eight. There are at most \(2\cdot3^4=162\) configurations. After convolution, the integer shift \(\kappa\), and accumulation up to budget \(m\), their total error for \(m\ge4\) is at most
\[
 162\cdot2\cdot 8^2\cdot64\cdot2\cdot(m+3)E_\ell
 \ \le\ 2.7\cdot10^{12}(39/40)^{2000}m <10^{-6}m.
\]
The factors 64 and 2 use \(\rho^\kappa<64\) and \((1-\rho)^{-1}<2\). This counts all failures beyond the tested window, even if several occur.

For the truncated count there is also a uniform additive error around its double-pole leading term. On one side write \(f_m\) for its normalized coefficient and \(F\) for its limit. Both lie in \([0,8]\). For \(m\ge\ell\), no path shorter than \(\ell\) can contribute, and the tested segment of \(\ell\) steps has total weighted mass at most four (the full three-color Perron change of measure has endpoint ratio less than four). Its possible budgets are at most \(\ell\). The transfer bound therefore gives \(|f_m-F|\le32\theta^{m-\ell}\) there, so
\[
 \sum_{m\ge0}|f_m-F|\le8\ell+172.
\]
For two such sides, the convolution differs from \((m+1)FG\) by at most \(16(8\ell+172)\), using the bounds by eight and summing their deviations. Under the shift and cumulative weights above, the convolution error multiplies by at most \(64\cdot2\). Also
\[
 \left|\sum_{j=0}^{m-\kappa}\rho^{m-\kappa-j}(j+1)-\frac{m}{1-\rho}\right|<20
\]
by the finite geometric sum and \(-2\le\kappa\le4\). Multiplying this by \(FG\le64\) and the shift factor at most 64 gives a total per-configuration additive error at most \(16384\ell+434176\). All configurations together contribute below \(6\cdot10^9\). The true leading coefficient differs from the truncated one by at most \(10^{-6}\), by dividing the already uniform truncation bound by \(m\) and passing to the limits. Thus the normalized change-point count differs from its true leading term by at most
\[
 6\cdot10^9+2\cdot10^{-6}m.
\]

## Remainder terms and cutoff

All bounds in this table are on the **normalized** coefficient, with no factor \(m\) needed. Budget shifts and cumulative sums are included.

| Term | Uniform bound | Justification |
|:---|---:|:---|
| Four-run loss \(B\), after subtracting its exact leading term | \(10^8\) | Each \(B_i\) is a product of two unrestricted three-color transfers split at the first selected higher color, plus simple one-stage terms; the convolution bound above uses \(\sum_m8\theta^m<43\) in place of \(8\ell+172\). There are at most \(3^4\) endpoint choices per pair and only the two unit terminal/cut budget offsets. Each of the three pairwise intersections has at most six flag paths, with at most one three-color stage and at most three two-color stages; their total is bounded by \(3\cdot6\cdot72\cdot8^3\cdot2\). |
| Same-orientation and no-switch lifts | \(10^6\) | The whole-word budget in one of two normalized orientations differs by at most three from the candidate's budget. Use \(2\cdot72\cdot2\cdot\rho^{-3}\). |
| Intersection of opposite-direction lifts | \(5\cdot10^{10}\) | In the variable for the sum of the two budgets, normalize at \(\sqrt\rho\). The outer two geometric-mean stages have mass at most 400 each, and the middle shared stage has normalized coefficients at most 72. Two boundary corrections can lower the total by at most six; use at most four ordered-cut cases and \(4\cdot400^2\cdot72\cdot2\cdot\rho^{-3}\). These products sum over possible splits and endpoints, so no assumption of a unique witnessing cut is needed. |
| Noncanonical target words in the change-point count | \(10^8\) | A missing adjacent inversion gives a split; with the change point there are at most three subcritical stages on at most two colors. Count the two choices of missing inversion, two directions, and relative cut/split positions by a factor at most 16, and use \(16\cdot8^3\cdot2\cdot\rho^{-3}\). |
| Patterns with at most two runs | \(10^{10}\) | There are at most four consecutive constant-assignment pieces in any lift, each on at most two colors. Overcount by choosing independently one of at most \(4^2\) assignments per piece, at most four possible piece counts and two target run counts. Dropping the nonnegative crossing costs gives \(8\cdot16^4\cdot8^4\cdot2\). |

To interpret these product bounds: a subcritical factor supplies its entire normalized coefficient mass; at most one unrestricted factor supplies the uniform coefficient bound 72. The product counts all segment lengths, including every boundary placement. Geometric accumulation for budget at most \(m\) costs at most two, also in the variable normalized at \(\sqrt\rho\). Endpoints are either summed in the transfer mass bounds or explicitly bounded in the first row.

Combining the table with the quantitative change-point error gives, for every phase and remainder,
\[
 \left|\rho^m(D-S_\pi)-C(b_{\pi,d}-g_{\pi,d})m\right|
 \le 2\cdot10^{11}+2\cdot10^{-6}m.
\]
The minimum positive normalized algebraic gap in the phase table is greater than \(1/5\); this is checked at a rational isolating interval for \(t\). Since \(0<\mu\le1\), \(C\ge1/9\). Comparing a winning phase with a phase of strictly larger leading loss therefore gives a leading advantage greater than \(m/45\), and a two-sided error at most \(4\cdot10^{11}+4\cdot10^{-6}m\). For \(m\ge10^{14}\) the advantage is strictly larger. The tied phases remain equal by reverse-complement, independently of the cutoff.

For completeness one can also use a small explicit tail bound for excluding noncycling host words in this range. The quantitative minimum-update lemma for distinct subsequences loses at least \(\alpha_4^{n-8}\) at the first departure from cycling, where \(\alpha_4>1.9\) is the tetranacci root. In a cycling four-color word, any missing inversion admits a split with one color omitted on either side. The whole filtered prefix and suffix together retain at most \(3n/4+2\) positions, hence the union of the three bad-word sets has size at most \(3(n+1)2^{3n/4+2}<12(n+1)1.7^n\). The cycling score is at least \(D\) minus this count, while any noncycle's score is at most its distinct-subsequence count minus one. The loss \(1.9^{n-8}\) exceeds the stated bad-word bound for \(n\ge200\): check the exact rational inequality at 200 and note that the ratio \(1.9/1.7\) outruns \((n+2)/(n+1)\). Thus the onset bound also applies to **all** permutations with at most four increasing runs, not solely the 24 cycling words.

The [arithmetic checker](verify_four_run_effective.js) verifies the explicit conservative constants and cutoff inequalities with integers. The separate [algebraic phase checker](https://github.com/blakestone-x/math/blob/67666328eed1961f72931e4b22afc6e710ab423d/Golden-permutation-patterns/verify_four_run_phases.js) proves the leading gaps being used. Neither checker enumerates candidates at the cutoff; they verify the estimates above. This method only bounds the onset from above.
