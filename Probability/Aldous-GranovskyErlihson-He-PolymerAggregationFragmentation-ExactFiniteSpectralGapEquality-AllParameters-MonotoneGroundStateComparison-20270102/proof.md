# Exact finite-size equality of polymer partition and cluster-count spectral gaps

January 2, 2027. A proof of the previously asserted Granovsky–Erlihson gap equality in the constant-coagulation model, by monotone ground-state comparison and Boolean harmonic cut sectors.

## 1. Statement and exact prior boundary

Let \(n\ge2\), \(\beta>0\). The continuous-time polymer partition chain \(M_n\) has states \(m=(m_1,\ldots,m_n)\), \(\sum j m_j=n\), merging every unordered pair of distinct clusters at rate \(2/n\), and splitting each internal position of each cluster at rate \(\beta\). Its cluster count \(s=\sum m_j\), denoted \(C_n\), is a birth–death chain on \(\{1,\ldots,n\}\) with rates
\[
\lambda(s)=\beta(n-s),\qquad \mu(s)=s(s-1)/n.
\tag{1}
\]
For a finite irreducible reversible chain let \(\operatorname{gap}\) be the smallest positive eigenvalue of minus its generator.

**Theorem.** For every \(n\ge2\), \(\beta>0\),
\[
\operatorname{gap}(M_n)=\operatorname{gap}(C_n).
\tag{2}
\]
Moreover the full partition gap is simple and its eigenspace consists of the lift of the unique count gap eigenfunction. Thus the slowest nonconstant partition mode depends only on the count, with strict separation from every non-count mode.

This equality was previously asserted by B. L. Granovsky and M. M. Erlihson, *On time dynamics of coagulation-fragmentation processes*, arXiv:0711.0503, https://arxiv.org/pdf/0711.0503 , §2.3 p. 26, "Spectral gap", citing their (2.43). The model in this paper is their constant-coagulation specialization \(a=0,b=2/n,\phi(1,1)=\beta\). Their (2.43) is a conditional-Gibbs transition formula, valid for distributions satisfying their prior hypotheses; their own Remark 3 p. 14 expressly distinguishes arbitrary initial shape laws. It does not itself estimate complementary non-count modes. Zixuan He, *Square-root relaxation in the low-fragmentation polymer partition chain*, December 7, 2026, WRS-P004178-v1, https://worldresearchstate.com/research/papers/WRS-P004178/v/1/ , p. 2, likewise identifies the unsupported inference, and proves only the full gap order under \(n\beta\asymp1\), without deciding the asserted equality. His Proposition 2 proves the stationary cut Dirichlet comparison. We explicitly credit these sources. Equation (2) is not presented as a first assertion; the contribution here is a complete unconditional proof, valid at every finite size and parameter, also establishing simplicity and strict complementary separation.

The earlier companion *Sharp relaxation asymptotics for the polymer aggregation–fragmentation chain* proves \(\operatorname{gap}(M_n)\sim\sqrt{\beta^2+4\beta}\) for bounded moving \(\beta\) with \(n\sqrt\beta\to\infty\), via sector-specific positive tests. The present argument replaces the separate tests with an exact comparison to the count's own ground state. We repeat the necessary harmonic reduction for a self-contained proof. No asymptotic regime is needed.

## 2. Exact comparison using cyclic cuts

The case \(n=2\) is immediate: the two partition states have counts 1 and 2 respectively. Thus the full generator is the count generator itself. Its gap is simple.

For \(n\ge3\), put a labelled oriented cycle on \(n\) vertices. For a nonempty set \(S\) of edges, its cuts give an unordered partition \(F(S)\) of the cyclic block lengths. Define the auxiliary chain \(B_n\): add each absent cut at rate \(\beta\), remove each present cut at rate \((|S|-1)/n\). The last cut cannot be removed. Both chains are irreducible and reversible.

He Proposition 2 gives the exact stationary Dirichlet comparison, reproduced as follows. The weight per \(s\)-cut set is proportional to \(w_s=(n\beta)^s/(s-1)!\), by detailed balance. The number producing a prescribed partition with multiplicities \(m_j\) is \(n(s-1)!/\prod_j m_j!\): count a distinguished cut and its ordered cyclic list of lengths; each set is counted \(s\) times. Hence the induced weight is proportional to \((n\beta)^s/\prod_jm_j!\), the reversible partition weight (direct detailed balance by the factorial ratios). Conditional on the partition, a uniformly distinguished cut gives a uniformly ordered list of the multiset of lengths. Adding absent cuts has exactly the prescribed positionwise split rates. For \(s\ge2\) the expected cyclic adjacency count between unequal lengths \(i,j\) is \(2m_im_j/(s-1)\); for equal size \(i\) it is \(m_i(m_i-1)/(s-1)\). Multiplication by \((s-1)/n\) gives the prescribed unordered pair merge rates, including when \(s=2\) where both cyclic cuts separate the same pair. At \(s=1\) no merge occurs.

Consequently, for every real partition function \(f\),
\[
\operatorname{Var}_{B_n}(f\circ F)=\operatorname{Var}_{M_n}f,\qquad
\mathcal E_{B_n}(f\circ F,f\circ F)=\mathcal E_{M_n}(f,f).
\tag{3}
\]
Here \(\mathcal E\) is the stationary reversible Dirichlet quadratic form. This is not strong lumpability of the shape process, and no such claim is needed. The map \(F\) is invariant under cyclic rotation of the labelled edges. Count functions are also partition functions and have exactly the count Dirichlet form under either chain. Thus the count gap provides an upper bound for \(\operatorname{gap}(M_n)\); to prove equality and simplicity it suffices to show that in the rotation-invariant subspace of the cut chain every sector other than the count sector has spectrum strictly above the count gap.

## 3. Boolean harmonic sector decomposition

On real functions on \(k\)-subsets of the edge labels \([n]\), let \(U_k\) be the up-incidence operator
\[
(U_kh)(T)=\sum_{S\subset T,\ |S|=k}h(S),\qquad |T|=k+1,
\]
and \(D_{k+1}\) its adjoint in counting inner products. Direct expansion of both operators (common one-element replacement terms, diagonal difference \(n-k-k\)) gives
\[
D_{k+1}U_k-U_{k-1}D_k=(n-2k)I .
\tag{4}
\]
A degree-\(j\) harmonic function is \(h\in\ker D_j\) on \(j\)-subsets, including constants at \(j=0\). For \(j\le n/2\), repeated use of (4) yields
\[
D_{j+r}U^rh=r(n-2j-r+1)U^{r-1}h .
\tag{5}
\]
Thus \(U^rh\ne0\) for nonzero \(h\) through \(0\le r\le n-2j\), by the positive norm recurrence from (5), and is zero beyond that. Also \(U_k\) is injective for \(k<n/2\) since (4) gives
\(\|U_k h\|^2=\|D_kh\|^2+(n-2k)\|h\|^2\). Therefore \(\dim\ker D_j=\binom nj-\binom n{j-1}\) for \(j\le n/2\), with the second binomial zero at \(j=0\).

Write
\[
H_h(S)=\sum_{A\subset S,\ |A|=j}h(A).
\tag{6}
\]
On level \(s=j+r\) this is \(U^rh/r!\); it vanishes for \(s<j\) and \(s>n-j\). Lifts of different harmonic degrees are perpendicular at a fixed level: for degrees \(j<k\), move the up-operators on the degree-\(k\) lift to the other side, using (5), leaving an element in \(\operatorname{im}U_{k-1}\) paired with \(\ker D_k\). Lifts of orthogonal harmonic vectors at the same degree remain orthogonal by the same recurrence. At level \(s\) these orthogonal subspaces have dimensions telescoping over \(0\le j\le\min(s,n-s)\) to \(\binom ns\), hence span the level. Orthogonality also holds under the stationary inner product since the cut weight is constant on each level.

For each harmonic basis element \(h\) of degree \(j\), consider the sector of functions \(g(s)H_h(S)\) for arbitrary \(g\) on \(j\le s\le n-j\), omitting zero size at \(j=0\). Harmonicity gives
\[
\sum_{i\notin S}H_h(S+i)=(n-s-j)H_h(S),\qquad
\sum_{i\in S}H_h(S-i)=(s-j)H_h(S).
\tag{7}
\]
The first formula follows by summing the new \(j\)-subsets through each \((j-1)\)-subset of \(S\): its harmonic sum over outside elements equals minus its sum over the remaining inside elements, counting each existing \(j\)-subset \(j\) times. The second follows by counting retained subsets. At \(j=0\) both formulas are direct. These identities also give zero generator value at the levels adjacent to the sector's support, by harmonicity and the vanishing of (6).

Thus every sector is invariant under the cut generator; on degree \(j\ge1\) it acts as the scalar birth–death operator with killing
\[
\begin{split}
L_j g(s)={}&\beta(n-s-j)[g(s+1)-g(s)]\\
&+\frac{(s-1)(s-j)}n[g(s-1)-g(s)]
-j\left(\beta+\frac{s-1}{n}\right)g(s).
\end{split}
\tag{8}
\]
Both boundary rates vanish, as required. The operator is self-adjoint with respect to inherited positive scalar level weights. Degree zero is exactly \(C_n\), with rates (1), on \(\{1,\ldots,n\}\).

Finally, rotation-invariant functions have no degree-one component: the orthogonal projection onto that levelwise subspace commutes with rotations, since its definition and stationary weights are permutation invariant. For degree one at levels \(1\le s\le n-1\), (5) gives injectivity of the lift from harmonic singleton functions. A rotation-invariant lift therefore has rotation-invariant singleton coefficients. One-step rotation is transitive on edges, so these coefficients are equal; their sum is zero by harmonicity, and hence they all vanish. At level \(s=n\) there are no degree-one lifts. The restriction to rotations consequently uses only degree zero and degrees at least two.

## 4. The count ground state and its exact ratio bound

On count functions define \(\mathcal D f(k)=f(k+1)-f(k)\) for \(1\le k\le n-1\). Subtracting the adjacent generator expressions gives the exact intertwining
\[
\mathcal D L_0 f=(Q-V)\mathcal D f,
\tag{9}
\]
where
\[
\begin{aligned}
Q f(k)&=\beta(n-k-1)[f(k+1)-f(k)]
+\frac{k(k-1)}n[f(k-1)-f(k)],\\
V(k)&=\beta+2k/n.
\end{aligned}
\tag{10}
\]
The two boundary rates vanish. The derivative is an isomorphism modulo constants onto functions on this interval, so the nonzero count eigenvalues are exactly the eigenvalues of \(-Q+V\), with multiplicities. \(Q\) is an irreducible finite birth–death generator since \(\beta>0\) and both internal edge rates are positive. It is reversible by elementary detailed balance; \(-Q+V\) is self-adjoint in its weighted inner product. The lowest eigenvalue \(\gamma\) is therefore the count gap. It is simple with a strictly positive eigenvector \(h\), by Perron–Frobenius applied to a sufficiently large scalar shift of \(Q-V\), or equivalently to its strictly positive semigroup.

We prove the uniform ratio
\[
\frac{h(k+1)}{h(k)}>\frac{k+1}{k+3}\ge \frac12,
\qquad 1\le k\le n-2.
\tag{11}
\]
Let \(h_0(k)=1/[(k+1)(k+2)]\). Its consecutive ratio is exactly \((k+1)/(k+3)\). For the pure-death case \(\beta=0\), a direct calculation gives
\(( -Q_0+V_0)h_0=(2/n)h_0\) on the derivative state interval: \(h_0(k-1)/h_0(k)=(k+2)/k\) for \(k\ge2\), and the death rate at \(k=1\) is zero. Including positive \(\beta\), the exact positive-function ratio is
\[
W(k)=\frac{(-Q+V)h_0(k)}{h_0(k)}
=\frac2n+\beta\left[1+\frac{2(n-k-1)}{k+3}\right].
\tag{12}
\]
This is strictly decreasing in \(k\) for \(n\ge3\) and \(\beta>0\), since \((n-k-1)/(k+3)=(n+2)/(k+3)-1\).

Conjugate \(Q-V\) by multiplication by \(h_0\). The resulting operator is \(\widetilde Q-W\), where \(\widetilde Q\) has off-diagonal rates \(Q(k,l)h_0(l)/h_0(k)\) and diagonal adjusted to have zero row sums. Thus \(\widetilde Q\) is again a finite nearest-neighbor irreducible birth–death generator. Its strictly positive ground eigenfunction for killing \(W\) is \(f=h/h_0\), with eigenvalue \(-\gamma\).

For completeness, every finite nearest-neighbor chain on a linearly ordered integer interval admits an order-preserving coupling of two copies started from ordered points. Run them independently until they meet and then run together. Before meeting, a single jump has size one and cannot reverse their order without meeting; simultaneous jumps have probability zero (holding times are continuous, rates finite). After meeting they coincide. This is a Markov coupling with the correct marginal generators. Since \(W\) is decreasing, the finite-state Feynman–Kac formula gives that
\[
u_t(k)=\big(e^{t(\widetilde Q-W)}1\big)(k)
=\mathbb E_k\exp\left(-\int_0^t W(X_a)\,da\right)
\tag{13}
\]
is nondecreasing in \(k\): use the coupled trajectories and pointwise ordering of the integrands. The formula follows as well by conditioning on the first infinitesimal holding interval, giving the unique finite-dimensional linear ODE with initial condition \(1\).

The new birth–death generator is reversible (with weights of \(Q\) multiplied by \(h_0^2\)), so its killed operator is self-adjoint in positive weights. Simplicity of the positive bottom eigenfunction and the finite spectral decomposition imply \(e^{\gamma t}u_t\to c f\) pointwise for \(c>0\). The constant is positive because the ground eigenfunction is strictly positive and the starting vector is \(1\). Hence \(f\) is nondecreasing.

It is actually strictly increasing. If \(f(k)=f(k+1)=c>0\), the ground equation
\[
(\widetilde Qf)(k)=(W(k)-\gamma)f(k)
\]
has left side \(\le0\) at \(k\), because its upper increment is zero and its lower increment is nonpositive; at \(k+1\) the left side is \(\ge0\), for the reversed reason. This also covers the interval endpoints by the zero boundary rates. We obtain \(\gamma\ge W(k)>W(k+1)\ge\gamma\), contradiction. Thus \(h/h_0\) is strictly increasing, proving (11).

## 5. Exact domination of every rotation-allowed higher sector

Fix \(2\le j\le\lfloor n/2\rfloor\), with scalar sector state \(j\le s\le n-j\). Set \(g(s)=h(s-1)>0\). Compare \((-L_jg)(s)/g(s)\) with the exact eigenfunction ratio \([(-Q+V)h](s-1)/h(s-1)=\gamma\).

At derivative index \(k=s-1\), the birth rate in (10) is \(\beta(n-s)\); in (8) it is \(\beta(n-s-j)\), a difference \(-j\beta\). The death rate in (10) is \((s-1)(s-2)/n\); in (8) it is \((s-1)(s-j)/n\), a difference \(-(j-2)(s-1)/n\). The killing in (10) is \(\beta+2(s-1)/n\); in (8) it is \(j(\beta+(s-1)/n)\), a difference \((j-1)\beta+(j-2)(s-1)/n\). Subtracting the two positive-function ratios therefore gives exactly
\[
\frac{(-L_jg)(s)}{g(s)}-\gamma
=\beta\left(j\frac{h(s)}{h(s-1)}-1\right)
+\frac{(j-2)(s-1)}n\frac{h(s-2)}{h(s-1)} .
\tag{14}
\]
If \(j=s=2\), the second term is zero and does not require a value of \(h(0)\); both compared death rates are zero. At \(s=j>2\) the expression uses \(h(s-2)\) in the valid derivative interval even though the sector itself has zero left-boundary rate. At \(s=n-j\), the sector birth is zero but the comparison uses \(h(s)\) in the derivative interval. These are ordinary algebraic cancellations and require no fictitious sector state. In all cases \(1\le s-1<s\le n-j\le n-2\), so (11) applies to the first term. Since \(j\ge2\), the first term is strictly positive by (11) and \(\beta>0\); the second term is nonnegative.

We recall the elementary positive-test eigenvalue bound: a real scalar matrix \(A\) with nonpositive off-diagonals and real eigenvalues satisfies \(\lambda_{\min}(A)\ge\min_i(Ag)_i/g_i\) for any positive vector \(g\). Indeed for a real eigenvector \(v\), choose an index maximizing \(|v_i|/g_i\), and choose its sign so \(v_i>0\). Then \(v_l\le(v_i/g_i)g_l\) for all \(l\); nonpositive off-diagonals give \(\lambda v_i=(Av)_i\ge (v_i/g_i)(Ag)_i\). Apply to \(A=-L_j\), whose spectrum is real by the sector self-adjointness. Since the interval is finite, the strict positivity in (14) proves that every eigenvalue in every \(j\ge2\) sector is strictly greater than \(\gamma\).

There may be no \(j\ge2\) sectors when \(n=3\), in which case the conclusion is immediate from the degree-one exclusion. Thus on the entire rotation-invariant subspace of the cut chain the first nonzero eigenvalue is the count gap \(\gamma\); its eigenspace is one-dimensional by Section 4 and lies entirely in the count sector.

## 6. Transfer and conclusion

By the Dirichlet/variance identity (3), the gap of \(M_n\) is at least the gap of the cut chain restricted to rotation-invariant functions, now shown equal to \(\gamma\). Its count lift shows the reverse inequality, proving (2). For simplicity, if a centered partition eigenfunction attains this gap, its lifted function has the same Rayleigh quotient \(\gamma\). Its orthogonal spectral decomposition in the finite rotation-invariant cut space has all eigenvalues at least \(\gamma\), and all except the simple count gap are strictly larger. Equality forces the lift to belong to that one-dimensional count eigenspace. Conversely a count eigenfunction is an actual partition eigenfunction because the total split and merge rates depend only on \(s\), so the count process is Markov. Since the map onto partitions is surjective, the full partition gap eigenspace is exactly its one-dimensional lift.

The earlier Granovsky–Erlihson assertion is thus valid in this model, and the proof also separates all complementary modes strictly, at every \(n\) and positive \(\beta\). This does not imply that the shape projection of the cut chain is strongly lumpable; nor do we assert this equality for their general nonconstant coagulation kernels.

## 7. Prior and independent verification receipts

Actual Granovsky–Erlihson arXiv:0711.0503 §2.3 pp. 26–27 gives the assertion and the Zeifman positive-function count bound (2.63)–(2.64); actual Remark 3 says the conditional Gibbs law need not hold for arbitrary initial distributions. He WRS-P004178-v1 December 7, 2026, p. 2 explicitly identifies this gap in transferring the count spectral estimate; Theorem 1 proves the order when \(n\beta\) is bounded above and below, and Proposition 2 supplies (3). No first gap equality assertion, no claim that these prior authors' specific formulas are newly discovered. The new complete proof is the ratio monotonicity (11), sector comparison (14), and strict simplicity conclusion. Independent statement-only native dual searches at 15:11 UTC, January 2, 2027, covered AIRR 5,397 records and the full recent WRS 14,045-record catalogue (the latest direct index retry returned 403, so the last successful complete index was used). The two independent normalized rankings using polymer/partition/coagulation/fragmentation/gap/count and cluster count/birth-death/ground-state/harmonic/cut aliases selected He as the relevant nearest record, already checked in its actual v1 manuscript. Direct current and explicit Hexagon queries found Granovsky–Erlihson's prior assertion but no independent complete proof in the stated scope. Root, discovery and comb independently reconstructed the complete 17,659-byte mathematical manuscript on January 2, 2027, with no gap reported, including the monotone coupling and strict plateau argument, exact ratio comparison at both boundaries, and simplicity transfer. Subsequent edits are only this receipt. No Lean formalization or journal peer review is asserted.
