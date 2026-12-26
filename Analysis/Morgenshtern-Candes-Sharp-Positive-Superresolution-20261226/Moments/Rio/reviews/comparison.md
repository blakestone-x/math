# Adversarial review of the multidimensional Rio comparison

Reviewed 26 December 2026. I independently derived upper and lower arguments before seeing the present source. I checked the two theorems for every real \(p\ge1\), including endpoint conventions, the restricted smooth class, the bounded-cost version without moments, and scaling for its lower bound.

**Assessment.** I found no substantive gap. The proof in the draft is simpler than my independent construction. In particular the positive slack avoids assigning derivatives on the contact set, and the cutoff-level representation makes it unnecessary to regularize the midpoint separately. The first section below records an additional issue with a related preprint. The remainder reviews the manuscript.

## Effect of an erroneous constant in a related preprint

[Chatterjee, Maguluri and Mukherjee, arXiv:2601.12197v1](https://arxiv.org/abs/2601.12197v1) define the Wasserstein and Zolotarev quantities on pp. 3–4. Lemma 1, (2.3), reads after taking powers
\[
 W_k(\mu,\nu)^k\le k\,2^{2k-2} Z_k(\mu,\nu).
\]
I verified the displayed normalization and power against the typeset PDF. Appendix C takes the constant from its (C.1), citing Belili–Heinich. The subsequent Taylor subtraction (C.2) is correct under moment equality. The asserted (C.1) with that constant fails even in the moment-matched class.

Indeed, take ten nodes \(x_i=i/1000\), \(i=0,\ldots,9\), and extrapolate at 1 with Lagrange weights \(\lambda_i\). Normalize \(\delta_1-\sum_i\lambda_i\delta_{x_i}\) to variation two by a positive factor \(B\). Its positive and negative parts match through degree nine. Taylor's interpolation remainder at 1 gives
\[
 Z_{10}=\frac{B}{10!}\prod_i(1-x_i).
\]
The upper follows from the remainder for smooth tests, or mollification for a Lipschitz ninth derivative. The test \(x^{10}/10!\) attains equality under their normalization. Thus \(W_{10}^{10}/Z_{10}\ge(99/100)^{10}10!\ge0.9\cdot10!>10\cdot2^{18}\). More generally clustering \(k\) nodes at zero gives a necessary unrooted constant at least \(k!\), by the same argument. I have not seen the original French text, so I make no attribution regarding the normalization there.

**Dependency.** The paper uses (2.3) directly to infer Corollary 1 on p. 6. The estimate on \(Z_k\) in its Theorem 1, the moment calculation in Corollary 2, and the reverse comparison (2.4) do not rely on (2.3) in the cited arguments. I have not audited the proofs of those results. If its Theorem 1 gives finite \(C_2\), the \(O_k(\epsilon)\) Wasserstein rate follows by Rio 2009 Theorem 3.1 with the valid \(k\)-dependent constant, rather than the numerical prefactor in (2.3). For the classical \(k\)-derivative convention, one can pass from smooth tests to \(C^{k-1,1}\) by mollification using the finite \(k\)-th moments.

### A separate counterexample to the explicit queueing prefactor

The displayed assertion of Corollary 1 also fails for its specified constants on actual queueing inputs. This needs a separate argument because the preceding atomic pair is not a pair of queueing laws. The scope here is the numerical bound in v1, with the constants constructed in that paper. This does not refute its fixed-order heavy-traffic asymptotic order.

Set service rate \(\mu=1\), arrival rate \(\lambda=1/2\) and \(k=2^{16}\). Let \(T=100k\) and \(b=2^{-16k}\). Interpolate at \(T\) from \(k+2\) nodes \(x_i=1+i\), \(0\le i\le k+1\), with Lagrange weights \(\ell_i\). Their absolute sum is bounded by
\[
 A\le\sum_{i=0}^{k+1}\frac{T^{k+1}}{i!(k+1-i)!}
 =\frac{(2T)^{k+1}}{(k+1)!}\le(200e)^{k+1}\le 2^{10(k+1)}.
\]
Write \(\psi(x)=30x^2(1-x)^2\) on \([0,1]\) and zero elsewhere. It is a \(C^1\) probability density with supremum below 2 and \(\|\psi'\|_1<4\). On the positive half-line use the service density
\[
 g(s)=e^{-s}+b\left(\psi(s-T)-\sum_i\ell_i\psi(s-x_i)\right).
\]
On the support of any subtractive term the unperturbed density is at least \(e^{-(k+3)}\), whereas \(2b A\le2^{-6k+11}<e^{-(k+3)}\). Thus this is nonnegative. For \(j\le k+1\) the moments of \(\psi(s-x)\) are polynomials of degree \(j\) in the shift \(x\) for all shifts used here. The integral and all these moments therefore equal those of the rate-one exponential. In particular the system is stable with \(\epsilon=1-\lambda E S=1/2\). The service density tends to zero, and Assumption 2 holds with
\[
 C_1=\int_0^\infty s^k|g'(s)+g(s)|\,ds
 \le5b\big((T+1)^k+A(k+3)^k\big).
\]
Using \(j!\ge(j/e)^j\), \(101e<2^9\) and \(2e<2^3\) gives
\[
 C_1/k!\le 5(2^{-7k}+2^{-3k+10})<1,\qquad
 \frac{E S^{k+2}}{(k+2)!}\le1+2^{-7k+18}+2^{-3k+16}<2.
\]

For the paper's explicit \(C_2\) on p. 5, at \(\mu=1\) each Appendix A coefficient is \(b_{k,j}=\lambda/d_{k,j}!\). This follows by induction directly from the choices after (4.20), (A.5)–(A.7), the two inherited order-two terms before (A.9), the final block at the top of p. 33 and the intermediate blocks on p. 34. The two new values are \(\lambda/(k+2)!\) and \(\lambda/6\). All inherited pairs are copied with a power of \(\mu\) in the denominator, equal to one here. In particular, even interchanging the two base-case indices in the recursive list does not change their sum. With \(2^{k-1}\) terms and \(3\le d_{k,j}\le k+2\), the formula gives
\[
 C_2=C_1/k!+2\sum_j b_{k,j} E S^{d_{k,j}}\le1+2^k\le 2^{k+1}.
\]
Larger choices of the free Assumption 2 bound are unnecessary. The explicit Corollary 1 right side is thus at most
\(2(2^{k-2} k C_2)^{1/k}\epsilon\le(2^{2k-1}k)^{1/k}\le8\).

In contrast, the stationary sojourn time \(D\) includes its customer's service time, so \(D\ge S\) almost surely. Therefore \(\Pr(\epsilon D\ge50k)\ge b\), while \(\Pr(Z\ge25k)=e^{-25k}\le b/2\) for \(Z\sim\mathrm{Exp}(1)\). Every coupling must move at least \(b/2\) by distance at least \(25k\). It follows that
\[
 W_k(\epsilon D,Z)\ge25k(b/2)^{1/k}\ge25k\,2^{-17}=12.5 .
\]
The paper's displayed corollary gives no additional small-\(\epsilon\) restriction. This example is directed at that finite-parameter statement and its indicated constants. It does not assert failure of an asymptotic bound for a fixed service law with an unspecified threshold.


## Manuscript checks

**paper.tex 74–143.** The Taylor polynomial through \(m\) is a valid subtraction on \(\mathbb R^d\): the radius remainder is \(O_p(|x|^p)\), so all the integrals exist under the stated moment assumptions. Conversely a discrepancy of lower mixed moments makes the seminorm dual infinite by scalar multiplication of a polynomial of zero seminorm. At \(p=1\) this includes constants only. For \(p>2\) the rooted upper factor from \(B^{p-2}\) differs from the target by \(p^{2/p}\), which is bounded. For \(p\le2\) the factor \(p\) is itself bounded. The two claims concerning test classes are compatible. Every inserted function is bounded with all derivatives bounded for a fixed slack, while only the relevant seminorm or specified lower derivative norms have uniform constants.

**insert.tex.** The extrema exist by continuity and coercivity. The gap is the infimum of \(F_{u,v}\) by independent optimization. The cross bound and \(|u-v|^p\le2^{p-1}(|x-u|^p+|x-v|^p)\) give the displayed buffer. Each term in its gradient estimate uses \(|x-u|^{p-1}\le(F_{u,v}/2^{p-1})^{(p-1)/p}\). The exponent \(p+1-(p-1)^2/p=3-1/p\le3\) makes the estimate dimension and order independent. For \(p=1\) the two distance terms give 4 directly. Infima preserve this common Lipschitz bound. At distance \(\rho(y)/8\) the penalty is \(4^{-p}\rho(y)^p\le\rho(y)^p/4\), exactly enough even for \(p=1\). For the oscillation estimate at \(\rho(x)\le3t\), both radii are at most \(4t\). Any active point at either location is at distance at most \(4t\) by the gap bound, so its penalty evaluated at the other point is at most \((10t)^p\). Use each optimizer in the opposite envelope comparison. This also gives local continuity by taking differences of powers.

**cutoff.tex 3–42.** The empty set uses the zero cutoff. For arbitrary nonempty \(A\), closure leaves the distance unchanged. The functions \(16\operatorname{dist}(\cdot,E)^2-16|\cdot|^2\) and \(1-16|\cdot|^2\) are concave, as is their infimum. Expanding \(Q\pm32|x|^2\) gives exactly the displayed affine supremum and jointly concave maximization. The two conclusions about \(Q\) on the plateaus follow respectively by comparing with \(16|x-y|^2\) and taking \(y=x\). Translation and averaging preserve the quadratic curvature inequalities up to harmless affine terms. Smooth convolution yields a symmetric Hessian with quadratic forms bounded by 64 on unit directions, hence full operator norm at most 64. Taylor along a line of unit length then bounds the gradient by 33. The phrase “all derivatives ... vanish” means all **positive-order** derivatives, as required where the value is one.

**cutoff.tex 44–85.** For \(l=2\lceil p\rceil\), the kernel is \(C^{l-1}\) and all derivatives used vanish at the boundary. The recurrence
\[
 P_0=1,\qquad P_{j+1}=(1-|x|^2)\partial_1P_j-2(l-j)x_1P_j
\]
proves the degree bound and multiplies the leading pure coefficient by \(-(2l-j)\). Thus \(j\) integrations by parts give the positive \(j!(2l)!/(2l-j)!\) factor. The radial beta integral gives exactly the stated product for \(I_{l-j}/I_l\). Since \(j\le l/2\), \(l\le4p\) and \(l\ge 2p\), the squared \(L^1\) derivative estimate costs at most \((C p(p+d))^j\). Polarization in \(L^1\) costs at most \(j^j/j!\) by summing the diagonal evaluations over signed unit-vector sums. Both convolutions together move by at most \(1/8\), leaving genuine neighborhoods of the required plateaus. Transferring two derivatives to \(G\) saves exactly the two dimension factors indicated. As an independent check, complex shifts of the polynomial kernel by \(tv,\ |t|=b\), bound the absolute polynomial base by \(1+2b^2-|x-b\operatorname{sgn}(x\cdot v)v|^2\) in the interior for almost every \(x\). Cauchy's estimate then gives \(2j!b^{-j}(1+2b^2)^{l+d/2}\) after normalization. Taking \(b=\sqrt{j/(l+d)}\) yields the same order.

**construction.tex 3–55.** Where \(\rho\le0.99t\), the distance to the defining set at level \(t\) is at least \(0.01t/8>t/1000\). Where \(H_{2t}>0\), one has \(H_t=1\). The dyadic telescoping is finite after differencing since the gap has a positive uniform lower and a finite upper bound. Relevant scales satisfy \(\rho/2\le t\le\rho/0.99\), also at support boundaries. At a point of this support, a shift by \(t/100\) leaves radius at least \(0.91t\). Hence \(t/100<\rho(y)/8\) and \(\rho(y)^p/4\ge(t/16)^p\). The count of fully included quantization levels gives a lower bound by the local infimum rounded down; exclusion above the local supremum gives the upper bound, for both positive and negative level indices. The weighted number of levels whose derivatives can contribute is at most the local oscillation plus one step. This is the crucial bound making derivative estimates independent of the range of \(M\) and of the gap lower bound.

**construction.tex 57–93.** Subtracting the numerical constant \(M(x)\) before differentiating at \(x\) is valid because \(\sum w_t\) is identically one. This controls the term with all derivatives on the cutoff. The product exponent inequality holds for every split, the binomial factor is at most \(2^{m+1}\), and \(-1<p-j\le p\), so all changes between \(\rho\) and the active \(t\)'s cost at most \(C^p\). Global smoothness and bounded derivatives of all orders hold because the sums are finite at fixed positive slack. When \(p=1\), the first derivative is uniformly bounded, enough for the Lipschitz seminorm. For \(p>1\) and distant pairs the two radii are at most 24 times the distance. For close pairs, the segment remains within a factor two of the first radius. The weighted minimum argument uses
\[
 (1-\alpha)(m-2)_+ + \alpha(m-1)_+=(p-2)_+ .
\]
This is true separately for \(m=1\) and \(m\ge2\). Integral \(p\) uses the second bound alone. In the bounded case, \(\rho^p\le4R^p\) proves all lower derivative estimates after rescaling, and the value estimate follows from insertion itself.

**construction.tex 95–114.** With cost truncated, subtracting \(\inf b\) preserves the objective and yields \(b\ge0\), \(a\le R^p\) by taking the infimum. If either further clipping operation changes a value, the new left side is nonpositive. Otherwise feasibility is unchanged. Lowering \(a\) by \(\tau<R^p\) gives the required strict power-cost inequality, with both sup norms bounded. The approximating functions after normalization belong to the exact smooth test class. No integrability assumption is needed. For unbounded cost one may alternatively pass from the bounded-cost theorem with \(R\to\infty\). Along a weakly convergent subsequence of optimal truncated plans, each fixed lower truncated cost passes to the limit by bounded continuity. Monotone convergence then bounds the full cost by the limit of the truncated infima. The set of couplings is tight and closed. Since each truncated test class is contained in the full bounded smooth class with seminorm at most one, this route also proves the claimed restriction of the supremum.

**lower.tex 3–76.** Taylor subtraction gives the exact beta factor in the later section and hence \(2/m!\). The factorial root estimate is uniform, using \(m\ge p/2\) when \(p\ge2\), \(m/p\ge1-1/p\), and bounded \(p^{1/p}\). When \(m=0\), \(p=1\). The Chebyshev signs alternate by exterior interpolation, and \(2/(1+4^m)\ge4^{-m}\) implies a rooted mass at least \(1/4\). The packing proof needs all cross distances bounded below, which is why the separated block construction is stronger than tensorizing the one-dimensional isolated endpoint. The signed dependence exists by the dimension count and has both signs by the constant row. The products have the required mixed moments, and the telescoping uses the isometry of each slice in the full Euclidean norm. For \(d\ge h=\lceil p\rceil\), \(p>2\), \(q=\lfloor d/h\rfloor\ge d/(2h)\ge d/(3p)\). The remaining dimensions have bounded correction factor. Scaling the joint support to diameter at most \(R\) preserves the ratio for homogeneous tests and can only increase the ratio for the restricted test supremum. This proves sharp order for every \(R\).

**lower.tex 78–133.** The beta expression is \(\Gamma(\alpha+1)/\Gamma(p+1)\). At fixed \(p,u\), \(t^p O(t^{-m})\to0\). No uniformity in the vanishing exponent \(\alpha\) is needed. The integer interpolation identity and the comparison failure are as checked above. In light of the separate queue example, distinguish the direct consequence of the atomic comparison failure from the validity of the explicit prefactor on queueing inputs. The weaker fixed-order rate remains compatible with the corrected Rio constant.

### Scope

My independent upper route treats \(1<p\le2\) by taking the least semiconcave majorant between envelopes with a full two-point Jensen modulus. For \(p>2\) it locally regularizes both the midpoint and a cutoff by sup-inf convolution followed by a radial smoothing kernel. In the manuscript the level decomposition of the midpoint avoids that first separate regularization. The dimension dependence and all-order bounds agree. The argument uses standard transport duality and elementary finite-dimensional regularization. This is a mathematical review, not a worldwide priority certification or formalization of the full theorem.
