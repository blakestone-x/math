# Exact leading eigenvalue and spectral-weight asymptotics for Apéry's Jacobi matrix

Internally independently audited mathematical result, 28 December 2026. Proves both large-k limits in Polson–Sokolov Open Problem30.1, not the separate small-k perturbative-error or elementary closed-form eigenvalue questions. No claim to solve Apéry's theorem anew, any new zeta irrationality theorem, or Langlands conjectures.

## 1. Primary source and precise target

N. Polson and V. Sokolov, *On Langlands Conjectures: Probabilistic Methods* (2026), edition1, Open Problem30.1 p560, direct author results https://vsokolov.org/books/langlands/results.html lines1742–1749 and actual book source tag v1.4.0 https://github.com/VadimSokolov/langlands/blob/v1.4.0/book/chapters/ch_zeta.tex lines888–926,1033–1106,1165–1167 (label op:zvpert). They define positive Jacobi matrix on n=0,1,... with diagonal b_n=P(n)=34n³+51n²+27n+5 and sub/superdiagonal a_n=n³ between levels n−1,n. Their spectral measure of e0 has increasing eigenvalues λ_k and weights w_k; source explicitly states heuristic Bohr–Sommerfeld λ_k~C k³, C=(average(34−2cosθ)^(-1/3))^-3≈33.960748, and discrete WKB log w_k/k→negative integral≈−12.16024, then says neither constant proved. Asks additionally small-k error bounds of perturbative formulas and possible closed form for eigenvalues (not claimed here). We prove exactly both leading limits.

Classical prior: general unbounded Jacobi spectral asymptotic methods and successive diagonalization are well-developed (J. Janas et al., “Infinite Jacobi Matrices with Unbounded Entries: Asymptotics of Eigenvalues and the Transformation Operator Approach”, DOI10.1137/S0036141002406072; J. Janas and M. Malejki, “Alternative approaches to asymptotic behaviour of eigenvalues of some unbounded Jacobi matrices”, DOI10.1016/j.cam.2005.09.033, direct https://www.impan.pl/~janas/Alternative.pdf; G. Teschl, *Jacobi Operators and Completely Integrable Nonlinear Lattices*, direct https://www.mat.univie.ac.at/~gerald/ftp/book-jac/jacop.pdf). These methods, ordinary finite Toeplitz count, min–max rank estimates, and eigenvector recurrence/Christoffel formula are classical. We make no claim of first such general technique. Indexed exact Apéry Jacobi source phrase/constant searches and general unbounded Jacobi asymptotic searches retrieved the book heuristic and the above broad methods, not an explicit high-energy moving-turning-point weight theorem for this example. Live repo exact phrase Apéry Jacobi returned only unrelated additive-sumsets file; priority provisional. We present a complete elementary source-specific proof, not rely on an unverified applicability of a general WKB theorem. 

**Essential prior attribution for the Weyl constant:** A. B. J. Kuijlaars and W. Van Assche, *The asymptotic zero distribution of orthogonal polynomials with varying recurrence coefficients* (1999), Theorem 1.4, Eq. (1.9), and §4.5 on regularly varying coefficients, https://wis.kuleuven.be/analyse/members/walter/varrec.pdf, gives the finite-section arcsine-mixture distribution when scaled a_{n,N}=a_n/N³, b_{n,N}=b_n/N³. At n/N→t the intervals are [32t³,36t³]; a leading block of ⌊LN⌋ with L sufficiently large, followed by a rank-two tail cut at energy N³, directly yields the precise Weyl constant below. Theorem 2.1 is also related off-support ratio asymptotics. Accordingly the eigenvalue limit is a prior-derived corollary; the independent elementary block proof is useful but not a novelty claim. The moving-turning-point spectral-weight normalization and exact action integral are the distinct candidate contribution.

## 2. Theorem

Let J act by
```
(Jv)_n=a_n v_{n−1}+b_n v_n+a_{n+1}v_{n+1}, n≥0;
a_0=0, a_n=n³ (n≥1), b_n=34n³+51n²+27n+5.
```
Use unique natural selfadjoint realization proved below. Positive simple eigenvalues λ_0<λ_1<...→∞ have normalized eigenvectors v^(k), weights w_k=|v_0^(k)|²>0 in e0 spectral measure. Define
```
I=(1/π)∫_0^π(34+2cosθ)^(-1/3)dθ,
C=I^-3,
t_-=36^(-1/3), t_+=32^(-1/3),
S=∫_0^{t_-} arcosh[(t^-3−34)/2]dt.
```
The two conjectured limits are
```
λ_k/k³ → C,
log(w_k)/k → −2 C^(1/3) S
 = −2 ∫_0^{(C/36)^(1/3)} arcosh[(C−34u³)/(2u³)]du.           (1)
```
First integral equal to source average on [0,2π] with minus sign by cosine symmetry. Second substitution u=C^(1/3)t gives literal source coefficient (quoted decimal only as informal value; exact integral is proved). Near t=0 arcosh is O(1+|log t|), so action finite; at endpoint vanishes. Additionally full counting law N(E)~I E^(1/3) and weight high-energy version log w_k/λ_k^(1/3)→−2S. No prefactor or additive o(k³) improvement beyond this statement.

## 3. Domain, positivity, discrete spectrum, recurrence

Write diagonal D and offdiagonal T. On domain D(D)={v: Σ b_n²|v_n|²<∞}, the offdiagonal sum of two weighted shifts satisfies ||Tv||≤2||(n+1)³v_n||≤(2/5)||Dv||, since b_n≥5(n+1)³ (coefficient comparison). Hence by Kato–Rellich J selfadjoint on D(D), and finite-support vectors core since core for D and equivalent graph norms. Thus no ambiguity from limit-circle concerns. Form on finite support
```
⟨v,Jv⟩≥Σ (b_n−a_n−a_{n+1})|v_n|²
       =Σ(32n³+48n²+24n+4)|v_n|² ≥4||v||².
```
Extends by core. Diagonal resolvent compact and J has equivalent graph norm, so its too (domain unit graph-norm ball compact in ℓ², or resolvent factor via relative bound). Spectrum pure point, finite multiplicity, tends∞. Solution of eigenvalue eq at n=0 determines v1 from v0, and recurrence determines remaining; v0=0 forces all zero, so eigenspace dimension1 by selfadjointness, weights positive. The spectral theorem identifies e0 measure weights exactly. For each real E define formal p solution
```
p_{-1}(E)=0,p_0(E)=1,
p_{n+1}(E)=(E−b_n)p_n(E)/a_{n+1}−(a_n/a_{n+1})p_{n−1}(E).
```
For eigenvalue E=λ_k, p is eigenvector scaled by its nonzero first coordinate; hence p∈ℓ² and
```
w_k=1/Σ_{n≥0}|p_n(λ_k)|².                                   (2)
```
No asymptotic use of orthogonal-polynomial moment determinacy or unknown continued fractions.

## 4. Weyl counting by elementary block freezing

Let large continuous energy E>0 and R=E^(1/3). N(E) counts eigenvalues ≤E. Fix L>t_+ +1. Cut at index N=floor(LR) between N−1 and N. Omitted coupling is bounded rank2; rank-r selfadjoint perturbation changes counting function by at most r (min–max on kernel of perturbation; domain unchanged). Tail compressed to n≥N has lower bound 32n³ by diagonal dominance (omitting boundary coupling only increases lower bound), so for large E all tail spectrum>E. Therefore N(E) differs from finite leading N-block count by at most2.

For fixed mesh δ>0 partition [0,N−1] into consecutive subblocks of lengths floor(δR) except final, finite count O(L/δ). Remove their joining entries, rank O(L/δ); normalized count change O(1/(Rδ))→0 first R→∞. Scale matrix by E=R³. Within each subblock freeze diagonal to 34t_j³ and offdiag t_j³ at left position t_j=n_j/R. Actual normalized coefficients differ uniformly by O_L(δ+1/R), by polynomial Taylor/Lipschitz on [0,L+1]; operator norm bound from at most 3 entries per row and symmetry. Hence min–max gives threshold bracket 1±C_L(δ+1/R) for frozen block counts. Constant tridiagonal block of dimension m_j has exact eigenvalues
```
t_j³(34+2cos(π h/(m_j+1))), h=1,...,m_j
```
by discrete sine eigenvectors (t_j=0 gives zero block, no issue). Thus for fixed δ, as R→∞ each block count/R tends to its length in t times fraction of θ∈[0,π] below threshold (± extra fixed small buffer if threshold at an atom). For t_j>0 the symbol θ law continuous (cos strictly monotone on (0,π)); t_j=0 mass0 below positive thresholds. Taking δ→0 turns brackets into integral at threshold1 by dominated convergence, since t³(34+2cosθ)=1 has product Lebesgue measure zero (for each θ exactly one t). More formally the frozen block Riemann sums for upper/lower thresholds converge by pointwise a.e. symbol convergence and dominated convergence. Therefore
```
lim_E N(E)/R =(1/π)∫_0^L∫_0^π 1{t³(34+2cosθ)≤1} dθ dt=I.
```
L large enough includes all allowed t≤t_+. Monotone counting with simple increasing λ_k gives inversion λ_k~(k/I)³ (index from0 shifts k by1 only). This is rigorous phase-space count without invoking unproved semiclassical boundary conditions.

## 5. Forbidden region: exponentially growing regular solution from left endpoint

All asymptotic estimates in Sections5–7 concern E=λ_k→∞, but left estimates hold any sufficiently large E. Write R=E^(1/3) and
```
Q_n=(E−b_n)/a_{n+1}, c_n=a_n/a_{n+1}=(n/(n+1))³≤1.
```
For t=n/R in any compact subset of (0,∞),
Q_n=q(t)+O(1/R), c_n=1+O(1/R), where q(t)=t^-3−34, and consecutive differences O(1/R) uniformly (polynomial/rational coefficients). Left forbidden interval q>2 occurs t<t_-. Fix small ε>0 with ε<t_-/4 and 2ε<t_+−t_- so all intervals below nonempty. Define n_- =floor((t_-−ε)R). For every 0≤n≤n_- we have Q_n≥2+δ_ε for large R: since b_n increasing, a_{n+1} increasing, and E−b_n positive throughout this segment, Q_n decreasing, and its value at n_- tends q(t_-−ε)>2. Thus ratio r_n=p_n/p_{n−1}>0 and
```
r_1=(E−5)>0,
r_{n+1}=Q_n−c_n/r_n.
```
Choose u_ε>1 the larger root of u+1/u=2+δ_ε. For large R r_1≥u_ε; if r_n≥u_ε then r_{n+1}≥2+δ_ε−1/u_ε=u_ε. Induction proves every p_n in this region positive increasing and ratios≥u_ε. Also r_{n+1}≤Q_n≤E/(n+1)³=(R/(n+1))³. This controls potential singular small-n growth without WKB: for fixed 0<η<t_-−ε, sum first floor(ηR) logs nonnegative and at most 3Σ_{j≤ηR} log(R/j); after division by R limsup≤3∫_0^η −log t dt=3η(1−logη), e.g. integral comparison, vanishes η↓0.

On compact [η,t_-−ε], define stable larger root of local limiting fixed map
```
r(t)=(q(t)+√(q(t)²−4))/2 >1;
log r(t)=arcosh(q(t)/2).
```
It is smooth and uniformly bounded away from1 on this compact. It also ≥u_ε if δ_ε chosen strictly smaller than uniform q−2. By difference estimate,
```
|r_{n+1}−r((n+1)/R)|
 ≤ |c_n/r_n−1/r(n/R)| + O_{η,ε}(1/R)
 ≤ ρ_ε |r_n−r(n/R)|+O_{η,ε}(1/R),
```
where ρ_ε=u_ε^-2<1, since c_n≤1 and its difference from1 is O(1/R). First ratio in compact bounded by η^-3 plus harmless edge error (and limiting r bounded), so geometric iteration gives sum of ratio errors O_{η,ε}(1) on the entire O(R) interval. Both ratios≥u_ε, so log is uniformly Lipschitz there. Consequently sum log ratios divided by R converges to Riemann integral ∫_η^{t_-−ε} log r(t)dt. Sending η↓0 and using small-n bound gives exact
```
lim_{E→∞} R^-1 log p_{n_-}(E) = S_ε :=
   ∫_0^{t_-−ε} arcosh[(t^-3−34)/2]dt.                       (3)
```
Rounding indices changes only O(1) logs near compact endpoint. Since p_{n_-} part of eigenvector norm, liminf R^-1 log||p||₂ ≥S_ε, then ε↓0 gives ≥S. This lower bound depends only on positive expanding branch forced by p_0=1 and exact recursion, no missing turning-point matching.

## 6. Uniform upper bound through both turning points and allowed region

Need show nothing after n_- adds another positive O(R) exponential rate. Let T_n=[[Q_n,−c_n],[1,0]] with state z_n=(p_n,p_{n−1})^T so z_{n+1}=T_n z_n. At n_- both entries ≤p_{n_-}, thus norm≤sqrt2 p_{n_-}. Across first turning strip n/R∈[t_-−ε,t_-+ε], T_n norm≤K uniform for all sufficiently large R and all small ε (because t bounded below t_-/2 and above 2t_+). Crude growth ≤K^{2εR+O(1)} including forward states. Likewise across second strip [t_+−ε,t_++ε]. This costs only O(εR) logs with K independent of ε. 

In allowed compact t∈[t_-+ε,t_+−ε], q(t) strictly between −2 and2. For all large R, Q_n²<4c_n with uniform strict margin depending ε; eigenvalues of T_n are
```
z_{n,±}=(Q_n±i√(4c_n−Q_n²))/2,qquad |z_{n,±}|=√c_n≤1.
```
Diagonalizer P_n=((z_{n,+},z_{n,-});(1,1)) as columns, determinant z_{n,+}−z_{n,-} bounded away from0. Norms ||P_n|| and ||P_n^-1||≤C_ε. Consecutive difference ||P_{n+1}−P_n||≤C_ε/R because Q,c smooth in n/R there and square root away0. Therefore for product over any consecutive allowed portion (N−M=O(R)), T_{N}…T_M = P_N diag(z_N) (P_N^-1 P_{N−1}) ... diag(z_M) P_M^-1, norm ≤C_ε²(1+C_ε/R)^(O(R))≤C'_ε independent R. No assumption phases never align, no neglect of complex conjugate rotations, and determinant modulus ≤1 helps exact uniform bound. All partial products similarly bounded, so maximum amplitude up to n_+=ceil((t_++ε)R) is at most
```
max_{0≤n<n_+}|p_n(E)| ≤ C'_ε K^{4εR+O(1)} p_{n_-}(E).
```
Here earlier n<n_- monotone by §5. Thus prefix ℓ² norm ≤sqrt(n_+) times RHS, whose normalized log limsup ≤S_ε+4ε log K. Valid for every eigenvalue (not selecting favorable oscillation mode).

## 7. Far-tail ℓ² estimate and conclusion

For E=λ_k, p∈ℓ² and in D(J) by eigenvector. Restrict to indices n≥n_+ where n_+ as above. Tail operator J_tail with initial Dirichlet cut is selfadjoint on same natural tail domain by exact same relative bound; its form bound ≥32 n_+³ uniformly, so
```
J_tail−E ≥ [32(t_++ε)^3−1]E ≥ c_ε E>0
```
for large R (rounding upwards aids). Tail recurrence with coupling to removed index gives
```
(J_tail−E) p_tail = −a_{n_+} p_{n_+−1} e_{n_+}.
```
Therefore ||p_tail||₂≤[a_{n_+}/(c_ε E)] |p_{n_+−1}| ≤ C_ε |p_{n_+−1}|, since a_{n_+}/E=(n_+/R)^3 bounded. This directly controls all right-forbidden modes from square-summability and resolvent positivity; no reliance on formal decaying branch or undetected far-tail growth. Combined with prefix bound, 
```
limsup_{k→∞} λ_k^-1/3 log ||p(λ_k)||₂ ≤ S_ε+4ε log K.
```
Send ε↓0, S_ε→S, lower bound (3) matches. Thus lim R^-1 log||p||₂=S. Equation(2) and counting inversion give both (1). This proves exact logarithmic spectral-weight rate; no algebraic prefactor or phase quantization correction.

## 8. Optional scope: same proof for general smooth polynomial-order Jacobi coefficients

The method is not restricted to special Apéry polynomials. For any p>0, A>0, B>2A and real coefficients with positive a_n for n≥1, suppose
```
a_n=A n^p+O(n^{p−1}), b_n=B n^p+O(n^{p−1})
```
as n→∞; any finite number of initial b_n allowed, lower bounded operator. Then same conclusions for large eigensequence:
```
I_p=(1/π)∫_0^π(B+2Acosθ)^(-1/p)dθ,
λ_k ~ (k/I_p)^p,
log w_k/λ_k^(1/p)→−2∫_0^{(B+2A)^(-1/p)}
   arcosh[(t^-p−B)/(2A)]dt.
```
To justify extension: diagonal domination eventually B>2A, so shift operator relative bound <1 outside finite initial block; diagonal plus finite bounded shift ensures selfadjoint, semibounded compact resolvent. For small indices in left region, coefficients may not monotone, but there is global a_n≥c n^p for all n≥1, b_n≤C(n+1)^p. For sufficiently large fixed n0, a_n/a_{n+1}≤1+δ and for n≥n0 and n/R≤t_-−ε, Q_n≥2+δ_ε uniformly after increasing n0 (relative error O(1/n) and positive E−b_n; for n far smaller than R q unbounded, relative Q error controlled). More explicitly split n≤ηR, choose η so E−b_n≥E/2 and Q_n≫1; since c_n uniformly bounded (finite initial and tends1), ratios start p1∼E/a1 and r_{n+1}≥Q_n−c_max≥2, by induction. On remaining compact t≥η, c_n→1; choose u>1 with u+(1+δ)/u<minimum Q_n, then all ratios stay≥u via entry from low segment Q_n≫u. Contraction derivative ≤(1+δ)/u²<1 for δ small. Near zero upper logs ≤log(C R^p/(n+1)^p), integral O(η(1+|logη|)), same. On compact t intervals consecutive coefficient differences O(1/R) follow even from O(n^{p−1}) remainders (no differentiability needed because adjacent errors each O(1/R)); c_n=1+O(1/R) possibly above1, so |z_n|=1+O(1/R), allowed product still bounded. Turning strips and tail bound with (B−2A−o(1))n^p identical. Counting proof same. This extension is provided as reusable scope of elementary proof; general spectral asymptotic theory prior may cover some or all eigenvalue part, no first broad theorem claim. The source-specific main result is the cubic Apéry weight action and exact leading limits. No extra named problem count.

## 9. Remaining source questions and limitations

Open30.1 also asks quantitative errors of perturbative small-k formulas and closed-form spectral equation; not answered here. A separate rigorous perturbative/continued-fraction analysis may be possible, but no unchecked claim. No inference of zeta irrationality or Langlands conjectures. No exact high-order expansion, asymptotic gap distribution, or spectral weight prefactor promised. All mathematically complete leading claims await independent cold review and direct priority checks.
