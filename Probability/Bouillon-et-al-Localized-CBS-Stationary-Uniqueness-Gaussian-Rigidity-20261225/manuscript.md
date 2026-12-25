# Localized consensus-based sampling: a sharp stationary uniqueness transition and exact-target rigidity

**Independently mathematically reviewed, December 25, 2026.** The exact strengthened v2 was passed by two independent internal mathematical reviewers (director and Taranenko3); Geometry2 supplied the harmonic-score strengthening during the original review and is credited as a contributor, not a fresh reviewer of that new proof. The previous versions remain immutable. No claim of external acceptance, first priority, or resolution of the general variable-preconditioner well-posedness/convergence problem.

## 1. Source and precise scope

A. Bouillon, A. Bodard, P. Patrinos, D. Nuyens, G. Samaey, *A localized consensus-based sampling algorithm*, Inverse Problems 42 (2026), 045019, DOI 10.1088/1361-6420/ae609d, arXiv:2505.24861. Primary text https://arxiv.org/pdf/2505.24861 (Section 4.1, equation (30), Section 4.3, Corollary 5 and Remark 6 on PDF page 11). They introduce localized CBS, explicitly allowing a fixed positive definite preconditioner K in (30); their (31) permits state-dependent preconditioning. Remark 6 asks for non-Gaussian well-posedness and the relationship of stationary and target measures. Their Corollary 5 calibrates Gaussian exactness for several law-dependent covariance choices. The conclusions again identify missing non-Gaussian convergence/well-posedness.

Here we give a full *stationary* phase transition for the state- and law-independent choice (30), including smooth positive non-Gaussian targets. We do not assert well-posedness of the time-dependent nonlinear evolution or convergence to equilibrium. The exact-target obstruction additionally applies to any preconditioner depending on the law alone, as at stationarity that matrix is frozen. No assertion is made for a preconditioner depending on spatial position.

The measure of interest has density pi(x)>0 on R^d, satisfying a Gaussian upper envelope

    pi(x) <= C exp(-c |x|^2),  c,C>0.                 (1)

The density is assumed measurable, pointwise positive, and bounded by (1). Continuity, log-concavity and differentiability of the target are not required for either theorem; exact invariance itself supplies a smooth positive density version. Throughout beta,kappa,gamma>0, and K is symmetric positive definite. Write

    s = kappa/beta,  r = gamma/beta,  p = 1+1/r,  p' = p/(p-1)=1+r.

Let G be the centered Gaussian density with covariance sK. Define, for any probability law nu,

    H_nu(x) = integral G(x-y) pi(y)^beta nu(dy).

The normalization of pi and G is immaterial to the drift. The localized weighted mean in the source is

    mu_nu(x) = [integral y G(x-y) pi(y)^beta nu(dy)] / H_nu(x).

The frozen drift equals

    -(gamma/kappa)(x-mu_nu(x)) = r K grad log H_nu(x).

Consequently the fixed-K nonlinear diffusion reads

    dX_t = r K grad log H_{Law(X_t)}(X_t) dt + sqrt(2K) dB_t.       (2)

A stationary law means a probability nu realized by a stationary solution of (2). Equivalently, freeze nu in the coefficients, and require nu invariant for that ordinary diffusion. This does not assume any global solution theorem for a nonstationary initial law.

## 2. Main results

**Theorem 1 (all stationary laws; sharp universal uniqueness threshold).** Under (1), every stationary law has a smooth positive density rho, with a Gaussian upper envelope. Such laws are exactly the solutions of

    rho(x) = H_rho(x)^r / integral H_rho(z)^r dz,                 (3)

where H_rho=G*(pi^beta rho). In every dimension and at all positive parameters:

(i) At least one stationary law exists.

(ii) If gamma<=beta, the solution is unique. There is a compact symmetric positive integral operator T on the pair of spaces L^p and L^{p'} defined by

    w = pi^{beta/p'},   (Tg)(x)=w(x) integral G(x-y) w(y)g(y)dy. (4)

The unique nonnegative maximizer on the L^p unit sphere of

    A = sup_{||g||_p=1} integral g(x) Tg(x) dx                    (5)

recovers rho by normalizing g/pi^{beta/p}. If gamma=beta, this is the positive top eigenfunction of the compact self-adjoint weighted Gaussian operator on L^2. More generally, for gamma>beta every nonnegative maximizer gives a stationary law, though other stationary laws may exist.

(iii) The condition gamma<=beta for universal uniqueness is sharp. For every gamma>beta, every kappa>0 and every fixed positive definite K, there exists a smooth, strictly positive probability density pi satisfying (1) for which (2) has at least two different stationary laws. The construction can be made reflection-symmetric, with the two stationary densities interchanged by reflection.

**Theorem 2 (exact target rigidly Gaussian without convexity).** Under the same positive Gaussian upper-envelope hypothesis (1), pi itself is stationary for (2) if and only if it is Gaussian (as a probability law) with arbitrary mean and covariance sigma^2 K and the parameters obey

    sigma^2 = kappa / [gamma-beta/(beta+1)],
    gamma > beta/(beta+1).                                    (6)

In particular, no non-Gaussian target satisfying (1), regardless of convexity, modality or differentiability, can be made exactly stationary by any choice of a constant matrix K and positive finite beta,kappa,gamma. If K=P(pi) is the positive definite value, at pi, of a preconditioner depending only on the law, the same necessity applies. For P(pi)=Cov(pi), this recovers the Gaussian calibration gamma=kappa+beta/(beta+1) from source Corollary 5(i), and proves its failure to give exact stationary sampling for every non-Gaussian target satisfying (1).

No claim is made that the nonstationary evolution has multiple attractors in (iii), that every stationary law for gamma>beta is a global variational maximizer, or that the rigidity extends without the Gaussian upper envelope. The term "sharp" refers to the universal uniqueness threshold over all targets satisfying (1), not to every particular target. The Gaussian upper envelope (1) is an explicit hypothesis; we do not claim the existence/uniqueness conclusion for every integrable target without tail control.

## 3. Frozen dynamics and the fixed-point equation

For any nu, H_nu is strictly positive and smooth in x. Gaussian derivatives are bounded, and pi^beta is bounded, so differentiation under the integral on compact x-sets is justified by dominated convergence. A compact ball containing positive nu-mass has positive *pi^beta nu*-mass because pi is positive nu-almost everywhere (we take a pointwise positive version in (1)); hence some constants depending on nu give

    H_nu(x) >= c_nu exp[-C_nu(1+|x|^2)].

Conversely combining the Gaussian kernel upper bound and (1), for all x,y,

    G(x-y) pi(y)^beta <= C' exp[-c'|x|^2],

because |x|^2 <= 2(|x-y|^2+|y|^2). Integrating against nu yields the same upper bound independent of nu. Thus H_nu^r is integrable and Gaussian-confined.

The frozen drift is smooth and grows at most linearly. For a direct verification, its posterior mean is the average of y against a probability with weight G(x-y) pi(y)^beta nu(dy). On |y|<=L(1+|x|) its norm is at most L(1+|x|). On the complement, use the lower bound on H_nu and the bound pi(y)^beta <= C^beta exp(-beta c |y|^2), together with the uniform bound on G. Choose L sufficiently large that

    C_nu(1+|x|^2) <= (beta c/2)|y|^2

on the complement. The tail numerator divided by H_nu is bounded by a fixed constant times integral |y| exp(-beta c|y|^2/2) nu(dy), which is bounded uniformly in x. This gives |mu_nu(x)|<=C_nu'(1+|x|). Local smoothness and this growth bound give nonexplosive ordinary diffusion, by the standard stopped second-moment argument. It is uniformly elliptic with constant matrix K.

This frozen diffusion has probability density

    q_nu(x)= H_nu(x)^r / integral H_nu^r

as its reversible invariant density: grad q_nu = r q_nu grad log H_nu, so the stationary probability current is identically zero. For completeness, the standard reversible gradient diffusion theorem applies here: the smooth positive density defines a symmetric diffusion through generator q_nu^{-1} div(q_nu K grad f), and nonexplosion of the locally uniquely solvable SDE makes its semigroup conservative; integration against q_nu therefore preserves q_nu. One can equivalently apply uniqueness for the linear forward equation to the time-constant smooth density with zero current. Strictly positive transition densities (for the smooth uniformly elliptic nonexplosive diffusion) give strong Feller and irreducibility, hence at most one invariant probability. These are ordinary fixed-coefficient diffusion results, not a nonlinear convergence assertion. One precise direct reference is G. O. Roberts and R. L. Tweedie, *Exponential convergence of Langevin distributions and their discrete approximations*, Bernoulli 2 (1996), 341-363, Theorem 2.1, PDF p.7: https://www2.stat.duke.edu/~scs/Courses/Stat376/Papers/ConvergeRates/GeneralState/RobertsTweedie1996.pdf . Their unit diffusion coefficient is obtained by x=K^{1/2}z and time rescaling by 1/2, and their equation (14) holds by the linear bound on the log-gradient just proved. This theorem supplies both invariance and uniqueness for the frozen diffusion.

Thus any stationary nonlinear law equals q_nu. Conversely if nu=q_nu then the stationary frozen diffusion has that law at every time and solves (2). This establishes (3), all regularity and tail assertions, and applies without any moment assumption on an initially proposed stationary nu.

## 4. Compact weighted Gaussian variational problem

All integrals below are real. Under (1), w=pi^{beta/p'} belongs to L^{p'} and is bounded with a Gaussian upper envelope. The bilinear functional

    B(g,h)= integral integral g(x)w(x)G(x-y)w(y)h(y) dx dy

is bounded on L^p x L^p by ||G||_infty ||w||_{p'}^2 ||g||_p||h||_p and has symmetric kernel (G centered). It defines T:L^p->L^{p'}. It is compact: first truncate both weight factors to a compact box. The resulting operator differs in norm by at most a constant times ||w 1_{outside box}||_{p'}, using the same bilinear bound and adding/subtracting one factor at a time. On the compact box, approximate G(x-y) uniformly by its values on a finite product grid, using uniform continuity. This gives finite-rank operators (each factor is an indicator of a grid cell times w) and the norm error is bounded by uniform kernel error times ||w||_{p'}^2. Compactness follows.

For any real g, B(|g|,|g|)>=B(g,g), since w and G are nonnegative. A>0 by a compactly supported positive test. The unit ball of L^p is weakly sequentially compact for p>1. From any maximizing sequence of nonnegative unit vectors extract g_j weakly converging to g with norm<=1. Compactness gives Tg_j -> Tg in L^{p'}, and the bilinear pairing converges, because <g_j,Tg_j-Tg> ->0 and <g_j-g,Tg> ->0. The cone of nonnegative functions is weakly closed, so g>=0 and B(g,g)=A>0. If its norm were <1, rescaling strictly increases the energy, a contradiction. Thus the maximum in (5) is attained.

On the full real L^p unit sphere the norm power is differentiable for p>1, with nonzero derivative at g. Maximizer g satisfies the Euler equation

    Tg = A g^{p-1} a.e.                                      (7)

by Lagrange multiplier (test with g identifies it as A). Since g is nonnegative nonzero and w>0, G>0, Tg>0 almost everywhere, and hence g>0 almost everywhere.

Set H=G*(wg). It is positive. Hölder with p,p' gives

    H(x) <= ||g||_p [integral G(x-y)^{p'} w(y)^{p'}dy]^{1/p'}
         <= C exp(-c_1 |x|^2),

since w^{p'}=pi^beta and the product of the two Gaussian upper envelopes can be integrated explicitly by completing the square. From (7), w H=A g^{p-1}. Its pointwise positive version gives

    g/pi^{beta/p} = (H/A)^r,

because (p-1)^{-1}=r, and w^r=pi^{beta r/p'}=pi^{beta/p}. Therefore rho_0=g/pi^{beta/p} is integrable, positive and smooth, even if pi is merely measurable (the ratio has the smooth version (H/A)^r). Since wg=pi^beta rho_0,

    G*(pi^beta rho_0) = H = A rho_0^{p-1}.

Normalize rho_0 by its positive finite integral to get rho, which satisfies (3); the scaling of the right side cancels when normalized. In particular all parameters have a stationary law.

Conversely given (3), set g_0=pi^{beta/p}rho. By the Gaussian bound just proved for rho in Section 3 and boundedness of pi, this belongs to L^p. Equation (3) gives Tg_0 = lambda_0 g_0^{p-1}, lambda_0>0. Normalize to a unit L^p g to obtain a positive Euler solution Tg=lambda g^{p-1}. The stationary law and normalized g determine one another uniquely. This establishes the promised characterization of all stationary laws as positive nonlinear eigenfunctions, not necessarily maximizers.

## 5. Uniqueness when p>=2

Let g>0 be any positive unit L^p Euler solution Tg=lambda g^{p-1}. Fix any nonnegative unit L^p h and set a(x)=h(x)/g(x), finite almost everywhere. For every u,v>=0 and p>=2,

    uv <= (u^2+v^2)/2 <= (u^p+v^p+p-2)/p.                    (8)

First inequality is the square of u-v; second follows from concavity of t^{2/p} and its tangent at t=1, or Young's inequality. Integrate (8) against the positive symmetric measure

    g(x)w(x)G(x-y)w(y)g(y) dx dy.

Its total mass is lambda, and either marginal is lambda g(x)^p dx by the Euler equation. Consequently

    B(h,h) <= (lambda/p) [1+1+(p-2)]=lambda=B(g,g).

So every positive unit Euler solution is a global nonnegative maximizer. If equality holds, the first inequality in (8) must be equality almost everywhere for a strictly positive Lebesgue-density product kernel. Thus a(x)=a(y) almost everywhere, and a is a constant almost everywhere by Fubini. Both unit norms make it 1. In particular any two positive Euler solutions coincide. This includes p=2 (the second inequality is then equality identically). Existence and the bijection from Section 4 finish (ii). At p=2 the characterization is exactly the top eigenfunction variational principle for a compact self-adjoint operator; no special positivity theorem is needed.

## 6. Multiple stationary laws for every p in (1,2)

By a linear change of coordinates we may first assume K=I; (2)-(3) transform exactly under x=K^{1/2}z, with target density multiplied by the constant Jacobian. Fix a nonzero smooth nonnegative radially symmetric function v supported in the unit ball. For a>2 put v_+(x)=v(x-a e_1), v_-(x)=v(x+a e_1) and w_a=v_++v_-. Denote by B_a the energy for w_a and by A_0>0 the sup for a single weight v, as in (5). Translation invariance of G preserves A_0. This single-weight operator may vanish off its compact support, but compactness and maximizer arguments of Section 4 (up until strict positivity) apply, so a maximizing unit function can be chosen supported in that ball. In fact deleting its outside part leaves the energy unchanged and rescaling would improve it unless the outside part vanishes.

For any symmetric nonnegative h with h(x)=h(-x), ||h||_p=1, its L^p p-th mass in each of the disjoint translated balls is at most 1/2. Each diagonal well contributes at most A_0 (1/2)^{2/p}, by homogeneity and the definition of A_0. The cross contribution is bounded uniformly by

    2 ||v||_{p'}^2 sup_{|z|>=2a-2} G(z),

because the L^p norm of each restriction is at most 1, and the two supports have distance at least 2a-2. It tends to zero. Thus all symmetric unit functions have energy <=2^{1-2/p} A_0+o(1), strictly below A_0 for large a because p<2. A translated single-well maximizer has energy A_0 (its product with the other weight vanishes). This is a strict uniform energy gap.

Now fix such a large a and replace w_a by the strictly positive smooth symmetric weight

    w_epsilon(x)=w_a(x)+epsilon exp(-|x|^2).

For small epsilon>0, the operator norm change tends to zero by the bilinear bound in Section 4, since ||w_epsilon-w_a||_{p'}->0. The strict gap between all symmetric nonnegative unit functions and the displayed single-well competitor persists. Choose the target

    pi_epsilon(x) = C_epsilon [w_epsilon(x)]^{p'/beta},

where C_epsilon normalizes to probability. It is smooth and strictly positive because w_epsilon>0, and has a Gaussian upper envelope (outside the two compact supports it is a Gaussian power, and on the compact set enlarge the envelope constant). Its weight (4) is just a positive scalar times w_epsilon. That scalar squares all energies and preserves the gap. Every nonnegative variational maximizer now fails reflection symmetry. The reflected g(-x) is also a nonnegative maximizer, and it is different. Section 4 produces stationary densities from both. Dividing by the symmetric positive target power and normalizing cannot identify them: if they became equal, the original two unit L^p functions would be proportional, hence equal, a contradiction. The K change-of-coordinates preserves this result in all dimensions. This proves (iii) and sharpness of the universal uniqueness range.

## 7. Exact target rigidity: harmonic score identity (stronger v2)

This proof was independently found by Geometry2 in the cold audit of v1 (receipt contributor-review.md, 5865 bytes, SHA256 aafed0010df09a8051dec50b238dad672fec038d6de5ebe43faa6b36e03c91c3). It replaces the need for any Hessian sign or bound. The original curvature proof is retained separately in Section 8.

Use x=K^{1/2}z to take K=I. This change of variables preserves (1) with different constants, and multiplies density values by the constant Jacobian; normalization and all log derivatives are unaffected by constant factors. Let a=beta+1 and b=1/r=beta/gamma. If the target law itself is stationary, Section 3 shows that its density admits the smooth positive version

    pi(x)=C [G*(pi^(beta+1))(x)]^r.

Indeed the frozen initial law is pi(x)dx; replacing a measurable target by the equal-a.e. smooth version leaves the convolution unchanged, since the exact target law has that density. The smooth version retains the everywhere Gaussian upper envelope by continuity (a continuous function bounded almost everywhere by a continuous upper envelope is bounded everywhere). Set V=-log pi in this version. The identity is

    F(x) = -log integral G(x-y) exp(-aV(y))dy
         = b V(x) + constant.                               (9a)

The frozen posterior mean estimate in Section 3 also applies at nu(dx)=pi(x)dx, so grad F(x)=(x-mu_pi(x))/s has at most linear growth. By (9a), grad V has at most linear growth too. This is much weaker than a global Hessian bound and follows from the exact equation, not an additional target assumption.

Define a joint probability density of (X,Y) on R^d x R^d proportional to

    exp[-a V(x)-a V(y)] G(x-y).

Its normalizing constant is finite and strictly positive: both exp(-aV)=pi^a are bounded and integrable by (1), and G is positive bounded. It is symmetric and strictly positive everywhere. By (9a) its two equal marginals have density proportional to exp[-(a+b)V(x)]=pi(x)^{a+b}. This marginal is Gaussian-confined, so X and grad V(X) are square-integrable by the just-proved linear score growth. Denote by P the conditional expectation operator P f(x)=E[f(Y)|X=x]. It preserves the marginal probability and contracts its L² norm.

The posterior distribution of Y given X=x has density proportional to G(x-y) exp(-aV(y)). Differentiating the convolution gives

    b grad V(x)=grad F(x)=(x-E[Y|X=x])/s,
    P id(x)=x-sb grad V(x).                                 (9b)

A second expression for grad F follows by integration by parts in y:

    grad F(x)=a E[grad V(Y)|X=x],
    P grad V(x)=(b/a) grad V(x).                            (9c)

To justify moving the derivative, G derivatives are bounded and exp(-aV) has Gaussian upper envelope, so dominated convergence applies. Integration by parts uses grad_y exp(-aV(y))=-a grad V(y) exp(-aV(y)), integrable since the score grows at most linearly and the density decays Gaussian. Smooth cutoffs on expanding balls have vanishing boundary-error integrals by the same envelopes (or integrate on every coordinate and use the Gaussian bound at both ends). Signs in (9c) follow from grad_x G(x-y)=-grad_y G(x-y) and F=-log convolution.

Set

    c_*=(1-b/a)/(s b)=(a-b)/(s a b),
    h(x)=grad V(x)-c_* x.

This vector function belongs to L² of the common marginal even if c_* is negative or zero. Combining (9b,c),

    P h(x)=(b/a)grad V(x)-c_*[x-sb grad V(x)]
          =grad V(x)-c_*x=h(x).

Any L² vector function fixed by P is constant almost everywhere: by the equal marginals and conditional expectation,

    E|h(X)-h(Y)|²
      =2 E|h(X)|²-2 E[h(X)·P h(X)]=0.

Since the joint law has strictly positive density everywhere, h(x)=h(y) for Lebesgue-almost every pair. Fubini implies a single vector constant almost everywhere; continuity of grad V gives the equality everywhere. Hence

    grad V(x)=c_*x+d

for some vector d, and integration on lines yields V(x)=(c_*/2)|x|²+d·x+e. Integrability of exp(-V) forces c_*>0: a negative coefficient makes it grow in all large directions, and a zero coefficient gives an affine potential whose exponential is not integrable on the whole R^d, whether d=0 or not. Therefore a>b, and pi is an isotropic Gaussian in these coordinates, with variance

    1/c_* = s a b/(a-b)
          = kappa/[gamma-beta/(beta+1)].

The converse is a direct Gaussian convolution: exp(-aV), for Gaussian pi of variance sigma², has Gaussian shape of variance sigma²/a; convolution with variance s has variance sigma²/a+s and the same center, which equals sigma²/b exactly for the parameters in (6). Thus (9a), then (3), holds. Undoing the K metric makes the covariance sigma² K. For a law-dependent but spatially constant preconditioner, if pi is stationary the matrix is simply frozen at K=P(pi), so the argument applies as stated. No time-dependent assertion follows.

## 8. Alternative curvature proof under stronger assumptions

Let x=K^{1/2}z. Here alone assume the original stronger conditions pi=exp(-V)/Z with V C^2 and m_0 I<=K^{1/2} Hess V(x) K^{1/2}<=M_0 I for fixed positive finite m_0,M_0. The transformed potential V(K^{1/2}z) has Hessian satisfying m_0 I<=Hess<=M_0 I. We work in these coordinates, with K=I and the Gaussian covariance sI. The additive log-Jacobian constant is irrelevant. Put

    m = inf_{x,|u|=1} u^T Hess V(x) u >0,
    M = sup_{x,|u|=1} u^T Hess V(x) u <infinity,
    a = beta+1, b = 1/r = beta/gamma.

No extremum needs to be attained. If pi itself satisfies (3), then with

    F(x) = -log integral G(x-y) exp[-a V(y)]dy,

we have F=bV+constant. At each x let Y have posterior density proportional to exp[-a V(y)-|x-y|^2/(2s)]. Its potential W_x(y)=aV(y)+|x-y|^2/(2s) has global Hessian bounds

    (a m+1/s)I <= Hess W_x <= (a M+1/s)I.

Differentiation under the integral is justified by the quadratic lower growth of V and Gaussian factors, giving the standard log-convolution covariance identity

    Hess F(x) = I/s - Cov(Y)/s^2.                             (9)

The Brascamp-Lieb variance inequality applied to linear functions gives Cov(Y)<=(a m+1/s)^{-1}I. The opposite elementary bound Cov(Y)>=(a M+1/s)^{-1}I follows by integration by parts and Cauchy-Schwarz: for every unit u, E[u·grad W_x(Y)]=0, E[(u·(Y-EY))(u·grad W_x(Y))]=1, and E[(u·grad W_x(Y))^2]=E[u^T Hess W_x(Y)u]<=a M+1/s. Endpoint boundary terms vanish because of quadratic confinement and the linear gradient upper bound. Cauchy-Schwarz gives the stated lower bound on variance. Substituting in (9),

    [a m/(1+s a m)] I <= Hess F(x) <= [a M/(1+s a M)] I.

Because Hess F=b Hess V, infimum and supremum over x,u yield

    b m >= a m/(1+s a m),  b M <= a M/(1+s a M).

Divide by the strictly positive m,M and rearrange:

    m >= (a/b-1)/(s a),     M <= (a/b-1)/(s a).

Together with 0<m<=M, this forces m=M=(a/b-1)/(sa)>0 and a/b>1. Every Hess V(x)=mI, hence V is an isotropic quadratic plus an affine term. Conversely, if V(x)=|x-mu|^2/(2sigma^2)+constant, convolution of exp(-aV) with G of variance s has potential Hessian (sigma^2/a+s)^{-1}I, with the same center. The identity F=bV+constant holds precisely when

    sigma^2 = a b s/(a-b) = kappa/[gamma-beta/(beta+1)],

positive when gamma>beta/(beta+1). Returning through K^{1/2}, the covariance is sigma^2 K. This gives the original special case of Theorem 2 by a separate argument. For a law-dependent but spatially constant preconditioner, if pi is stationary it is frozen at K=P(pi); no argument about perturbations of the law is needed. For K=Cov(pi), a Gaussian's sigma^2 in this metric is 1, giving source calibration (39) exactly.

### Standard inequality/reference credits

The stationarity-to-convolution identity is a Gaussian posterior mean/Tweedie identity; the source itself discusses Tweedie's identity in Section 5.4 equations (61)-(63). The compact operator and maximization argument use standard weak compactness, variational calculus and compact-operator theory. The covariance upper bound is the Brascamp-Lieb variance inequality (H. J. Brascamp and E. H. Lieb, *On extensions of the Brunn-Minkowski and Prékopa-Leindler theorems, including inequalities for log concave functions*, J. Funct. Anal. 22 (1976), 366-389); the lower bound above is the ordinary score/information inequality. The exact stationary law original source already proves for Gaussian inputs and covariance preconditioning is expressly credited. The proposed distinct content is the constrained weighted Gaussian variational classification, sharp universal threshold and counterexample for smooth confining targets, and exact-target rigidity for all positive Gaussian-confined densities. None of these implies a time-dependent nonlinear well-posedness or convergence result.

### Prior gate, provisional

Direct internal repository code search for exact arXiv:2505.24861 found zero results. Independent direct WRS catalogue screen (12,447 works) for exact2505.24861, localized consensus based sampling stationary law, and consensus sampling Perron Gaussian convolution each found zero. Conventional indexed source/title/author and stationary/convolution/variational searches returned the source manuscript/journal (2026) and unrelated/general Langevin or integral equations, with no matching localized-CBS phase theorem. Conventional targeted domain searches for EulerSolve, Hexagon, EvidencePress and Zenodo with the source title found no results; these were indexed searches and are not a comprehensive direct screen of every catalogue. The source's 2026 journal metadata and primary arXiv PDF were checked directly; the source's Gaussian calibration is prior. General Hammerstein integral equations and their positivity theory, including variational approaches, are classical (e.g. the survey *How to solve Hammerstein equations*, J. Integral Equations Appl. 18 (2006), DOI10.1216/jiea/1181075392, and V. Moroz–P. Zabreiko classical variational research). This work makes no first abstract variational theorem claim. The exact source-specific stationary law classification, threshold and rigidity are proposed as distinct. V2 strengthens rigidity without differential or convexity hypotheses, using the explicitly attributed harmonic score proof from Geometry2; no change to Sections 3–6 (the existence/uniqueness/symmetry-breaking proof). Original v1 21727 UTF-8 bytes SHA256 9579cb6c977a950b7603834ef4571da30ecce6ec8c88ff29bb6686becf89e26c; original independent math reviews by Geometry2 and director. The strengthened version (27618 UTF-8 bytes, SHA256 7f51f2451737be138a71053c57379efb8e26caa886b9c078c28b90ae3efbfaa9) passed an independent director delta audit (2398 bytes) and a fresh independent Taranenko3 full audit (8479 bytes, SHA256 eb7cdbf748d53cc530c32a6395add4bb42ebcaf67a00b441fd5a6fcf38463de3); director original v1 audit 4045 bytes. Geometry2 original math PASS and harmonic-proof contribution already credited. This v3 changes status/metadata only, no theorem/proof. Search coverage is limited/dynamic, not a guarantee of priority. Not externally peer reviewed or Lean formalized.
