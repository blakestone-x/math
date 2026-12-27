# Gradual reaction-diffusion cutoffs: exact leading speed shift for all noncritical fast positive-speed fronts

Mathematical theorem, 2026-12-27. Two independent internal mathematical and source audits passed; priority provisional. No physical experiment claim.

## 1. Primary source and exact scope

R. D. Benguria and M. C. Depassier, “Shift in the speed of reaction-diffusion equation with a cut-off: pushed and bistable fronts,” Physica D 280–281 (2014), 38–43, DOI 10.1016/j.physd.2014.04.010, arXiv:1312.5705, https://arxiv.org/pdf/1312.5705. Equations (3),(4),(9)–(18) concern the Heaviside cutoff. In §IV physical p.11, arXiv lines 667–669, the authors expressly raise extension to gradual cutoffs via their variational approach. Their reference [20] is N. Popović, Physica D 241 (2012) 1976–1984, “A geometric analysis of front propagation in an integrable Nagumo equation with a linear cut-off,” which studies the Maxwell point c0=0. Earlier rigorous geometric hard-cutoff results on Nagumo and degenerate reaction laws, and Benguria–Depassier–Haikala 2007 variational powers, are prior. The result below treats an arbitrary smooth cutoff shape (even nonmonotone within its transition interval) and every **positive-speed fast front** satisfying stated noncritical conditions. It uses a finite phase-plane difference identity whose limiting weight is exactly the source's optimizing variational weight times the uncut slope. It is not an assertion that all possible gradual profiles, all zero or negative propagation speeds, or pulled fronts have been covered.

## 2. Precise theorem

Consider u_t=u_xx+f(u), with f in C²[0,1], f(0)=f(1)=0, f'(1)<0. Assume it admits a strictly decreasing front U0 from 1 to 0 with speed c0>0. Let
a=f'(0), lambda=(c0+sqrt(c0²−4a))/2, r=c0−lambda=a/lambda,
alpha=r/lambda=a/lambda², delta=1−alpha=(lambda−r)/lambda>0.
Assume c0²>4a and that the given front has the fast leading edge: P(u)=−U0'(U0^{-1}(u)) satisfies P(u)/u→lambda as u↓0. These are exactly noncritical fast fronts, including usual pushed monostable and positive-speed bistable waves (and degenerate leading reaction when a=0). At u=1 the front is on the positive-slope branch described below.

Fix any smooth chi:[0,infinity)->[0,1], chi=0 on [0,eta] for some 0<eta<1 and chi=1 on [1,infinity). Put f_epsilon(u)=f(u)chi(u/epsilon). For all sufficiently small epsilon>0 there is a strictly decreasing front from 1 to 0 with positive speed c_epsilon→c0, and this is the unique positive speed of such a front.

Normalize the source weight
g(u)=exp(c0 z(u)) times a constant chosen so lim_{u↓0} u^{c0/lambda}g(u)=1,
where z(u)=U0^{-1}(u). Define A=integral_0^1 P(u)g(u)du, finite and strictly positive.

When a!=0, let W(y) be the positive solution, y>0,
y W'(y)=c0−W(y)−a chi(y)/W(y), W(y)=c0 for 0<y<=eta.
Set W1=W(1). Then
B_chi=(W1−lambda)[(lambda−r)/(W1−r)]^alpha,
and the exact shift is
c_epsilon−c0 = −(lambda/A) B_chi epsilon^delta + o(epsilon^delta).

If chi is genuinely suppressing the reaction near0 (as assumed), W1−lambda has sign a and is nonzero. Hence the leading coefficient has opposite sign to a. For the Heaviside cutoff W1=c0 and B_chi=r delta^alpha; the formula reduces to −a delta^alpha epsilon^delta/A, exactly the 2014 source's hard-cutoff coefficient with K=1/A. The Heaviside comparison is arithmetic and the same ODE can be interpreted piecewise; the theorem as written uses smooth chi.

When a=0 and f(u)~b u^m with b!=0, m>1, the leading result is instead
c_epsilon−c0 = −(b/A) epsilon^m integral_0^1 y^{m−1}[1−chi(y)]dy + o(epsilon^m).
More generally, if a=0 and f has a fixed sign near0 with f not identically zero in every sufficiently small neighborhood of0, then
c_epsilon−c0 = −(1/A) integral_0^epsilon f(u)[1−chi(u/epsilon)]/u du (1+o(1)),
provided this integral is not zero (automatic for e.g. strictly positive or negative f near0). The constant-sign assumption is only for the relative asymptotic, to avoid cancellation; absolute error controlled by o(1) times integral of |f|/u also holds without it.

For a=0, the hard-cutoff factor is 1/m and matches source equations (4),(15). Both formulas retain actual cutoff-shape dependence.

## 3. Phase branches and existence of the cutoff front

The phase equation is P P'−cP+f=0, P>0 for 0<u<1, P(0)=P(1)=0. Equivalently P'=c−f/P. For each c near c0, use lambda(c) the fast root of lambda²−c lambda+a=0; this root is positive, smooth and strictly increasing in c, with derivative lambda/(lambda−r)>0. In log coordinate tau=log u, z=P/u solves
dz/dtau=c−z−[f(u)/u]/z.
At u=0, z=lambda(c) is a stable equilibrium for increasing tau, its derivative in z is −1+a/lambda(c)² uniformly negative. There is a unique fast positive branch P_c^fast on a fixed small interval (0,u0] with P_c^fast/u=lambda(c)+O(u), uniformly in nearby c. For detail, set z=lambda(c)+h and write h'=-delta(c)h+R_c(h,e^tau), where R=O(h²+e^tau), locally Lipschitz in h with constant O(|h|+e^tau). Solve
h(tau)=integral_{−infinity}^tau e^{-delta(c)(tau−s)}R_c(h(s),e^s)ds
by contraction on sup e^{-tau}|h(tau)|<=C for tau<=log u0 sufficiently negative. Uniqueness among any branches tending to the root follows by subtracting their ODEs: coefficient bounded above by a negative constant near that root; integrate the difference starting at tau→−infinity. This also gives continuous dependence on c by uniform contraction. The supplied uncut P equals this fast branch at c0 by uniqueness.

At u=1, the positive branch P_c^out from the hyperbolic equilibrium 1 satisfies
P_c^out(u)~b(c)(1−u), b(c)=(-c+sqrt(c²−4f'(1)))/2>0.
This follows from the ordinary hyperbolic invariant-manifold theorem for the traveling-wave system U'=−P, P'_z=f(U)−cP (equivalently phase equation), selecting the positive unstable branch leaving (1,0) in the traveling coordinate. Its parameter dependence is continuous; hence P_c^out extends positively on [u0,1) for c sufficiently close to c0, since P=P_c0>0 there. At c0 the two branches match.

For the cutoff inner branch P_{epsilon,c}, the equation P'=c−f_epsilon/P has exact solution c u on 0<u<=eta epsilon. Continue from there in positive phase space. In the scaled coordinate y=u/epsilon, w=P_{epsilon,c}/u solves
y w'=c−w−[f(epsilon y)/(epsilon y)] chi(y)/w.
For c in a sufficiently small fixed compact neighborhood of c0 and any fixed bounded y interval starting at eta, the solutions converge uniformly as epsilon→0 to W_c(y), characterized by c, a and cutoff chi in the corresponding limiting equation. Indeed, the limiting W_c stays in the compact interval between c and lambda(c): for a>0, at lambda(c) derivative nonnegative and at c nonpositive; for a<0 the inequalities reverse. For a=0, W_c identically c. These intervals stay uniformly bounded away from zero for c near c0; continuous ODE dependence therefore gives existence and convergence of actual solutions through every fixed M. For y>=1, the limiting equation is
dW_c/dlog y=−(W_c−lambda(c))(W_c−r(c))/W_c.
Throughout the invariant interval W_c−r(c)>0 uniformly, so W_c approaches lambda(c) at a uniform exponential rate in log y. Choose M0 large so all W_c(M0) lie well inside a small fixed root-neighborhood, and then epsilon small so the same is true for the actual solution at u=M0 epsilon. For M0 epsilon<=u<=u0, both actual w and uncut fast z remain within that neighborhood: the log-u dynamics with f(u)/u=a+O(u) point inward at its endpoints if u0 small. Difference of actual and uncut solutions at fixed c now satisfies a homogeneous linear scalar equation, with coefficient
−1+[f(u)/u]/(w z)<=−gamma<0
for some fixed gamma, uniformly in nearby c. Consequently
|P_{epsilon,c}(u)/u−P_c^fast(u)/u|<=C (M0 epsilon/u)^gamma
on this interval, including u0. This proves uniform convergence of the inner shooting value at u0 to the fast uncut shooting value.

The two shooting values at u0 have strict opposite monotonicities in c. For two speeds c2>c1, the fast inner branches start with slopes lambda(c2)>lambda(c1), and the cutoff inner branches start with slopes c2>c1. Their positive difference cannot first cross zero as u increases, since at equality the derivative difference is c2−c1>0. For the outer branches the slopes b(c2)<b(c1) give negative difference near1, which cannot first cross to the opposite sign when integrating backward, for the same derivative reason. Thus near the matching c0, the uncut inner-minus-outer function is strictly increasing, with zero at c0. The cutoff counterpart is continuous and converges uniformly at u0, so for every sufficiently small epsilon it has a unique zero c_epsilon in the neighborhood, and c_epsilon→c0. At this speed, glue the phase branches at u0; the differential equation and uniqueness give a smooth positive solution on (0,1). Its linear vanishing at both endpoints implies z(u)=−integral du/P_epsilon(u) diverges to opposite infinities, producing the claimed traveling front on R.

Global uniqueness among positive speeds of monotone fronts follows without excluding additional zeros of f: every such front must coincide with P=c u in the zero-reaction interval (solve the first-order phase ODE and use P(0)=0), so for c2>c1 its phase lies strictly above the other by the no-crossing argument throughout (0,1). But its slope at1 is b(c2)<b(c1), contradiction. No existence statement for a nonpositive cutoff front is needed. The chosen c_epsilon stays positive.

## 4. Quantitative outer matching and exact weighted identity

Write P_e=P_{epsilon,c_epsilon}, v=P_e−P, Δc=c_epsilon−c0 and
a_e(u)=f(u)/(P(u)P_e(u)), a_0(u)=f(u)/P(u)^2.
The **exact** phase difference is
v'=Δc+a_e v + f(u)[1−chi(u/epsilon)]/P_e(u).
In particular for u>=epsilon,
v(u)=−Δc integral_u^1 exp(−integral_u^s a_e(w)dw)ds.                 (1)
To see this, solve the linear ODE backward up to s<1, then let s↑1. The boundary term vanishes because v(s)→0 and a_e>0 near1 (f'(1)<0). The integral is finite, and on compact subintervals away from 1 all coefficients are bounded. Formula (1) implies the sign of v(u) is opposite that of Δc, and provides a uniform strictly positive proportionality factor at u0, since P_e coincides with the nearby outer branch there.

In log u coordinates, subtract z_e=P_e/u and z0=P/u. On [M0 epsilon,u0],
d(z_e−z0)/dlog u = Δc + [−1+(f(u)/u)/(z_e z0)](z_e−z0),
with coefficient <=−gamma<0 uniformly as above (c_epsilon approaches c0). At u0, by forward integration,
z_e(u0)−z0(u0)=A_e+Δc D_e,
where |A_e|<=C epsilon^gamma and D_e>=0. By outer identity (1), the left side also equals −Δc times a factor uniformly bounded below by a positive constant. Thus
|Δc|<=C epsilon^gamma.
By the same scalar integration at every u in this interval,
|z_e(u)−z0(u)|<=C[(M0 epsilon/u)^gamma+epsilon^gamma].                (2)

Define L0(u)=exp(−integral_{u0}^u a_0(w)dw). Near0, P/u=lambda+O(u), so a_0(u)=alpha/u+O(1). Thus L0(u)~C0 u^{−alpha}, C0>0, and L0 integrable there because alpha<1. Near1 it is bounded and tends zero because a_0 positive; hence 0<I:=integral_0^1 L0<infinity.

Note a_0=(c0−P')/P and g'/g=−c0/P. Therefore L0 is exactly a constant multiple of P g. With the chosen normalization of g, C0/I=lambda/A. This identity is also the normalization of the source's variational denominator, which by its equation (7) is c0 integral (−g²/g')=integral gP. The normalization exists: P/u=lambda+O(u) gives z(u)=−(1/lambda)log u+constant+O(u).

For any fixed M>=M0 and u=M epsilon, (2) gives
integral_{M epsilon}^{u0}|a_e−a_0|<=C(M0/M)^gamma + C epsilon^gamma log(1/epsilon).
Indeed difference of reciprocals of z-products is bounded by a constant times |z_e−z0|, and f(u)/u is bounded near0, yielding the stated integrals with measure du/u.

Consequently the denominator in (1), denoted D_e(u), satisfies
e^{-C(M0/M)^gamma} I <= liminf_{epsilon↓0} L0(M epsilon)D_e(M epsilon)
<= limsup_{epsilon↓0} L0(M epsilon)D_e(M epsilon) <= e^{C(M0/M)^gamma} I.      (3)
For s<=u0 this follows by comparing the two exponents and integrating L0(s), with missing interval (0,M epsilon) negligible. For s>=u0, factor the exponent at u0; the ratio of factors accumulated to u0 is bounded by the same exponent error. On [u0,1], exp(−integral_{u0}^s a_e) converges pointwise to L0(s) by continuous outer shooting dependence. It is uniformly bounded because a_e is uniformly bounded on compact intervals away from1 and nonnegative near1. Dominated convergence completes (3). No matching is asserted uniformly down to u=epsilon independently of M.

## 5. Nonzero derivative: exact cutoff-shape coefficient

Suppose a!=0. By inner scaled convergence at every fixed M,
v(M epsilon)/epsilon→M[W(M)−lambda].
Formula (1), L0(M epsilon)~C0(M epsilon)^{-alpha}, and (3) show that the normalized speed defect Δc/epsilon^{1−alpha} differs in its subsequential bounds from
−(C0/I) M^{1−alpha}[W(M)−lambda]
only by multiplicative factors tending to one as M→infinity. More explicitly, for fixed M the numerator limit of −v(M epsilon)L0(M epsilon)/epsilon^{1−alpha} is −C0 M^{1−alpha}(W(M)−lambda), and the remaining denominator L0(M epsilon)D_e(M epsilon) has the positive bounds (3).

For y>=1, W solves
dW/dlog y=−(W−lambda)(W−r)/W.
It stays strictly between the fast root and the initial side c0, except possibly equal to c0 temporarily. It cannot reach lambda in finite time: in the full varying-cutoff dynamics the vector field at lambda points toward the side of c0 (or is zero), and scalar uniqueness/comparison with the constant lambda sub- or supersolution gives strict separation at every finite y, starting from c0!=lambda. All denominators W−r positive.

Separating variables on y>=1, using
W/[(W−lambda)(W−r)] = [lambda/(lambda−r)]/(W−lambda) − [r/(lambda−r)]/(W−r),
yields
y^{1−alpha}(W(y)−lambda)=(W1−lambda)[(W(y)−r)/(W1−r)]^alpha.
Since W(y)→lambda, the limit is precisely B_chi in §2, nonzero. Let M→infinity in the bounds derived from (3). They squeeze every limsup/liminf to −(C0/I)B_chi, which equals −lambda B_chi/A. This proves the full leading asymptotic with sharp exponent and coefficient, and avoids unproved interchange of a fixed-u perturbative formula at the moving cutoff scale.

## 6. Vanishing derivative: exact quadrature coefficient

Suppose a=0. Since f is C² with zero first derivative at0, |f(u)|<=C u² near0. On a fixed small interval, P_e starts exactly c_epsilon u in the zero-reaction region. Bootstrap P_e>=c_epsilon u/2: while this holds, |P_e'−c_epsilon|=|f_epsilon/P_e|<=C u, giving |P_e−c_epsilon u|<=C u², and choosing the fixed interval small prevents failure of the bootstrap. Thus P_e/u=c_epsilon+O(u) uniformly down to cutoff and vacuum, and P/u=c0+O(u). Consequently a_e=f/(P P_e) is uniformly bounded near0. Use L_e(u)=exp(−integral_0^u a_e), so L_e(0)=1. L_e→L_0^*(u)=exp(−integral_0^u a_0) pointwise on (0,1) and in L1: uniform boundedness follows from local coefficient bounds and positivity of a_e near1, as before. Both phase slopes vanish at endpoints; integrating the exact weighted difference equation (all u) gives
Δc = −[integral_0^epsilon L_e(u) f(u)(1−chi(u/epsilon))/P_e(u) du] /[integral_0^1 L_e(u)du].       (4)
Indeed (L_e v)'=L_e(Δc+forcing), and endpoint contributions vanish (at zero by finite L_e, at1 by L_e bounded and v→0). At u<=epsilon, uniformly L_e=1+O(epsilon), and P_e/u=c0+o(1). The numerator in (4) is therefore (1/c0) integral f(u)(1−chi)/u with absolute error o(1) times integral |f|/u. The denominator converges to A/c0 because P g tends to c0 at0 and is proportional to L_0^*. This proves the general relative/absolute quadrature theorem, and if f~b u^m the change of variables u=epsilon y gives the claimed coefficient. It also proves the hard-cutoff source formula in the degenerate case, with explicit cutoff-shape integral. If f is identically zero on an initial interval then any sufficiently small cutoff leaves f unchanged and the speed unchanged, separately clear.

## 7. Prior verification, significance and limits

Direct arXiv source inspected. Source equations (3),(4),(15),(16),(18) and example hard coefficient normalization recover exactly; hard-cutoff exponents and coefficients are explicitly prior, not new. The distinct extension is arbitrary gradual profile at a noncritical fast positive-speed front with rigorous global shooting, two-limit matching, exact universal inner scalar flow coefficient for a!=0, and weighted quadrature for a=0. The finite phase weight reduces to the source optimizing weight; no claim of a purely abstract variational derivative proof for all degenerate classes. Prior Popović linear cutoff paper ref.[20] directly checked: title and abstract, Physica D 241 (2012) 1976–1984, expressly Maxwell point c0=0, positive induced speed, special Nagumo, geometric desingularization; not subsumed by positive-speed theorem. Credit related Dumortier–Popović–Kaper 2010 hard bistable Nagumo and Popović 2011 degenerate hard-cutoff family. Classical traveling wave phase plane and hyperbolic invariant manifold are standard.

Current repo queries exact 1312.5705, Benguria Depassier cutoff, Popovic Nagumo returned no result; broad gradual cutoff query errored, no duplicate asserted absolute. Targeted conventional and indexed specialty title/ID search did not find same arbitrary-shape positive-speed exact coefficient. Direct specialist registry coverage not complete, no priority claim. No result for pulled critical c0²=4a (delta=0), Maxwell c0=0, negative speed, or cutoffs that never vanish on an initial neighborhood. The conditional fast-front assumption is explicit; no broad all-front existence claim under only f boundary values. No hardware application or experimental validation.
