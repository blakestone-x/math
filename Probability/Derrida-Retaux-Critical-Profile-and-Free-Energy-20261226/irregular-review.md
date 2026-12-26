# Regular variation and the irregular local correction

26 December 2026. I checked the 520-line revision of stable.tex against
the power-tail proof audited in [stable-review.md](stable-review.md),
and the 200-line irregular.tex. I investigated possible failures of
the proposed necessary and sufficient criterion before seeing its
written proof. I independently obtained the product bounds, the
necessity argument and an equivalent correction with a shrinking
cutoff. I supplied the coefficient asymptotic in renewal.tex and
suggested the estimate for the omitted strips. This review checks how
those steps fit the proof, and does not give independent review of my
own contribution. I found no blocking gap.

## Stable law under the revised hypothesis

1. Put \(Q(x)=1+\sum_{k\le x}k^3 f_0(k)\), \(b(x)=x^2/Q(x)\).
   The decomposition above \(x\) into dyadic annuli bounds
   \(\sum_{k>x} k f_0(k)\) by a constant times \(1/b(x)\), since
   Potter bounds give geometric decay with any exponent in \((0,r)\).
   The upper product estimate uses \(Q(3n)-Q(1)\), comparable to
   \(Q(n)\) because \(Q(n)\to\infty\). To prove the lower bound the
   cutoff must be a sufficiently large multiple \(Bn\) of the horizon.
   Then \(P_n/b(Bn)\lesssim B^{-r/2}\) makes the truncated defect small
   and \(Q(Bn)=O_B(Q(n))\) controls its third moment. This establishes
   the order of \(P_n\) without any smoothness of the tilted masses.
2. The scaled measures \(Q(N)^{-1}\sum k^3 f_0(k)\delta_{k/N}\)
   have limiting cumulative mass \(x^{2-r}\) for \(x>0\). At \(r=2\)
   this puts unit mass at zero. The two-frequency test divided by
   \(x^3\) is continuous there, with the claimed value. Its large-\(x\)
   decay \(O(x^{-2})\) gives uniform integrability by the preceding
   dyadic estimate. Thus the intensity on compact subsets of
   \((0,\infty)\) for \(N b(N)\sum f_0(k)\delta_{k/N}\) is
   \((2-r)x^{-2-r}\,dx\), including the zero measure when \(r=2\).
   For a single compensation at \(r<1\) the singularity \(O(1/x)\)
   is uniformly integrable at the origin by the indicated Potter bound.
3. The error in the divided transform sum is \(o(1)\). For \(r>1\)
   use \(\sum 1/P_j<\infty\) and \(b(N)/N^2\to0\). For \(r\le1\)
   the exponent \(r+1/2\le3/2\) in the Potter estimate is adequate.
   The backward bound \(w^{\min(r,1)-\eta}\) also follows by majorizing
   ratios by \(((j+1)/(i+1))^{\min(r,1)-\eta}\). The squared error
   exponent \(2\min(r,1)-r-3\eta\) exceeds \(-1\) over the stated
   range. These estimates imply the same entrance condition as before,
   with input constant \(c=2-r\) below the endpoint and \(c=1\) there.
   The limiting string proof and product constants use this convention.
4. At the first mark in the large-shift estimate,
   \(b(e_l K)/b(K)\ge e_l^2\) follows exactly from monotonicity of
   \(Q\). Constant multiples of the cutoff cost only a bounded factor.
   The dyadic exponents are at least \(r/2-3\theta\) and
   \(1-2\theta\), both positive for \(0<\theta<r/8\). The estimate on
   the large-shift event therefore needs no local input. The bound for
   the other event in stable.tex explicitly requires the stated
   smoothness hypothesis. The tree result now assumes the local law
   directly, which suffices for its relative estimates.

## Correction and sharpness

* Lines 44–74. In a dyadic time block each label \(k+j\) occurs once.
  Summing the envelope for these labels gives both estimates for the
  time sum of \(f_j(k)\), including the uniform \(C/(l+1)\) tail.
  Truncating the product after time \(h\) to degrees at most \(h\) in
  each factor costs a bounded exponential by the latter estimate.
  Differentiating the product bounds \(h R_n(h)\) by a convolution
  with bounded coefficients because \(p_j\) stays bounded below.
  This proves both bounds in (Rbound), including \(h=0\) by the
  partial sum estimate.
* Lines 78–120. Tight weak convergence to an atomless law implies
  \(d\sup_k f_d(k)\to0\). Hence replacing \(A_n/A_d\) by one costs
  \(o(1)\) at fixed \(\delta\) even if \(n^2f_d(K-d)\) diverges.
  When \(K/n\to\infty\), fixing \(\delta>0\) leaves boundedly many
  dyadic blocks. A label at least \(K/m\) gives the needed vanishing
  by the tail envelope. When \(K/n\to z<\infty\), each omitted
  quadratic pair has both labels in intervals of mesh width around
  the two indicated centers. At the upper time the active label
  measure on either interval has mass \(O_\delta(\eta/n)+o(1/n)\).
  The frozen labels satisfy the same bound by telescoping the
  decrement of \(h_j\) and using \(a j h_j\to r\). Summing the
  products over the fixed mesh costs \(O_\delta(\eta)\) after scaling.
  This avoids any hidden assumption of a prior local limit. The
  derivative of \((1+x)^2 V_r(x)\) equals
  \(-(1+x)(V_r*V_r)(x)/2\). A positive limit would contradict the
  finite first moment. This makes the translated lower endpoint
  vanish as \(\delta\downarrow0\).
* Lines 122–149. On \(S\le d\), each designated input is at least
  \(K-2d>d\) for small \(\delta\), strictly bigger than every sibling.
  Thus the weights are one. For \(S\ge K/2\) the earlier large-shift
  proof applies directly. The remaining range costs the sum of
  \(P_d f_0(K-h)/h\). The coefficient replacement at \(h\le d\)
  costs at most \(C b(d)f_0(K-h)/d\) per shift by the infinite-tail
  estimate. For \(K/n\to z<\infty\), regular variation and vague
  convergence at scale \(K\) give bounds proportional to
  \(z^{-2}\rho^r\log(1/\rho)\) and \(z^{-2}\rho^r\) with
  \(\rho=\delta/z\). The scaled initial measure is on \([1/2,1]\)
  here, so neither test approaches its singularity at zero for fixed
  \(\delta,z\). For \(K/n\to\infty\) the first-moment tail suffices.
* Lines 151–181. The bulk integral follows from the infinite product
  equivalent and the vague limit. The substitution \(y=x/(1-x)\)
  gives \(\int_0^1 y^{r-1}(1+y)\,dy=1/r+1/(r+1)\).
  The omitted small shifts are nonnegative. Thus \(\liminf C(K)\ge0\)
  and the bulk subtraction leaves precisely the small-range test for
  vanishing of \(C(K)\). For each fixed \(h>0\), an unbounded initial
  support and positive zero probabilities give \(f_j(h)>0\) at some
  \(j\) by single-child transport. Consequently
  \(R_\infty(h)\ge A f_j(h)/p_j>0\) and the finitely many small
  coefficients are covered. For \(K/n\to\infty\) the part \(h>d\)
  of the rescaled correction is \(O(n^2/(d K))\), enough at fixed
  \(\delta\). The two subsequence cases give a uniform additive
  error even for unbounded corrections. Necessity from survival alone
  uses nonnegativity and Fatou on all sites \(k\ge2\) to force equality
  at site one, hence \(C(K)\to0\) for every \(K\to\infty\).
* Lines 183–200. For \(r>1\), the Potter exponent \((r-1)/2>0\)
  controls all small shifts simultaneously. At \(r=1\) the additional
  monotonicity comparison and the vague density bound near 1 give the
  advertised sufficient condition. The examples using powers of two
  have finite tilted first moment, with negligible extra truncated
  third moment relative to the base law. At \(r=1\) the ratio of
  the two orders is \(1/\sqrt{\log x}\). The prescribed zero atom
  exactly enforces criticality after normalization. Positivity of \(A\)
  and \(f_{K-1}(1)\ge A f_0(K)\) force unbounded rescaled survival.
  These examples confirm why a weak convergence theorem alone cannot
  yield the survival equivalent over the full parameter range.
