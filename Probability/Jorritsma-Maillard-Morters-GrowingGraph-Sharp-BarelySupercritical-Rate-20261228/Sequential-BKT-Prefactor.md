# Exact sequential infinite-volume BKT prefactor by a critical ODE front

Two independent internal mathematical/source audits passed, exact historical priority uncertain. Same Jorritsma–Maillard–Mörters source arXiv:2512.18937v1, Eq.2.4 and Conjecture 2.6. This note resolves the *sequential limiting giant fraction* prefactor for the exact local branching kernel, not the simultaneous finite-n multiplicative constant. Parent moving-rate proofs are separate. No additional named solve count.

**Prior.** Source Eq.2.4 credits F. Leifhelm, *Inhomogeneous random graphs of preferential attachment type: The size of the giant component near criticality*, University of Cologne master's thesis (2024), ref.[43], for the leading sequential logarithmic asymptotic. The full thesis could not be located in searches; it might contain sharper results and no first-prefactor claim is made. Bollobás–Janson–Riordan, *The phase transition in the uniformly grown random graph has infinite order*, RSA (2005), DOI10.1002/rsa.20041, proves the exponential order in the γ=0 uniformly grown model. The related CHKNS growth process (Callaway, Hopcroft, Kleinberg, Newman, Strogatz, PRE64 041902) and Dorogovtsev–Mendes–Samukhin cond-mat/0106141 discuss exact prefactor asymptotics, including a nonrigorous analysis for exponential growth networks; Durrett's random graph book, chapter 3, identifies the nonrigorous step. CHKNS, which adds randomly sampled old-pair edges at each arrival, has a different limiting kernel from the exact uniformly grown β/max model; its asymptotic constant is not identified with ours. Prior must be credited; targeted exact and source-specific searches found no accessible matching prefactor; the unavailable thesis prevents any priority claim. The moving finite-n source gates do not imply exhaustive priority here.

## 1. Local branching law and statement

Fix 0≤γ<1/2, a=1/2−γ>0, β_c=a/2, β>β_c and κ=sqrt(4β_c(β−β_c))=sqrt(2a(β−β_c)). In log-age x≥0 of a vertex (x=−log of relative age in (0,1]), its children's type process in the local limit is Poisson with intensity
 K_β(x,y)dy = β exp((x−y)/2) exp(−a|x−y|)dy, y≥0.
This follows directly by multiplying source relative-age kernel β min(t,u)^{-γ}max(t,u)^{γ−1} by du=e^{-y}dy (t=e^{-x},u=e^{-y}), and is the source local Poisson branching process with signs of log coordinates reversed. For uniformly chosen vertex, x has density e^{-x} on [0,∞). Let ρ_β(x) be survival probability of this process and θ(β)=∫_0∞ e^{-x}ρ_β(x)dx the asymptotic fixed-β giant fraction, as in source Eq.2.4. Its Poisson fixed-point relation is
 ρ_β(x)=1−e^{-q_β(x)}, q_β(x)=∫_0∞ K_β(x,y)ρ_β(y)dy.
We use known facts θ(β)>0 for β>β_c and θ(β)→0 as β↓β_c, credited to source and antecedents. We do not need the existing leading rate to prove the result here.

Theorem. There exists a unique increasing positive critical profile Q on the entire real line satisfying
 Q''−Q'+γ(1−γ)Q+a²(1−e^{-Q})=0,
 Q(0)=1, Q(−∞)=0, Q(+∞)=∞,
 0≤Q'−γQ≤C for some finite C.
For W(s)=e^{-s/2}Q(s), there exist finite constants A and B<0 such that W(s)=A+Bs+o(1) as s→−∞. Then
 θ(β)∼D_γ exp(−π/(2κ)),
 D_γ=4(1−γ)(−B/a) exp[−(A/B−1/a)/2]∈(0,∞).
The formula is invariant under shifts of critical profile before fixing Q(0)=1. It defines an exact positive scalar in terms of a unique autonomous critical ODE solution, not a numerical approximation or elementary closed-form claim. This is the natural candidate for the same source finite-n constant if a sharp uniform finite-size transfer can be established; that transfer is not proved here.

## 2. Exact survival ODE and centered compactness

For each supercritical β, write q=q_β. Split the integral at y=x:
 q(x)=L(x)+R(x),
 L(x)=β ∫_0^x e^{γ(x−y)}(1−e^{-q(y)})dy,
 R(x)=β ∫_x∞ e^{−(1−γ)(y−x)}(1−e^{-q(y)})dy.
Initially the equivalent expression uses measurable ρ, giving continuous q by dominated convergence on compact x intervals, since the tail kernel is exponentially integrable. Therefore ρ is continuous and differentiation under the integral gives
 q'=γL+(1−γ)R,
 q''−q'+γ(1−γ)q+2aβ(1−e^{-q})=0,
 q'(0)=(1−γ)q(0).
Positive survival from at least one positive-measure set (θ>0) implies q(x)>0 everywhere by strictly positive kernel, hence R(x)>0 everywhere. Thus q'(x)>0 (including γ=0). We have for all x≥0
 γq≤q'≤(1−γ)q, 0≤q'−γq=2aR≤2aβ/(1−γ).
For γ>0 q therefore tends to infinity as x→∞; γ=0 also does, since L(x)≥β(1−e^{-q(0)})x. As β↓β_c, monotonicity in x yields 1−e^{-q(0)}≤θ(β)→0, so q(0)→0. For β close to β_c define x_κ as the unique position q(x_κ)=1. From q'/q≤1−γ we deduce x_κ→∞.

Define shifted Q_κ(s)=q(x_κ+s) for s≥−x_κ. On every fixed compact subset of R, positive lower and upper bounds for Q_κ follow from Q_κ(0)=1 and log derivative bounds above. First, second and third derivatives locally bounded by the ODE and these bounds, uniformly β near β_c. Arzelà-Ascoli and diagonal extraction give subsequential C²_local limit Q with the critical ODE, normalization Q(0)=1, Q>0, Q'≥0, γ Q≤Q'≤(1−γ)Q and Q'−γQ≤C global. In fact Q'>0 everywhere: if zero at a point, ODE gives Q''=−F(Q)<0 there, contradicting nonnegative derivative immediately to the right, where F(z)=γ(1−γ)z+a²(1−e^{-z}) strictly positive for z>0.

The endpoint limits must satisfy Q(−∞)=0 and Q(+∞)=∞. For if one endpoint had a finite strictly positive limit, monotonicity would make Q' integrable on the corresponding half-line. Since Q' and Q'' bounded there by derivative bound and ODE, Q'→0 (nonnegative uniformly continuous integrable function). Then Q''→−F(Q_endpoint)<0, which is incompatible with convergence Q'→0 at either endpoint: integrating over a long positive or negative half-line contradicts boundedness/nonnegativity. This proves the required endpoints.

Uniqueness among the stated increasing critical profiles follows by the phase plane without any appeal to uniqueness of traveling waves. For two profiles with Q'>0, let p_i(z) be their derivative at level z>0. They are positive C¹ functions and
 p_i'(z)=1−F(z)/p_i(z).
If p_1(z_0)−p_2(z_0)≠0 at any positive level, then difference d solves d'=F(z)d/(p_1 p_2); its magnitude grows by exponentiating the positive integral. When γ>0, F(z)≥γ(1−γ)z and p_i(z)≤γ z+C_i, so coefficient≥c/z at large z, hence integral diverges. But |p_1−p_2|≤C_1+C_2 from bounded p_i−γz, contradiction. When γ=0, F(z) bounded below positively at large z and p_i(z)≤C_i, giving the same contradiction even with exponential growth of d. Thus p_1=p_2; the relation ds=dz/p(z) and Q(0)=1 identify profiles. If any candidate increasing profile has a point of zero derivative, the preceding ODE argument rules it out. As every subsequential compact limit is the same, Q_κ→Q in C²_local as κ→0.

Also Q(s)≤C' e^{γs} for s≥0 when γ>0, and Q(s)≤1+C's when γ=0, by integrating Q'≤γQ+C. Hence W(s)=e^{-s/2}Q(s)→0 as s→∞.

## 3. Uniform left-tail control

The shifted log derivative r_κ=Q_κ'/Q_κ satisfies exactly
 r_κ'=−(r_κ−1/2)^2−κ²+2aβ (Q_κ−1+e^{-Q_κ})/Q_κ.
Use 0≤z−1+e^{-z}≤z²/2 and β bounded. Fix ε∈(0,1/4). By Q(−∞)=0, choose S large enough such that Q_κ(−S) is so small for all sufficiently small κ that the last positive term is at most ε²/2 whenever s≤−S (by monotonicity). Then whenever r_κ≤1/2−ε there, r_κ'≤−ε²/2. It cannot cross this threshold upward while Q_κ remains small. Thus on any forward interval of length T>2/ε² within [−x_κ,−S], such an initial value would lead to r_κ<0, contradicting r_κ≥γ≥0. Therefore r_κ(s)>1/2−ε throughout −x_κ≤s≤−S−T for sufficiently small κ. Integrating from s to −S−T, using the compact uniform bound at that endpoint, yields
 Q_κ(s)≤C exp((1/2−ε)s),  −x_κ≤s≤−S−T.
The same bound for Q follows by local convergence.

Set W_κ(s)=e^{-s/2}Q_κ(s). The exact transformed equation is
 W_κ''+κ²W_κ=N_κ(s),
 N_κ(s)=2aβ e^{-s/2}(Q_κ(s)−1+e^{-Q_κ(s)})≥0.
On s≤−S−T in its domain, N_κ(s)≤C exp((1/2−2ε)s). Extend N_κ by zero below −x_κ solely for integrals; then on (−∞,0] all N_κ are bounded by a common integrable exponential left envelope, including |s| and all fixed polynomial factors. Compact convergence gives N_κ(s)→N(s)=a² e^{-s/2}(Q−1+e^{-Q}) for each fixed s. For the critical W, W''=N≥0 everywhere. Convexity, W>0 and W(s)→0 as s→∞ imply W'<0 everywhere (indeed W''>0), and W' nondecreasing. Since N is integrable with first absolute moment on the negative half-line,
 B=W'(0)−∫_{−∞}^0 N(t)dt<0, A=W(0)+∫_{−∞}^0 tN(t)dt,
and integrating W'' gives W(s)=A+Bs+o(1) as s→−∞. W(0)=1, so A finite real, B finite strictly negative. The exponentially small tail error follows immediately from the envelope; no unproved critical asymptotic is used.

## 4. Oscillatory boundary matching gives the multiplicative constant

Variation of constants for W_κ''+κ²W_κ=N_κ from s=0 backwards gives, for −x_κ≤s≤0,
 W_κ(s)=A_κ(s) cos(κs)+B_κ(s) sin(κs)/κ,
 A_κ(s)=1+∫_s^0 [sin(κt)/κ]N_κ(t)dt,
 B_κ(s)=W_κ'(0)−∫_s^0 cos(κt)N_κ(t)dt.
Differentiation cancels the two derivatives of the coefficient integrals and yields
 W_κ'(s)=−κ A_κ(s) sin(κs)+B_κ(s) cos(κs).
At s=−x_κ write A_κ,B_κ for these coefficients. Dominated convergence with the uniform integrable |t|N envelope (and |sin κt|/κ≤|t|) gives A_κ→A and B_κ→B<0.

The source root boundary q'(0)=(1−γ)q(0) is exactly W_κ'(−x_κ)=a W_κ(−x_κ). Put z_κ=κx_κ>0. The boundary equation reads
 (B_κ−a A_κ) cos z_κ+(κ A_κ+a B_κ/κ) sin z_κ=0.
Since B_κ→B<0, the second coefficient is nonzero for κ small, and cos z_κ cannot vanish. Hence
 tan z_κ=κ(A/B−1/a)+o(κ).
Thus z_κ=k_κ π+κ(A/B−1/a)+o(κ) with integer k_κ≥0. If k_κ=0 along a sequence, x_κ would stay bounded, contradicting x_κ→∞. If k_κ≥2 along a sequence, s=−3π/(2κ) lies in the domain and the same dominated convergence gives B_κ(s)→B<0 (since s→−∞). At that s, cos(κs)=0 and sin(κs)=1, giving W_κ(s)=B_κ(s)/κ<0, impossible. Therefore k_κ=1 eventually and
 x_κ=π/κ+d+o(1), d=A/B−1/a.
Then cos z_κ→−1, sin z_κ/κ→−d, and at the root
 W_κ(−x_κ)=A_κ cos z_κ−B_κ sin z_κ/κ →−A+B d=−B/a>0.
Recalling Q_κ(−x_κ)=q_β(0), we obtain the exact positive prefactor at youngest type:
 q_β(0)∼(−B/a) exp(−d/2) exp(−π/(2κ)).
This argument relies on positivity on the whole shifted left interval to select the first oscillatory root, not a heuristic linearization continued past its domain of validity.

## 5. Integrating the type survival law

For each fixed x≥0, q_β(0)→0 and q_β(x)≤q_β(0)e^{(1−γ)x}. Dividing the q ODE by q_β(0), the nonlinear remainder is O(q_β(0)) on every compact x interval, while κ→0. Exact initial values are q(0)/q(0)=1 and q'(0)/q(0)=1−γ=1/2+a. Standard continuous dependence for the linear inhomogeneous ODE shows
 q_β(x)/q_β(0)→e^{x/2}(1+a x)
locally uniformly. Also (1−e^{-q_β(x)})/q_β(0) has the same pointwise limit.

For integration against e^{-x}dx, a single uniform integrable majorant is immediate if γ>0 from q'/q≤1−γ, but we give the endpoint argument valid for all γ. Fix small ε∈(0,1/4). Choose fixed threshold ζ>0 so small that the positive term of the log derivative ODE is ≤ε²/2 when q≤ζ. In original coordinates, as long as q≤ζ and r=q'/q≥1/2+ε, that ODE gives r'≤−ε²/2. Initial r(0)=1−γ≤1; therefore after a fixed bounded time T (or immediately if r(0) below threshold) r≤1/2+ε, and it cannot cross threshold upward while q≤ζ. For all large n/small κ the threshold first hitting location x_ζ exceeds T, since q_β(0)→0 and q'/q≤1−γ. Up to x_ζ,
 q_β(x)/q_β(0)≤C e^{(1/2+ε)x}
by the initial bounded time and subsequent derivative bound. The resulting e^{-x} weighted majorant integrable. By Q_κ→Q locally uniformly, strict monotonicity and full range of Q, x_ζ−x_κ converges to the unique finite s_ζ with Q(s_ζ)=ζ. The remaining tail contributes at most
 ∫_{x_ζ}∞e^{-x}dx/q_β(0)=e^{-x_ζ}/q_β(0)=O(e^{-x_κ/2})→0
by the exact root prefactor already proved. Dominated convergence therefore yields
 θ(β)/q_β(0) →∫_0∞ e^{-x/2}(1+a x)dx=2+4a=4(1−γ).
Substitution completes the theorem.

If one shifts the normalization Q(s) to Q(s+c), the corresponding W becomes e^{c/2}W(s+c), so its constants transform A→e^{c/2}(A+Bc), B→e^{c/2}B. The product (−B/a) exp(−A/(2B)) is invariant, hence so is D_γ. This confirms the intrinsic critical profile prefactor rather than a coordinate artifact.

## 6. Scope and remaining bridge

The proof gives full sequential local survival asymptotic for the independent-edge growing graph source family (all 0≤γ<1/2), assuming only previously established supercritical positivity and critical vanishing. It gives an exact analytic prefactor expressed by a unique normalized ODE profile. It does not prove that the finite graphs at moving β_n have largest component asymptotic to n θ(β_n); establishing that transfer to relative precision is the remaining central issue in source Conjecture2.6. Parent weighted exploration and sprinkling prove the full moving **logarithmic** rate under strict above-window slack but not this relative law. The source unknown boundary window remains open here. No first-prefactor claim absent full Leifhelm thesis comparison and further literature comparison.