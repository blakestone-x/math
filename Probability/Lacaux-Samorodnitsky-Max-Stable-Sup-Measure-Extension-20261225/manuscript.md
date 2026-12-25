# A max-stable extension theorem for self-similar stationary-max-increment processes

Internally reviewed companion manuscript; December 25, 2026. Two independent mathematical reviews passed on the exact original candidate (16,763 bytes, SHA-256 fa417f02b2129b6109d7fb422bc8ee94b1d06d1232d942020c9daa1495c4a1ac). Review receipts: Lacaux-Samorodnitsky-Max-Stable-Extension-Director-Independent-Cold-Audit-20261225.md and Lacaux-Samorodnitsky-Max-Stable-Radial-Averaging-Geometry-Independent-Cold-Audit-20261225.md. This revision changes only reviewed and prior status prose; mathematics unchanged. No external referee acceptance or established priority claimed.

## 1. The stronger question

Lacaux–Samorodnitsky [1], §2 after Eq. (2.7), ask whether a self-similar process with stationary max-increments extends to a stationary self-similar random sup measure. **The original extension question was already answered by Zixuan He [2], December 5, 2026, using the stationary lattice-profile coupling, independent phase, compactness and dilation averaging.** That is credited as prior, not claimed again here. We use their extension theorem as the starting point.

The additional requirement considered here is that, if the prescribed process is itself α-Fréchet (jointly α-max-stable), the entire random sup measure must likewise be α-max-stable. A stationary self-similar extension theorem alone does not ensure this: joint max-stability of nested prefix evaluations does not imply the same property for all evaluations of an arbitrary extension. We give an additional radial intensity construction imposing the max-stability requirement without altering the prefix law.

A process Y with finite nonnegative values is called α-max-stable here if for every positive integer n, the coordinatewise maximum of n independent copies of the entire process, multiplied by n^{-1/α}, has the same finite-dimensional law. We assume α>0, Y(0)=0, and the stationary max-increment property of [1] Eq. (2.3), that for every r≥0 there is a process Y^(r) with the law of Y and the law of (Y(r+t))_{t≥0} equals that of (Y(r)∨Y^(r)(t))_{t≥0}, with all equalities in finite-dimensional distributions. No compatibility of the chosen couplings across r is assumed.

**Theorem.** Every such α-max-stable H-self-similar process admits a stationary H-self-similar α-max-stable random sup measure on R whose prefix law is exactly the whole finite-dimensional law of Y. The random sup measure is finite on compact sets almost surely. For H>0 it has no positive mass at any fixed deterministic point almost surely. For H=0 and H<0 the constant and zero cases are as in the ordinary extension theorem. Restricting to the half-line also gives an extension in the source's domain. More generally, the same max-stable lifting works for a given stationary extension of a stochastically continuous α-max-stable process starting from zero without self-similarity, with the corresponding stationary conclusion; the proof below states the needed local bounds in that form.

The novelty of this strengthening remains provisional. Independent direct WRS comparison of [2] confirms its stated ordinary extension theorem does not assert preservation of max-stability; the general max-stable strengthening was not found. The original stationary/self-similar extension theorem is explicitly not new.

## 2. Basic consequences and topology

The pair property in Eq. (2.3) implies Y(s)≤Y(t) almost surely for each pair of deterministic times 0≤s≤t, by including t=0 in the shifted process. Self-similarity gives Y(t) in law equal to t^HY(1). For H<0 this stochastic order is possible only if Y(1)=0 almost surely. For H=0 equal marginals force all positive-time coordinates to be a single random variable Z; its constant sup density gives a jointly max-stable extension since Z is α-max-stable. For H>0 the ordered pair property and marginal continuity imply stochastic continuity of Y: use an increasing bounded bijective transform y/(1+y) and convergence of its expectations to show convergence in probability, then invert. At zero this follows directly by H>0. The case Y identically zero is trivial.

A finite nonnegative α-max-stable random variable Z has either law identically zero or P(Z≤x)=exp(−c x^{-α}) for x>0, with c∈(0,∞); this follows from homogeneity under integer maxima, extended to all positive real scale ratios by rational approximation and right continuity. In particular
\[
 \mathbb P(Y(b)>x)\le c_1 b^{\alpha H}x^{-\alpha}, \qquad b,x>0. \tag{1}
\]
We will also use the same statement with arbitrary scale coefficient c_b for a non-self-similar stochastically continuous max-stable process. Then c_b→0 as b↓0, since Y(0)=0 and stochastic continuity at zero.

Let \(\mathcal S\) be the compact metrizable space of sup measures on R valued in [0,∞] with the sup-vague topology. Each such measure is represented by its upper-semicontinuous sup density f(x), with M(B)=sup_{x∈B}f(x) (zero on the empty set). Its topology may be constructed explicitly by taking the closed downward hypograph of f/(1+f) in [-∞,∞]×[0,1], with full vertical fibers at both spatial infinities, and the Hausdorff topology on these compact sets. The representing family is closed: downward closure, every base point, and the full fibers at infinity survive Hausdorff limits, and closed fibers yield an upper-semicontinuous density. Thus it is compact. In this topology, evaluation on each open set is lower semicontinuous and on each compact set upper semicontinuous, by choosing approximating points in convergent hypographs. Evaluation on a bounded interval of any endpoint convention is continuous whenever both endpoints have density zero, by squeezing between the open interior and compact closure. Spatial translation, positive spatial dilation, and multiplication of the sup values by a positive constant act continuously as homeomorphisms of the hypograph space. This is the usual sup-vague construction (see [1, §2] and its cited [3]).

Write \(\boldsymbol 0\) for the zero measure, and \(E=\mathcal S\setminus\{\boldsymbol 0\}\). This is a locally compact second countable metrizable space. Every compact subset K of E is contained in a set
\[
 \{m:m([-R,R])\ge a\} \tag{2}
\]
for some finite R and a>0. Indeed the sets U_n={m:m([-n,n])<1/n} are open neighborhoods of zero (upper semicontinuity), decreasing with n, and their intersection is just zero. Since their closed complements need not themselves constitute an open cover of K, one can equivalently argue by contradiction: if K intersects every U_n, choose m_n∈K∩U_n, pass to a limit in K, and (open-set liminf inequality) m((−r,r))=0 for every fixed r; so m=0, contradiction. The set (2) itself is compact in E by upper semicontinuity and excludes zero.

From the ordinary extension theorem [2], choose a stationary H-self-similar random sup measure M_0 with the given prefix law, and let P denote its law on \(\mathcal S\). For H>0, its deterministic point masses vanish and bounded intervals of length b have the distribution Y(b) by stationarity. These properties follow directly from the prior mesh/compactness extension or can be inferred from the prefix law and stationarity: M_0({x}) is bounded by the sup value of a shrinking interval containing x, whose law tends to zero by stochastic continuity at zero; then any endpoint convention gives the same law. For an arbitrary stochastically continuous stationary extension starting at zero the same argument applies. We assume H>0 henceforth (the constant and zero cases were already handled).

## 3. Radial exponent measure via averaging

For c>0 let S_c m=c m be multiplication only of the sup values, not dilation of the spatial domain. For t≥0 define a measure on E by
\[
 Q_t=e^{\alpha t}(S_{e^{-t}})_*(P|_E).
\]
This restriction to E merely omits the zero measure, which cannot contribute to any positive-event probability. The notation also defines Q_t for negative t, though the limit will average t≥0. The measures are stationary in the spatial translation sense and invariant under the normalized spatial dilation \(D_u m(B)=e^{-Hu}m(e^u B)\), since P has these invariances and the actions commute with S_c.

For any bounded open interval I of positive length b, all t and x>0,
\[
 Q_t\{m:m(I)>x\}
 =e^{\alpha t}\mathbb P(M_0(I)>e^t x)
 \le c_1b^{\alpha H}x^{-\alpha}. \tag{3}
\]
For general nonselfsimilar Y replace c_1 b^{αH} by c_b as discussed after (1). The same bound with ≥ in the event holds because Y(b) has no positive atoms. By (2), every compact K⊂E is enclosed in {m:m(J)>a/2} for a bounded open interval J containing [-R,R] and a>0. Thus the measures Q_t have uniformly bounded mass on each compact subset K of E.

Define
\[
 \bar Q_L=\frac1L\int_0^L Q_t\,dt,\quad L>0.
\]
The measures are Radon and have the same uniform local bounds; the integral is well-defined by joint continuity of scalar multiplication. On a second countable locally compact metric space, such a sequence admits a vaguely convergent subsequence: exhaust E by compact subsets contained in subsequent interiors (local compactness and σ-compactness), use a countable dense family of compactly supported continuous tests and a diagonal subsequence, and apply the Riesz representation theorem to the limiting positive functional. Equivalently this is standard vague relative compactness of locally uniformly bounded positive Radon measures. Let ν be such a limit along L_j→∞. Spatial stationarity and normalized spatial dilation invariance survive, by continuity of these homeomorphic actions on E and compact support of transported tests.

The new radial homogeneity is a separate consequence of averaging. For every c>0,
\[
 (S_c)_*Q_t=c^\alpha Q_{t-\log c}.
\]
Let φ be a continuous compactly supported test on E. The difference of the integrals of φ against \((S_c)_*\bar Q_L\) and \(c^\alpha\bar Q_L\) is bounded by \(c^\alpha 2|\log c|\,L^{-1}\|\phi\|_\infty \sup_t Q_t(\operatorname{supp}\phi)\) for sufficiently large L. The bound tends to zero by (3). Since scalar multiplication is a homeomorphism of E, passing to the same vague subsequence proves
\[
 (S_c)_*\nu=c^\alpha\nu,\qquad c>0. \tag{4}
\]
No max-domain-of-attraction assumption on the arbitrary starting extension P is needed. Without this averaging, ordinary subsequential tail-intensity limits need not satisfy (4).

## 4. Exact prefix exponent and local regularity of ν

For a bounded open interval I and positive x, the set {m:m(I)>x} is open in E and has compact closure there: its closure is contained in {m:m(closure I)≥x}, which is compact by upper semicontinuity. The open-set inequality for vague convergence (obtainable by taking compactly supported continuous minorants) and (3) imply
\[
 \nu\{m:m(I)>x\}\le c_1 |I|^{\alpha H}x^{-\alpha}. \tag{5}
\]
Again c_b is substituted if not self-similar. Shrinking deterministic open intervals I to a point y and using either H>0 or c_b→0 gives \(\nu\{m:m(\{y\})>x\}=0\) for every x>0. Hence for each deterministic y the point density is zero ν-almost everywhere. For every fixed compact J, it follows from a larger open interval and (5), by sending x→∞, that ν-almost every m is finite on J. A countable compact exhaustion of R then gives local finiteness of m for ν-almost every m. The bound (5) also gives finite mass of {m:m(J)>x} for every compact J and x>0. The measure ν is σ-finite, as a Radon measure on σ-compact E.

Fix positive t_1,…,t_k and positive thresholds x_1,…,x_k and put
\[
 F(m)=\max_{1\le i\le k}m((0,t_i])/x_i,\qquad A=\{m:F(m)>1\}.
\]
This event is contained in a compact-away-from-zero set as in (2), and its closure is also so contained by compact evaluation upper semicontinuity. The function F is continuous at ν-almost every m, because all its evaluation endpoints have zero density by (5). Moreover \(\nu\{F=1\}=0\). To prove this, note F(S_c m)=cF(m), and (4) implies \(\nu\{F=z\}=z^{-\alpha}\nu\{F=1\}\). The set {1≤F≤2} has finite ν mass by (5), so uncountably many disjoint level sets with uniformly positive masses are impossible. Thus A is a relatively compact ν-continuity set, allowing convergence of its masses under vague convergence.

Write \(V=-\log\mathbb P(Y(t_i)\le x_i \text{ for all }i)\). This is finite nonnegative; by the α-max-stability of Y,
\[
 \mathbb P(F(M_0)\le z)=\exp(-Vz^{-\alpha}),\quad z>0. \tag{6}
\]
One can derive this directly from the fact that F of the normalized coordinatewise maximum equals the normalized maximum of F of the independent copies. Thus F(M_0) is itself a finite univariate α-max-stable random variable (possibly zero). We obtain
\[
 Q_t(A)=e^{\alpha t}(1-e^{-V e^{-\alpha t}})\longrightarrow V
\]
as t→∞. Its Cesàro average likewise converges to V, and the continuity-set convergence along L_j identifies
\[
 \nu(A)=V. \tag{7}
\]
This is the full joint exponent of the prescribed prefix process, not merely single-interval exponents.

## 5. Poisson random sup measure

Take a Poisson random measure on E with intensity ν, and write its atoms as m_j (there are countably many almost surely, by σ-finiteness). Define the random sup measure candidate by
\[
 M(B)=\sup_j m_j(B).
\]
For any compact J and any rational x>0, only finitely many atoms satisfy m_j(J)>x almost surely, because their Poisson mean is finite by (5). By a countable exhaustion by compacts this holds simultaneously for all needed local windows and thresholds. Each atom is locally finite almost surely by the preceding ν-a.e. property. Their pointwise supremum of upper-semicontinuous densities is then upper semicontinuous: along any converging sequence of points with positive limsup value, choose a positive threshold below that value and a compact neighborhood containing the sequence and its limit; only finitely many atoms can exceed that threshold there, and the maximum of their finitely many upper-semicontinuous functions is upper semicontinuous. If the limsup is zero there is nothing to prove. Local finiteness of M follows either by (5) as x→∞ and the Poisson bound for a supremum exceeding x, or because only finitely many local atoms exceed one. Thus M is a random sup measure (measurability follows from countable suprema on open sets, or the usual Poisson sup-integral construction). It vanishes at every specified deterministic point almost surely because ν assigns zero mass to positive density there.

Stationarity and normalized spatial dilation invariance follow from the corresponding invariances of ν and the Poisson mapping theorem, commuting with the supremum. For n independent copies of M, their maximum comes from superposing n independent Poisson random measures, of intensity nν. Scaling all sup values by \(n^{-1/\alpha}\) pushes this intensity to \(n(n^{-1/\alpha})^\alpha\nu=\nu\), by (4). Hence the entire random sup measure is α-max-stable. The finite-dimensional prefix law follows from the Poisson void formula and (7):
\[
 \mathbb P(M((0,t_i])\le x_i,\ i=1,\ldots,k)=e^{-\nu(A)}
 =\mathbb P(Y(t_i)\le x_i,\ i=1,\ldots,k).
\]
Positive thresholds determine the law of finite nonnegative variables, including possible zero atoms, and t_i=0 is the empty interval. This proves the theorem.

## 6. Prior

[1] C. Lacaux and G. Samorodnitsky, *Time-changed extremal process as a random sup measure*, Bernoulli 22(4) (2016), 1979–2000, DOI 10.3150/15-BEJ717, arXiv:1410.2491v2, https://arxiv.org/abs/1410.2491 . Eq. (2.3) defines stationary max-increments; the question about ordinary extension follows Eq. (2.7). The explicit Fréchet construction in their Cor. 4.4 is already max-stable for their particular process.

[2] Zixuan He, WRS-P003628-v1, December 5, 2026, DOI 10.5281/zenodo.24859625, https://worldresearchstate.com/research/papers/WRS-P003628/v/1/ . This prior result answers the ordinary stationary self-similar extension question with the lattice-profile construction and dilation averaging. We use that established existence result, not claim its priority. The new requirement in the present theorem is simultaneous max-stability of the whole extension, constructed via the additional homogeneous radial exponent-measure limit and Poisson supremum. Independent direct WRS review found that the prior ordinary theorem explicitly does not require max-stability and does not state a max-stable-preserving extension. No novelty is claimed for that theorem.

[3] G. L. O'Brien, P. J. J. F. Torfs and W. Vervaat, *Stationary self-similar extremal processes*, Probability Theory and Related Fields 87 (1990), 97–119, source [1]'s reference [14]. General sup-measure topology and stationary scaling framework are classical. Poisson representations of max-stable processes and sup measures are also classical; novelty, if confirmed, concerns retaining a prescribed nested process law and all spatial symmetries while enforcing homogeneous radial intensity starting from an arbitrary extension.

Indexed exact queries for stationary max-increments, max-stable extensions and random sup measures yielded the source and adjacent extremal process literature (including stronger independent-increment or homogeneous-increment notions), but no exact general stronger extension statement. Independent direct WRS query for max-stable stationary-max-increments extension returned zero matches; [2] is explicitly credited for the ordinary result. This is a provisional priority screen, not exhaustive proof of absence. Priority is provisional; no external acceptance asserted.
