# Index-zero local correction audit

26 December 2026. I checked the 166-line zerolocal.tex against the
preceding critical results. I first derived an alternative proof of
the large-shift estimate by grouping times according to the product.
The written proof using the later product coefficients passes. I
found no blocking gap. My role in developing the preceding converse,
slow-variation characterization and earlier infinite-product estimate
means those inputs should be independently reviewed.

## Checks on the proof

* Lines 28–54. The critical first-moment tail assumption gives
  \(j h_j\to0\) and \(a P_j B_0(j)\to1\). Telescoping the single
  decrement and summing \(h_i^2=o(1/i^2)\) yields
  \(\sum_{i\ge j}q_i=o(1/j)\). Hence \(A>0\) and
  \(f_j(k)\le H_{j+k-1}(j+k)=D(j+k)\), whose tail sum is \(o(1/l)\).
  Truncation of each factor above time \(h\) therefore costs a bounded
  exponential for degrees through \(h\), even without any positive
  power in the product. In the normalized product with constant
  terms one, the cost of at least one positive site from times
  \(j\ge n\) is bounded by \(C/n\) times the partial coefficient sum
  through \(h\). The normalization changes by \(o(1/n)\).
  This checks \(|R_n(h)-R_\infty(h)|\le C P_{h+1}/n\).
  For fixed \(c,C>0\), first-moment mass in \([cK,CK]\) is
  \(o(B_0(K))\) by slow variation, including atoms at endpoints by
  slightly enlarging the interval. Above \(CK\), weighting by \(1/v\)
  costs at most \(B_0(CK)/(CK)\). Taking \(C\) large proves the
  claimed little-oh bound, enough for absolute error in replacing
  \(R_\infty\) by \(R_{\lfloor K/4\rfloor}\) in \(J(K)\). Original
  zero probabilities at level \(j\) only require initial values
  through \(j\), and positive sites through height \(h\) need only
  initial values through \(h+j\).
* Lines 56–67. Taking \(\delta<c/12\), the mean of the total sibling
  sum from \(j\) to \(l-1\) is \(l-j\le2\delta K\). With probability
  at least \(1/2\) this sum is at most \(cK/3\). On the same event for
  every starting \(k\ge cK\), the intermediate designated value is at
  least \(k-(l-j)\), greater than every sibling. All weights are one.
  The terminal value \(k+S-(l-j)\) is distinct for each \(k\) with
  the sibling array fixed. Summing the largest-child identity over
  terminal values therefore gives the required lower bound on their
  total by \(\frac12(P_l/P_j)\sum_{k\ge cK}f_j(k)\).
  Since the terminal mass is \(o(1/K)\) and \(P_l\sim P_K\),
  the estimate is uniform in the earlier time \(j\).
* Lines 69–104. After removing a differentiated factor the remaining
  product is bounded coefficientwise by the full product divided by
  that factor's strictly positive constant term. The mass of the
  later product is \(P_n/P_{j+1}\), and its partial mass through \(s\)
  is at most \(C P_{j+s+1}/P_j\) by the same truncation as above.
  For \(k\le s\), the indices \(v=i+k\) with \(i>j\) are distinct and
  \(k\le\min(v,s)\). The final Potter estimate follows from
  \(P_{j+s+1}\min(1,v/s)\le C P_v\) for \(v>j\). If \(v\ge s\)
  then \(j+s+1\le2v\); otherwise \(j+s+1\le2s\) and the factor
  \(v/s\) absorbs the Potter exponent \(1/2\).
  Interchanging the two sums in the estimate for \(T_j\) gives
  \[
    P_K^{-2}\sum_{v\ge1}P_vD(v)
                      \sum_{j<\min(v,K)}P_j.
  \]
  The part \(v>K\) is bounded by summing dyadic tails of \(D\)
  with the Potter exponent \(1/2\). For \(v=i+1\le K\), the positive
  weights \((i+1)P_{i+1}^2\) have increments \(O(P_i^2)\) since
  \((i+1)h_i\) is bounded. Summation by parts drops a nonpositive
  endpoint term. The square term satisfies
  \((i+1)P_{i+1}^2 h_i^2\le C P_i^2 h_i\), and
  \(\sum_{i<K}P_i^2 h_i\le C P_K^2\) by product increments.
* Lines 106–145. For \(S<K/4\), taking \(\delta<1/6\) makes every
  designated value strictly larger than all siblings. For shifts
  between \(K/4\) and \(K/2\), the unweighted contribution is already
  \(o(K^{-2})\) by the initial tail and the derivative bound.
  At a first backward crossing of \(K/2\), either a selected summand
  is at least \(K/4\), or the selected unordered pairs contribute
  at least \(K^2/16\). With later sum \(s<K/2\), the designated value
  is at least \((K-j-s)/m\ge K/(3m)\). The factors \(P_n/P_j\)
  in the conditional identity exactly cancel the sibling normalizers
  \(g_j^a P_n/P_{j+1}\), giving the displayed unnormalized tuple
  expression. Once the current tuple is fixed there is only one
  possible \(s\). The product mark has zero contribution at \(s=0\);
  otherwise \(sB_{j,n}(s)\le C P_K/P_j\), and the sibling first moment
  is uniformly bounded, yielding \(C\epsilon_K/K\) per time. For
  a single large mark and \(s>0\), two intermediate tails and
  the \(T_j\) sum give \(o(K^{-2})\). The \(s=0\) case is genuinely
  separate. For \(d\ge1\) positive siblings, the ordered shifted
  labels determine \(j\) through their sum \(K+dj\). Two labels are
  large and each of their sums costs \(o(1/K)\) by the held bound.
  The other finitely many factors cost bounded total sums. This
  confirms the required absolute error on the large-shift event.
* Lines 147–165. For \(n\le\delta K\) the error in using the infinite
  product is \(o(1/(nK))\), sufficient after multiplication by \(n^2\).
  For \(n>\delta K\) start at \(l=\lfloor\delta K\rfloor\). Each
  later meeting tuple is counted at most once per arity. Its factors
  all lie above \(l\) in the held envelope, so total increments are
  \(o(K^{-2})\). The product ratio differs from one by \(o(1/K)\),
  and the early mass is \(o(1/K)\). This establishes the uniform
  additive error also along sequences where \(J(K)\) diverges.
  For a vanishing survival limit the nonnegative drift argument
  excludes every region \(n a h_n\ge\epsilon>0\) at sufficiently large
  times. The site \(K=n+1\) then forces \(J(K)\to0\) because
  \(f_n(1)\le m q_n\). The converse follows by direct summation.

## A different check of the large-shift bound

One can also adapt the two-mark argument by grouping times by the
product size. Take nonempty blocks \(I_L=\{0\le j<n:L\le P_{j+1}<2L\}\)
for dyadic \(L\), with first time \(l\) and one past the last time
\(u\). Set \(W_L(v)=\mathbf1_{v>l}H_u(v)\), with held values.
This has bounded mass and first moment. For frozen labels the latter
uses \(\sum_{i=l}^{u-1}(i+1)q_i=O(1)\) by summation by parts against
\(i+1\) and the bounded sum of \(h_i\) on a product block. For active
labels it follows by criticality and \(u h_u=O(1)\).
Take \(e_L=c(L/P_K)^\theta\) with \(0<\theta<1/2\) and a sufficiently
small fixed \(c>0\), so \(\sum e_L<1/2\). Potter bounds imply
\(u/K\lesssim L/P_K\). Hence \(u/(e_L K)\) is uniformly small for
\(n\le\delta K\) with \(\delta\) small, since
\(u/(e_L K)\lesssim (u/K)^{1-\theta}\). Also
\(\inf_L e_L K\to\infty\) by slow variation.

Apply the two-mark decomposition on these blocks. In the unnormalized
output the conditional multiplier costs \(O(P_K/L)\). On the first
mark, one designated label is at least \(K/(3m)\), and one sibling
label at least \(e_L K/(2a)\). Their envelope sums cost respectively
\(o(L/(K P_K))\) and \(O(L/(e_L^2 K P_K))\) by the intermediate
tail estimate at scales \(K\) and \(e_L K\), the latter using
\(P_{e_L K}\gtrsim e_L P_K\) with integer rounding. Each tuple is
counted at most once as in the positive-index proof. The first mark
therefore costs
\(o(K^{-2}(L/P_K)e_L^{-2})\) uniformly on blocks. For the second
mark use the same large designated label, a bounded sibling first
moment, and expected sum of later siblings on the block at most \(u\).
This gives \(o(K^{-2}(u/K)e_L^{-2})\), no larger than the preceding
order by the Potter estimate. Summing over dyadic \(L\) costs
\(o(K^{-2})\) since \(1-2\theta>0\). This confirms the large-shift bound
independently of the estimates involving \(T_j\).
