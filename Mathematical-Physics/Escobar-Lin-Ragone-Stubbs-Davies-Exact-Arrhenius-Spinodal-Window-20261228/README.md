# Exact Arrhenius exponent and uniform polynomial remainder for the mean-field interchange Davies gap

Internally audited theorem, December 28, 2026. Two independent cold mathematical/source reviews and director reconstruction passed; external review and priority remain provisional. The critical polynomial exponents themselves remain open here. Source Sergio Escobar, Lin Lin, Michael Ragone, Kevin D. Stubbs, *On the Metastability of the Mean-Field Interchange Model for Local Dimension ≥3*, arXiv:2610.01987v2, 5 Oct 2026, https://arxiv.org/html/2610.01987v2. Their Theorems1.1, 3.8 give polynomial lower bounds in strict one-well regions and exp(−Θ(n)) in the open two-well region. §1.3 lines220–221 asks explicitly for exact gap at excluded two spinodals and shrinking windows. We establish a sharp Arrhenius logarithmic law uniform through both spinodals, in particular polynomial mixing at both endpoints and at all sufficiently narrow logarithmically enlarged critical windows, exact barrier constants and two different vanishing exponents. This answers the exponential-vs-polynomial and exact activation-energy aspects; no claim to exact polynomial-order gap in the critical windows.

Prior: source Thm3.5 exact Young diagram chain, Thm3.2 symmetry sector gaps, Appendix C static double-well landscape, Corollary C.4 rough polynomial Schur estimates, Lemma D.5 rate bounds, Lemma D.8 exact continuous-superlevel to discrete-path rounding, Thm D.9 one-well polynomial proof all credited. New ingredient is exact maximum on a slice separating the two wells and quantitative two-basin path comparison with one, rather than squared, barrier. Classical reversible pathwise metastability and canonical-path theory are standard, not claimed new. Björnberg 2016 (arXiv1512.06986) original static mean-field variational problem credited, plus Björnberg–Fröhlich–Ueltschi 1811.12834v2. Classical Potts phase landscapes and Glauber metastability are different dynamics, with several differently labeled ordered wells rather than a single ordered Young diagram well. No claim first classical Arrhenius theorem. Direct source, conventional searches on mean-field interchange, Young diagram, spinodal and exact spectral gap/exponent found source but no exact coefficient. Live WRS metadata search (13,646 works) exact 2610.01987 and 1811.12834 zero, Young diagram 36 unrelated or iid Schur sample shape; direct Diderot search 330 papers, interchange and spinodal each no matches, indexed Hexagon/EvidencePress/Luminary no matching. External priority remains provisional.

## 1. Statement

Fix local dimension q≥3 and compact interval I⊂(0,∞). Let H_n=−(1/n)∑_{1≤i<j≤n}Swap_{ij} on (C^q)^{⊗n}, and let L_loc be precisely the all-site generalized-Pauli local Davies generator with Metropolis rates of the source, inverse temperature β∈I. Let L denote its invariant Young diagram sector chain (Eq3.20). Set ordered simplex Δ↓, and

 F_β(x)= β/2 ∑_i x_i²−∑_i x_i log x_i,       x∈Δ↓,

with 0 log0=0. For z∈[0,1), write x(z)=((1+(q−1)z)/q,(1−z)/q,...,(1−z)/q), f_β(z)=F_β(x(z)), and

 h(z)=log[(1+(q−1)z)/(1−z)]/z,  h(0)=q.

The function h strictly decreases to its unique interior minimum β_*=β_min(q) at z_*>0, then strictly increases to infinity; h''(z_*)>0. The critical coexistence temperature A=2(q−1)/(q−2)log(q−1) satisfies β_*<A<q. In β_*<β<q write the two positive roots of h(z)=β as z_-<z_+, and define exact activation barrier

 B_q(β)=min{f_β(0),f_β(z_+)}−f_β(z_-)>0.

Set B_q=0 outside this open interval, including endpoints. There is C=C(q,I)>0, independent of β∈I and n≥2, such that for either G=L or G=L_loc,

 n^(-C) exp(−n B_q(β)) ≤ gap(−G) ≤ n^C exp(−n B_q(β)).          (1)

In particular for every prescribed β_n∈I, log gap(−G_n)=−nB_q(β_n)+O_{q,I}(log n). For fixed interior β the exact limit −n^-1 log gap is B_q(β), not merely bounded above/below by unknown constants. At BOTH spinodals the full quantum gap is at least inverse polynomial and fixed-error trace-distance mixing time is at most polynomial. More generally inverse-polynomial gap holds for any prescribed sequence with nB_q(β_n)=O(log n), and conversely. Gap is smaller than every fixed inverse power iff nB_q(β_n)/log n→∞. These assertions classify all exponential/polynomial crossover sequences on this logarithmic scale, not exact gap exponent inside the polynomial window.

From inside the window at the lower boundary,

 B_q(β_*+δ)= (4(q−1)z_*/(3q)) √(2/h''(z_*)) δ^(3/2)(1+o(1)),    δ↓0.       (2)

From inside the window at the upper boundary,

 B_q(q−ε)= 2(q−1)/(3 q³(q−2)²) ε³(1+o(1)),     ε↓0.                      (3)

Consequently lower and upper polynomial-order windows inside the metastable interval have respective widths O((log n/n)^(2/3)) and O((log n/n)^(1/3)). If approaching the corresponding endpoint from inside with distance asymptotically larger than this scale, the gap is superpolynomially small; if merely comparable or smaller, its inverse remains polynomial. More quantitatively if nδ_n^(3/2)≫log n or nε_n³≫log n then −log gap is asymptotic to n times the appropriate right side in (2)/(3). No exact polynomial powers asserted at endpoint or at n^-2/3, n^-1/3 scales.

## 2. Source reduction with uniform constants

Source Theorem3.5 Eq3.20 gives chain L on partitions λ_1≥...≥λ_q≥0 of n with at most q rows, where legal edge λ↔μ moves one box between rows and the common (n−1)-box corner-deleted diagram is ν. Offdiagonal rate in their notation is

 L_{λ→μ}=γ(E_μ−E_λ) (n/q) (dim V^μ/dim V^ν)(dim W^ν/dim W^λ),

 γ(ω)=min(1,e^(-βω)).

This is precisely source convention, not normalized to one total jump per unit time. All legal edges are positive. Source Lemma D.5 EqD.22 proves e^[-β(1+q/n)]/q² ≤ L_{λ→μ} ≤ n for n≥q. Thus positive lower bound a=e^(-2 sup I)/q² and upper n hold uniformly on compact I, and total exit ≤q(q−1)n. State count M≤(n+1)^(q−1). Stationary law EqC.3 is π_β(λ)∝exp(−β E_λ) dim V^λ dim W^λ with E_λ=−(1/2n)∑λ_i(λ_i−2i+1). The proof of CorC.4 EqC.39–40 gives polynomial equivalence to e^{n(F_β(λ/n)−F_β,max)}. For clarity, uniformity through all β∈I follows directly: e^{−βE_λ} differs from exp[nβ/2∑(λ_i/n)²] by a multiplicative factor between e^{−C(q,I)} and e^{C(q,I)}, Weyl dimension lies between1 and (n+q)^{q(q−1)/2} times q-only constants, and hook-length dimension lies between (n+q)^{−C(q)} and (n+q)^{C(q)} times n!/(∏λ_i!). Indeed shifted rows l_i=λ_i+q−i, hook formula n! Δ(l)/∏l_i!, positive integer Vandermonde between1 and (n+q)^Q, and factorial corrections λ_i!/l_i! between (n+q)^{-q+i} and 1. Elementary Stirling uniformly including zero factorial yields polynomial relative error versus exp[n entropy]. Normalize: a nearest rounded composition to any continuous global maximizer loses at most O_q,I(log n/n) in F (proved below), so its weight lower bounds normalization. Upper uses M polynomial. Hence there is C_0(q,I) with for all n sufficiently large, all β∈I, all λ,

 n^(-C_0)e^{n(F_β(x_λ)−Fmax)} ≤ π_β(λ) ≤ n^C_0 e^{n(F_β(x_λ)−Fmax)}.       (4)

No hidden β-dependent constants blow up at coalescing critical points.

Source Proposition3.1 and Eq3.32 decompose full gap as min of three sectors. Thm3.2(i) nontrivial SU(q) permutation-invariant sector gap≥1/n, Thm3.2(ii) other sector ≥C_1^(-1)e^(−C_2 β) by EqG.37–38 with constants q only. Thus both lower bounds are uniform on I, and full gap ≤ classical gap. It suffices to prove (1) for L; full follows without extra exponential error. Source Eq2.26 and elementary π_Gibbs,min≥exp(−C(q,I)n) imply polynomial endpoint trace mixing from gap; indeed ||H||≤n/2 and Hilbert dimension q^n bound the log inverse min eigenvalue O(n).

## 3. Exact separating slice and static path

Source Appendix C.2 classifies all local maxima on sorted simplex, not just global: unique local maximum uniform for β≤β_*, unique ordered for β≥q, and exactly uniform plus ordered upper branch for interior. Their proof explicitly excludes degenerate stationary points at β=β_* (cubic ascent) and β=q (positive cubic perturbation of uniform); boundary zeros cannot be local maxima since entropy derivative infinite, and nonuniform multiple largest coordinates unstable in a feasible sorted splitting direction. They use ratio r of large/small coordinates; r=[1+(q−1)z]/(1−z), strictly increasing, so β_d(r) in their Eq3.23 is h(z). For a direct verification of unique nondegenerate minimum, ℓ(z)=z h(z), ℓ'(z)= (q−1)/(1+(q−1)z)+1/(1−z); ℓ'' increases strictly from −q(q−2)<0 to +∞ because ℓ'''=2(q−1)^3/(1+(q−1)z)^3+2/(1−z)^3>0. The sign of h' is sign of D(z)=zℓ'−ℓ, D'=zℓ''. D initially decreases and then increases strictly to infinity, so has unique positive zero and h''=ℓ''/z>0 there. Also

 f'_β(z)=(q−1)/q (β z−ℓ(z)).

Hence f_β has local maximum at z=0, strict minimum along the segment at z_-, and local maximum z_+ for β interior, with f_β(z)≥f_β(z_-) everywhere 0≤z≤z_+. Both peaks strictly exceed saddle.

Crucial exact slice bound. Put a=(1+(q−1)z_-)/q, b=(1−z_-)/q, and φ(t)=β t²/2−t log t. Stationarity says φ'(a)=φ'(b); since φ'=βt−log t−1 and φ''=β−1/t increases strictly, b<1/β<a. For every t∈[0,a],

 φ(t)≤φ(b)+φ'(b)(t−b),                                      (5)

because φ'(t)>φ'(b) for t<b, φ'(t)<φ'(b) for b<t<a (strict convexity of φ'), with equality only t=b. Integrate difference derivative from b in either direction; continuity at zero. Now if x∈Δ↓ and x_1=a, each x_i∈[0,a] for i≥2 and sum_{i≥2} x_i=(q−1)b. Summing (5) cancels linear terms and yields

 F_β(x)≤φ(a)+(q−1)φ(b)=F_s=f_β(z_-),

with equality only x=x(z_-). This is a global slice maximum, not just local saddle estimate. Every continuous path between uniform and upper ordered must cross x_1=a. Straight 1D path x(z), 0≤z≤z_+, attains minimum F_s. Thus exact communication height of those two wells (maximal min free energy over all paths between peaks) equals F_s, regardless of extra stationary saddles with multiple large coordinates. In particular the minimal escape barrier from lower of two wells equals B_q. No undemonstrated global gradient direction assumption.

## 4. Canonical paths from all partitions, not just the peaks

Use source Lemma D.8 rounding argument, extend to two-basin case and endpoints. First a general topological fact. On compact ordered simplex, for a continuous F and any x, ε>0, let U be the connected component of {F>F(x)−ε} containing x. The simplex is locally path-connected, and relative open subsets are locally path-connected, so U is open and path connected. On closure of U, F attains a maximum at m with F(m)≥F(x)>F(x)−ε. Since components are closed in the relative open superlevel set, m∈U. Thus U contains a local maximum of F (m interior to U), and there exists a continuous path x→m with F>F(x)−ε throughout. For each x choose any such m; no unique basin claim. Here there are at most two possible local maxima, including one at both endpoints. Since F(m)≥F(x), this choice gives a definite basin label with exact upper endpoint bound F(x)≤F(m).

Discretization (source D.26–29 and Lemma D.8). For y∈Δ↓ round first q−1 coordinates down after multiplying n and set last coordinate to complete sum n. Then sort descending to obtain partition R_n(y). R_n(x_λ)=λ and ||R_n(y)/n−y||_1≤2(q−1)/n; sorting is l1 nonexpansive. For two rounded unsorted compositions with bounded l1 integer distance, perform coordinate transfers that reduce point-to-target l1 each time; every intermediate composition stays this bounded distance from initial. Sorting after each transfer gives equal or legal one-box move (same integer sum, l1≤2). Partition any continuous path into finitely many subintervals with endpoint distance≤1/n; then this procedure produces a walk between rounded endpoints within A_q/n in l1 of continuous path points, A_q=7(q−1) sufficient. Delete repetitions and loops, yielding length≤M−1 independent of any original path length. On the simplex entropy has uniform modulus C_q δ log(e/δ) for l1 distance δ≤1/2 (scalar |−x log x+y log y|≤C|x−y|log(e/|x−y|), sum and concavity), and quadratic energy uniformly Lipschitz on β∈I. Thus discretization reduces F by at most C(q,I)log n/n. This also proves rounding estimate needed for (4).

Apply topological fact with ε=1/n to each state λ and F_β, choose its m_λ and discretize path λ→R_n(m_λ), all visited vertices with F≥F(x_λ)−C log n/n. If two states λ,μ choose same maximum, concatenate these paths through their common rounded maximum, then simplify. If their choices differ, necessarily β lies in two-well window. Connect rounded maxima using discretized continuous 1D bridge x(z) from §3, with F≥F_s−C log n/n, then concatenate and simplify. All pair paths simple length≤M, with visited edge-start η satisfying:
- Same basin: F(x_η)≥min(F(x_λ),F(x_μ))−C log n/n.
- Different basin: F(x_η)≥min(F(x_λ),F(x_μ),F_s)−C log n/n.
These bounds are uniform in β and n, independent of the distance between peaks or size of their basins. If rounded maxima coincide, concatenated bridge may be trivial; all bounds still valid.

For any pair path traversing directed edge (η,η'), the ratio π(λ)π(μ)/[π(η)L_{η→η'}] is by (4) and uniform rate bound at most a^{-1} n^C times

 exp[n(F(x_λ)+F(x_μ)−F(x_η)−Fmax)].

If same basin or the minimum in different-basin bound is an endpoint, the exponent ≤C log n because each F endpoint≤Fmax. Otherwise exponent ≤n(F_u+F_o−F_s−Fmax)+C log n=nB_q+C log n, since endpoints assigned different maxima satisfy F(x_λ)≤F(m_λ), F(x_μ)≤F(m_μ) by how chosen. After summing over ≤M² pairs and multiplying path length≤M, canonical path inequality (source Fact D.3) proves gap(L)≥n^{-C} exp(−nB_q) for all β∈I, including both endpoints exactly. This method avoids squaring the communication exponent via Cheeger. If multiple paths share an edge, all are covered by same pointwise bound; no need bound congestion geometrically.

## 5. Matching Rayleigh upper uniformly including shrinking windows

Outside two-well interval B_q=0, trivial upper gap≤2 max exit rate suffices. In the open interval use A={λ:x_{λ,1}≤a}, where a is smaller-branch first coordinate as §3, A^c complement. If crossing by one-box move, |x_{λ,1}−a|≤1/n for either endpoint. Each such x lies within O_q(1/n) in l1 of some y∈Δ↓ with y_1=a: if x_1>a interpolate x with uniform u, which lowers first coordinate, proportion (x_1−a)/(x_1−1/q); distance ||x−u||_1≤2(q−1)(x_1−1/q), so distance O_q(1/n) even if a approaches 1/q. If x_1<a interpolate x with e_1=(1,0,...), dist ||x−e_1||_1=2(1−x_1), and ratio (a−x_1)/(1−x_1), so again O(1/n). All interpolation within sorted simplex. Therefore slice bound and modulus give F(x_λ)≤F_s+C log n/n for crossing states. Edge flow Q(A,A^c) ≤n^C exp[n(F_s−Fmax)] by (4), state count and rates.

Need ensure rounded uniform and ordered wells in opposite sets even when spinodal proximity shrinks. The first-round rounding distance is ≤2(q−1)/n. Suppose rounded one on wrong side (including equality+orientation). Then original peak first coordinate within 2(q−1)/n of a, and along x(z) the distance peak-to-saddle is ≤4(q−1)/n in l1, because x(z) difference first-coordinate gain balances decrease of all smaller coordinates. Entropy modulus gives associated F_peak−F_s ≤C_1 log n/n with C_1 uniform. Since B_q is min of these two differences, nB_q≤C_1 log n. In that regime trivial upper Cd² n≤n^{C_1+C_2}e^{−nB_q} sufficient. Thus whenever nB_q>C_1 log n, rounded maxima lie strictly correct sides and are distinct. By (4) masses of each side are ≥n^{-C} exp[n(F_u−Fmax)] and ≥n^{-C} exp[n(F_o−Fmax)] respectively. Rayleigh quotient of indicator A gives

 gap(L) ≤ Q(A,A^c)/(π(A)π(A^c)) ≤ n^C exp[n(F_s+Fmax−F_u−F_o)]=n^C e^{−nB_q}.

Uniform finite n below q etc absorb into C since compact positive β and all legal rates positive continuous, finite number of state sizes, full gap also positive by source irreducible-sector decomposition. This proves (1) and its sequence claims. In particular if −log gap / log n→∞ then nB_q/log n→∞ by two-sided O(log n), and bounded inverse polynomial iff nB_q=O(log n). 

## 6. Exact vanishing constants

For β approaching β_* from above, β_*<A ensures uniform peak is global, ordered peak is lower. Let δ=β−β_*, k=h''(z_*)>0, positive roots z_± = z_* ±√(2δ/k)+O(δ), by Taylor and nondegenerate h-min. From derivative f'_β,

 B_q = f_β(z_+)−f_β(z_-)= (q−1)/q ∫_{z_-}^{z_+} z(δ−(h(z)−β_*)) dz.

Rescale z=z_*+√(2δ/k) v. Endpoints ±1+O(√δ); integrand z=z_*+O(√δ), bracket δ(1−v²+O(√δ)) uniformly on fixed bounding v interval. Integral of 1−v² over [−1,1] =4/3. Gives (2) with exact constant.

For β approach q− with ε=q−β>0, ordered is global (q>A), uniform lower. Write K=q(q−2)/2>0. Expansion ℓ(z)=q z−K z²+O(z³), h(z)=q−K z+O(z²). Smaller nonzero root z_- = ε/K+O(ε²), by nonzero derivative h'(0)=−K. Then

 B_q=f_β(0)−f_β(z_-)= (q−1)/q ∫_0^{z_-} (ε z−K z²+O(z³)) dz
 = (q−1)/q × ε³/(6K²)(1+o(1)),

as stated in (3). These expansions and (1) yield all transition-width assertions in §1. Note lower saddle-node and upper cubic degeneracy have DIFFERENT activation vanishing powers 3/2 and 3; this reflects one interior fold versus disappearing near-uniform saddle. No extrapolation to exact spinodal eigenvalue/order constant, no other coupling or non-Metropolis generator. Two independent cold mathematical/source reviews passed; no external expert acceptance claimed.