# Maxwell stationary fronts: all cutoff shapes, exact hard-cutoff coefficient, logarithmic and degenerate second correction

27 December 2026. Two independent internal mathematical/source audits passed. Companion to positive-speed fast-front gradual cutoff program, not an additional independent count. No empirical or hardware claim.

## 1. Exact primary opening and prior

N. Popović, “A geometric analysis of front propagation in an integrable Nagumo equation with a linear cut-off,” Physica D 241 (2012) 1976–1984, DOI https://doi.org/10.1016/j.physd.2011.05.007, primary author PDF https://webhomes.maths.ed.ac.uk/~npopovic/downloads/P2011c.pdf. Its Proposition 1 Eq.(7), physical p.2, concerns Nagumo at gamma=1/2 (Maxwell c0=0), with linear cutoff chi(y)=min(y,1), and gives c_epsilon=epsilon²/sqrt(2)+o(epsilon²). Section 5 physical p.10 explains that the proof extends to some other cutoff functions but does not handle the Heaviside cutoff: lines 1979–2023 provide the formal expansion 3/sqrt(2) epsilon²+o(epsilon²) and explicitly say rigorous proof beyond the article's scope; they conjecture dependence of the coefficient on cutoff shape. Lines 2030–2066 discuss a logarithmic switchback and say a rigorous proof needs a refined estimate. Related earlier hard-cutoff positive-speed bistable results DPK2010 require 0<gamma<1/2. Benguria–Depassier 2014 arXiv:1312.5705 raises the gradual-cutoff problem and treats nonzero speed via variational coefficients; its formulas formally approach the Maxwell hard leading constant, which is not a first numerical prediction here.

We prove the exact Maxwell hard coefficient, arbitrary cutoff shape including continuous or hard and not necessarily zero on an initial neighborhood, and a precise first logarithmic correction for the nondegenerate zero equilibrium. We also give the sharp next correction for degenerate negative-leading reaction powers. The phase energy identity itself is standard; the content is existence/uniqueness and controlled asymptotic expansion, not novelty of the identity.

## 2. Precise theorem

Let f∈C²[0,1], f(0)=f(1)=0, f'(1)<0, and
F(u)=integral_0^u f(s)ds<0 for all 0<u<1, F(1)=0.
Assume f(u)<0 for u in a fixed initial interval (0,u0]. These conditions allow general, possibly multistable interior reaction laws as long as the stationary front connects 1 to0. Let chi:[0,infinity)->[0,1] be fixed piecewise continuous with finitely many discontinuities, chi=1 on [1,infinity), and integral_0^1 y^m(1−chi(y))dy>0 for the power m in the asymptotic below (more generally 1−chi positive on a set of positive measure). Define
f_e(u)=f(u) chi(u/e),
L_e=−integral_0^e f(u)[1−chi(u/e)]du>0,
P0(u)=sqrt(−2F(u)), A=integral_0^1 P0(u)du>0.
Here e denotes epsilon, not Euler's number.

For all sufficiently small e>0 there exists a unique speed c_e for a strictly decreasing front between 1 and0 for u_t=u_xx+f_e(u); c_e>0. For discontinuous cutoff the front is C¹, piecewise C² and satisfies the ordinary traveling ODE almost everywhere. For continuous cutoff it is C². Its phase slope P_e satisfies
c_e A_e=L_e,   A_e=integral_0^1 P_e(u)du -> A.
In particular c_e~L_e/A.

(A) If f'(0)=−lambda²<0, lambda>0, then the exact logarithmic correction is
c_e = L_e/A + [L_e²/(lambda A²)] log(1/e) + O(L_e²).
Here L_e~lambda² e² M_1, M_1=integral_0^1 y(1−chi(y))dy>0. This states the expansion in terms of the exact removed reaction integral, keeping any intervening analytic reaction coefficients rather than pretending the logarithm is the second term in raw epsilon.

(B) If f(u)~−b u^m with b>0, m>1, set r=(m+1)/2>1 and
D_chi=integral_0^infinity [sqrt(2b/(m+1)) y^r − sqrt(2b integral_0^y z^m chi(z)dz)]dy.
This constant is finite strictly positive. Then
A_e=A−D_chi e^(r+1)+o(e^(r+1)),
c_e=L_e/A + (L_e/A²) D_chi e^(r+1)+o(L_e e^(r+1)),
L_e~b e^(m+1) M_m.
Thus the first nonlinear denominator correction is a power rather than the logarithmic resonance at the nondegenerate endpoint.

No claim of uniformity in varying chi, no assumption or result about pulled fronts, nonstationary uncut speeds, or two-sided cutoffs.

## 3. Scalar phase shooting, also hard cutoff and linear cutoff

The phase variable P=−U'(z)>0 satisfies P P'=cP−f_e, P(0)=P(1)=0. Let Q=P²/2. Then Q'=c sqrt(2Q)−f_e. The stationary uncut solution is Q0=−F and P0 as above. Its spatial inverse diverges at endpoints: near0 |f(u)|<=C u so P0<=C'u, near1 P0~sqrt(−f'(1))(1−u). Thus it gives a decreasing stationary front on R.

Choose u0>0 fixed so f(u)<0 on (0,u0] and u0<1, and take e<u0. Define G_e(u)=−integral_0^u f_e(s)ds≥0 on [0,u0]. For c>0 the unique positive inner phase P_{e,c} starting from0 is obtained by solving
Q(u)=G_e(u)+c integral_0^u sqrt(2Q(s))ds.                       (1)
For completeness, monotone Picard iteration from max(G_e(u),c²u²/2) constructs it. This initial function is a subsolution: applying the right-hand operator gives at least G_e and at least c²u²/2 because sqrt(2Q(s))≥c s. Since |f_e(u)|<=C u on this interval, G_e(u)<=C u²/2. A supersolution K²u²/2 works whenever K²>=C+cK, uniformly for c in a fixed bounded set. Monotone iteration and dominated convergence yield an absolutely continuous Q with
c u <= P_{e,c}(u)<= K u,
positive for every u>0, and solving the ODE a.e. (continuous f_e gives differentiability away from0). This also works when f_e vanishes throughout an initial interval or on interior subintervals of [0,u0], including hard truncation; it does not rely on a nonzero initial force.

For uniqueness, any positive phase with P(0)=0 satisfies P'=c+g_e/P on (0,u0], g_e=−f_e>=0, hence P>=c u. Two such solutions have difference v obeying v'=−g_e v/(P_1 P_2) almost everywhere; solve from δ>0 and let δ↓0 since both P(δ)→0 and the contraction factor is <=1. Thus identical. For c2>c1>0 their difference satisfies v'=(c2−c1)−g_e v/(P_1 P_2), giving 0<v(u)<= (c2−c1)u for u>0 by the same integrating factor from δ↓0 (strict positivity follows integrating forcing over any fixed subinterval). This proves continuity and strict monotonicity of inner shooting in positive c. At c=0 define inner squared phase G_e (possibly zero initially), not necessarily a front. Continuity as c↓0 follows directly from (1) and bound P<=Ku: sup|Q−G_e|<=C c. Also Q>=G_e.

For the outer branch from 1, since e<u0 and f_e=f on [u0,1], use the positive branch P_c^out of uncut phase equation with asymptotic slope
P_c^out(u)~k(c)(1−u), k(c)=(-c+sqrt(c²−4f'(1)))/2>0.
The standard hyperbolic unstable-manifold theorem in traveling coordinate at (1,0) gives this branch and continuous dependence at small c. At c=0 it equals P0. Because P0>0 on [u0,1), the outer branch extends positively to u0 for c sufficiently small. It is strictly decreasing in c at fixed u0: near1 larger c makes smaller k, and the phase difference at equality has derivative c2−c1, so it cannot cross from negative near1 to positive when integrating backward. Same proof handles any other positive decreasing front.

At u0, the squared inner phase at c=0 is
G_e(u0)=−F(u0)−L_e,
whereas the squared outer phase is −F(u0). For small c>0 the exact differences satisfy
Q_inner(u0)=−F(u0)−L_e+c integral_0^u0 P_{e,c},
Q_outer(u0)=−F(u0)−c integral_u0^1 P_c^out.
Hence
Q_inner−Q_outer=−L_e+c [integral_0^u0 P_{e,c}+integral_u0^1 P_c^out].
The bracket is bounded below by a positive constant uniformly for sufficiently small c and e. For instance the outer integral on a fixed subinterval away from1 converges to that of P0 as c↓0, independently of e. Thus taking c=C L_e with C fixed sufficiently large gives positive difference, while at c=0 it is negative. By continuous strict monotonic shooting, it has one zero c_e in (0,C L_e). Gluing phase branches yields positive P_e on (0,1). Its spatial inverse z=−integral du/P_e diverges at zero by P_e<=K u and at1 by the outer linear slope. It generates the claimed decreasing front. The phase is continuous and locally absolutely continuous; with finitely many cutoff discontinuities travel profile has the stated almost-everywhere regularity. In all cases P_e goes to zero at both endpoints.

Integrating Q'=c_e P_e−f_e globally gives c_e A_e=integral f_e=L_e. This also proves any strictly decreasing front must have positive speed since A_e>0 and L_e>0. Every such front must use the unique positive inner branch and outer asymptotic, so monotonic branch comparison gives global uniqueness of speed. Translation is the only free normalization. This proof does not presume a differentiable inverse in the possibly discontinuous force at cutoff.

## 4. Exact energy estimate and leading limit

The outer branch monotonicity against c=0 implies P_e<=P0 for u>=u0. Moreover for any u>=e integrate the squared equation backward from1:
P_e(u)^2=P0(u)^2−2 c_e integral_u^1 P_e(s)ds.               (2)
Hence P_e<=P0 on [e,1], whether or not u<u0. On [0,u0], bound P_e<=K u from the shooting proof. Pointwise on each fixed u>0, (2) and c_e=O(L_e)->0 imply P_e(u)→P0(u) (outer integral bounded by A on [u,1] once u>=e). Dominated convergence gives A_e→A. The energy identity thus gives c_e~L_e/A.

For u>=e, rearrange (2) into
P0(u)−P_e(u)=2 c_e integral_u^1 P_e / (P0(u)+P_e(u)).        (3)
This finite exact identity is the tool for all next-order terms; it avoids nonuniform linearization at u=e. On any fixed [u0,1], since positive P0 vanishes linearly at1, integral_u^1 P0/P0(u) is bounded (and O(1−u) near1). Therefore integral_u0^1 (P0−P_e)=O(c_e).

## 5. Nondegenerate Maxwell equilibrium: rigorous logarithmic coefficient

If f'(0)=−lambda²<0, then P0(u)=lambda u+O(u²) and L_e~lambda² e² M1>0. Hence c:=c_e is comparable to e². By (3) and P_e<=P0 on [e,1], D(u):=P0−P_e<=C c/u on [e,u0]. Inner contribution on [0,e] satisfies integral |P0−P_e|=O(e²)=O(c) from uniform linear bounds. This and the outer estimate give
|A_e−A|=O(c log(1/e)).
Also uniformly for e<=u<=u0, integral_0^u P_e=O(u²), so
integral_u^1 P_e=A+O(c log(1/e)+u²).
Since P0+P_e=2P0−D>=P0, we have
|2/(P0+P_e)−1/P0|=D/[P0(P0+P_e)]<=C c/u³.
Substitute in (3) to obtain for e<=u<=u0
D(u)=c A/P0(u) + O(c[c log(1/e)+u²]/u + c²/u³).
No expansion assuming D/P0 small at u=e was made; the exact denominator lower bound suffice.

Integrating the error gives
O(c² log²(1/e)+c+c²/e²)=O(c)
since c is comparable to e². Also integral_e^u0 du/P0(u)=(1/lambda)log(1/e)+O(1). Adding the inner and far-outer contributions yields the sharp resonant denominator:
A_e=A−(c A/lambda) log(1/e)+O(c).
Finally c A_e=L_e. Write x=L_e/A; c=x+c² log(1/e)/lambda+O(c²), hence c−x=O(x² log(1/e)) and c²−x²=O(x³ log(1/e)). The latter times log is o(x²). Therefore
c=L_e/A+[L_e²/(lambda A²)] log(1/e)+O(L_e²),
as asserted. This coefficient is positive and independent of the cutoff except via L_e. The unresolved switchback in the source's geometric form is thus obtained directly without normal form coefficient computation.

## 6. Degenerate negative reaction: exact power coefficient

If f(u)~−b u^m (m>1), r=(m+1)/2>1, then P0(u)~C_r u^r with C_r=sqrt(2b/(m+1)), L_e~b M_m e^{2r}, c_e~L_e/A. On [0,u0], (1) and monotonic increase of inner Q, since g_e>=0 and c>0, imply
P_e(u)^2<=2G_e(u)+2 c u P_e(u),
hence P_e(u)<=2 c u+sqrt(2G_e(u))<=2 c u+C u^r.
For every fixed y>0 the exact formula (1) after scaling u=e y gives
P_e(e y)/e^r -> sqrt(2b integral_0^y z^m chi(z)dz).
Indeed G_e(e y)/e^{2r} converges to b integral z^m chi(z) by the assumed reaction asymptotic; c integral_0^{e y}P_e/e^{2r} is bounded by O(c² e²/e^{2r}+c e^{r+1}/e^{2r})=o(1). The uncut scaled slope tends to C_r y^r.

For y<=1 the scaled difference is bounded uniformly by a constant via this same pointwise bound. For 1<=y<=u0/e, exact (3) and P0(e y)>=c1(e y)^r show
0<= [P0(e y)−P_e(e y)]/e^r <= C (c/e^{2r}) y^{-r}<=C' y^{-r}.
This is integrable on [1,infinity) as r>1. On [u0,1], the integrated difference is O(c)=O(e^{2r})=o(e^{r+1}). Therefore dominated convergence on the rescaled variable proves
(A−A_e)/e^{r+1}-> integral_0^infinity [C_r y^r−sqrt(2b integral_0^y z^m chi(z)dz)]=D_chi.
The integrand positive on a set of positive measure and nonnegative everywhere since 0<=chi<=1 and genuine cutoff mass. Its tail O(y^{-r}) can also be seen by rationalizing the difference with missing integral M_m. Hence D finite positive. Divide c_e=L_e/A_e by the expanded denominator, giving the stated next correction. No smoothness power series beyond f~−b u^m is needed; retaining exact L_e absorbs other reaction asymptotics.

## 7. Nagumo explicit hard and linear expansions, source comparison

For f(u)=u(1−u)(u−1/2)=−u/2+3u²/2−u³, stationary P0=u(1−u)/sqrt2, A=1/(6sqrt2), lambda=1/sqrt2. Set M_j=integral_0^1 y^j(1−chi(y))dy. Then exactly
L_e=(1/2)M1 e²−(3/2)M2 e³+M3 e⁴,
and the general logarithmic theorem yields
c_e=3sqrt2 M1 e²−9sqrt2 M2 e³+18sqrt2 M1² e⁴ log(1/e)+O(e⁴).
Here the O(e⁴) includes the known analytic e⁴ term from L_e and an additional denominator constant not evaluated.

For chi(y)=min(y,1), M1=1/6, M2=1/12:
c_e=e²/sqrt2−(3sqrt2/4)e³+(1/sqrt2)e⁴ log(1/e)+O(e⁴).
The first coefficient exactly Popović Proposition 1 prior; second and logarithmic coefficients derived here.

For hard chi=0 on y<1, 1 on y>=1, M1=1/2, M2=1/3:
c_e=(3/sqrt2)e²−3sqrt2 e³+(9sqrt2/2)e⁴ log(1/e)+O(e⁴).
The first coefficient is the source's formal prediction (not attributed here as newly guessed), with rigorous exact proof from §§3–5. Cutoff dependence follows immediately from M1 and is quantified even at the first resonance.

## 8. Prior boundaries

Source direct author PDF §5 physical p.10 explicitly confirms prior generalization to some gradual shapes, hard gap, cutoff-dependence conjecture and switchback heuristic, as documented above. The energy balance c integral P=integral f is classical and must be credited, as are standard hyperbolic shooting and prior hard positive-speed results. DPK2010 exact theorem for bistable Nagumo assumes gamma strictly between 0 and1/2, Popović prior Maxwell linear coefficient 1/sqrt2, Benguria et al 2007 close-Maxwell formal behavior; no overwrite of those. Targeted latest conventional searches Popović Maxwell Heaviside proof/log coefficient returned the original 2012 paper, DPK2010, earlier variational work and different pulled/front cases, no exact later matching proof or explicit log coefficient identified. Repo exact source/author queries clear for related positive-speed parent; repeat specific Maxwell code and specialist checks before release. No claim of absolute priority, no theorem for negative or pulled speed regimes. Scope arbitrary fixed piecewise continuous shape with positive suppressed mass, and completely arbitrary stationary reaction satisfying stated negativity and endpoint conditions.
