# Arbitrary nonnegative leaf laws in the d-ary min-plus tree: extended-limit universality

Private candidate, 25 December 2026. Independent mathematical audits and prior verification required. The binary subcritical essential-infimum phenomenon and binary critical *scaled* law are known prior results, not claimed new here.

## 1. Statement and source scope

Fix an integer d>=2. In an infinite full rooted d-ary tree choose independently at each vertex the sum operator with probability p in [0,1], otherwise minimum. At every depth N, assign iid leaves with common law L on the extended nonnegative line [0,infinity], independent of all operators. We permit any coupling of leaf labels at different depths, provided at each depth the labels are iid and independent of the entire operator environment. Let Y_N be the root evaluation at depth N with these leaves, and X_N the unit-leaf evaluation with the identical operators. Let X_infty=sup_N X_N, where the unit evaluations increase and can have infinite limit. Use the usual compact topology on [0,infinity], metrized for example by x/(1+x) with endpoint infinity mapped to 1.

**Theorem (arbitrary leaf extended-limit laws).** Exclude only the trivial laws L=0 or L=infinity almost surely, in which cases all Y_N are constant. Put a=ess inf L in [0,infinity), z=P(L=0). For d>=3 define
\[
q_{d,p}=
\begin{cases}
1,&0\le p\le1/d,\\
\text{the unique interior fixed point of } f_p,&1/d<p<1-1/d,\\
0,&1-1/d\le p\le1,
\end{cases}
\]
where f_p(t)=p t^d+(1-p)[1-(1-t)^d]. For d=2 put q_{2,p}=1 if p<1/2 and 0 otherwise.

(i) If a>0, then Y_N converges in probability, in the compact topology and under the given operator coupling, to a X_infty (interpreting a times infinity as infinity). In particular the finite-limit probability mass is q_{d,p}, the law on finite values depends on L only through a, and the finite conditional distribution is a times the unit-leaf conditional finite law.

(ii) If a=0 and (d,p) is not (2,1/2), the same coupling yields convergence in probability to the random variable equal to 0 on {X_infty<infinity} and infinity otherwise. Thus the extended law is
\[
q_{d,p}\delta_0+(1-q_{d,p})\delta_\infty.
\]
This is not a multiplication by zero of an infinite unit mass.

(iii) If a=0, d=2 and p=1/2, the marginal law converges weakly to z delta_0+(1-z) delta_infty, independently of the leaf law on positive values. In particular, with no atom at zero it diverges in probability. No convergence in probability to a common random indicator is asserted when 0<z<1.

The theorem is a statement about extended, unrescaled limiting laws; it does not characterize the rate of divergence. In particular the existing stronger binary critical scaling theorem of Morfe is not replaced by this weaker marginal conclusion. Its new scope relative to the credited binary literature is the full higher-arity phase diagram, including the coexistence interval in which a positive finite component and infinite component persist, for arbitrary leaf laws.

Auffinger and Cable, *Pemantle's min-plus binary tree*, arXiv:1709.07849, §5(d) (PDF p.33), ask how iid leaf masses change the root and suggest the bottom of support is important, while §5(c) asks the higher-arity problem. Hambly–Jordan (2004) has already answered binary subcritical arbitrary-leaf limiting laws using the same basic surviving-path idea. Consequently this candidate is a higher-arity generalization of that prior theorem combined with the higher-arity phase diagram, not a claim to first answer the original binary §5(d).

## 2. Unit-leaf phase and finite certificates

For completeness reconstruct precisely the needed parts of the companion theorem. Every X_N is positive integer and nondecreasing on the common operator tree, since at a leaf replacing 1 by a sum or min of d ones cannot decrease it. The limit satisfies the same extended sum-min recurrence. Let r=P(X_infty=1). Output one occurs iff there is an infinite min-only descent: finite depth one is equivalent to a min-only descent to that depth, and finite branching gives an infinite path when all depths have one. Thus r is the survival probability of a Galton–Watson population of offspring d with probability 1-p and zero with probability p. It is positive iff d(1-p)>1, and is the positive root of r=(1-p)[1-(1-r)^d] in that case.

If r=0, no positive finite mass of X_infty is possible. Otherwise its smallest finite value m with positive atom s would have the property that sum cannot equal m (all finite children at least m), and min equals m exactly when it has any child equal to m. Hence s solves the same survival equation, contradiction.

For r>0 let F_0={X_infty=1}, and obtain F_{j+1} from independent same events on children by retaining sum nodes if all d children lie in F_j and min nodes if some child lies in F_j. These events increase and imply finite output. Conversely if a subtree has finite output m>1, at a min node follow a child with the same value m. Such a chain cannot continue forever, since an infinite min-only descent would imply value1. Eventually a sum node is reached, all of whose children have smaller finite positive outputs. Strong induction on m gives finite F_j certificates for those children, hence for the sum, and propagation along the finite min chain supplies a finite certificate for the original root. In particular the union of F_j is precisely finiteness. This identifies q=P(X_infty<infinity) as the least fixed point of f_p not below r.

For 0<t<1, f_p(t)-t has the sign of
\[
(1-p)\frac{\sum_{i=0}^{d-2}(1-t)^i}{\sum_{i=0}^{d-2} t^i}-p.
\]
For d>=3 the ratio strictly decreases from d-1 to 1/(d-1). For d=2 it is identically1. This follows by factoring numerator 1-(1-t)^d-t and denominator t-t^d, cancelling t(1-t). Since f_p(r)>r when 0<p and r>0, iteration from r gives the claimed stable interior fixed point if it exists, and otherwise 1 in the lower phase. When p>=1-1/d, r=0, hence q=0. At p=0 all unit values are1. These arguments give the stated q_{d,p}. They also give:
* For any initial t in (0,1), f_p iterates converge to q_{d,p} except in the binary critical case where f_p(t)=t.
* At the limiting fixed point t_*=q_{d,p} (or arbitrary t_*=t in binary critical), f'_p(t_*)<=1. At interior root d>=3 the factorization gives strict derivative<1, at the stable endpoints it is immediate from f'_p(0)=d(1-p) and f'_p(1)=dp (including equality at the corresponding threshold).

We need a stronger pointwise finite certificate. On {X_infty=m<infinity} construct a finite rooted proof tree of unit output exactly m: at a min node retain a child of equal value until a sum; at a sum keep all d children and recurse on strictly smaller finite values; stop at every subtree with unit limit1. This terminates by the chain argument and induction, and has exactly m terminal subtrees because sum adds their counts and min retains one. Each terminal subtree admits a surviving min-only descent. All these subtrees are disjoint. This construction can be selected measurably using the first eligible child in the fixed vertex order. It depends exclusively on operators, including their infinite descendants.

## 3. Finite certificates realize the essential infimum

Conditional on the full operator environment, each of the finitely many terminal subtrees just constructed has a supercritical surviving min-only population of possible boundary vertices, at relative depth tending to infinity as N increases beyond the depth of the certificate. Its population tends to infinity almost surely on survival. This is the standard bounded-offspring Galton–Watson assertion (and for p=0 population is deterministically d^n); alternatively if 0<p<1 and the positive population returned to a finite bound K infinitely often, every such return would give conditional probability at least p^K of immediate extinction, contradiction on survival. Countability allows this assertion simultaneously at every vertex of the infinite tree.

At a terminal subtree, Y_N is bounded above by the minimum leaf mass among all min-only reachable boundary vertices, since each retained path follows only minimum operators until a leaf. Conditional on the environment these labels remain iid with law L, by the stipulated independence of the entire environment. For any eta>0, the number of such labels tends to infinity and P(L<a+eta)>0 by definition of essential infimum. Thus the conditional probability that this minimum exceeds a+eta tends to zero, whether or not L has an atom at a or infinity. The same holds simultaneously at the finite number m of terminal subtrees by a union bound. Summing upwards through the certificate, which retains one child at min and all at sum, gives conditional limsup in probability Y_N<=m a. More explicitly, for each environment with X_infty=m and eta>0, P(Y_N>m(a+eta) | environment) tends to zero. Since m is finite, choose eta=delta/m to get arbitrary excess delta>0 and use dominated convergence over environments. This proves convergence to a X_infty on the finite event, including a=0, by the pointwise lower bound Y_N>=a X_N if a>0, and Y_N>=0 otherwise. No moments, tail regularity, or independence across depths are used.

If a>0, on X_infty=infinity the same deterministic lower bound tends to infinity. This proves (i) including the compact probability convergence, and all positive a cases, regardless of q.

## 4. Bernoulli-leaf purge theorem

A separate elementary lemma determines all finite positive threshold probabilities for Bernoulli leaves. Suppose B is supported on {0,1} with initial zero probability b in (0,1), and W_N its root value on the same d-ary recursion. Write b_N=P(W_N=0)=f_p^N(b) (this exact zero recursion follows immediately: all zeros required for sum, some for min). Then
\[
\lim_{N\to\infty}P(W_N\le k)=b_*:=\lim_N b_N
\qquad\text{for each fixed integer }k\ge0.
\tag{1}
\]
The scalar limit b_* exists by the fixed-point analysis above; b_*=q_{d,p} outside the binary critical case and b_*=b at that case. If b_*=1, (1) follows without more argument. For b_*<1 proceed by induction on k, initialization k=0 being exact. Put t_N=P(W_N<=k) and s_N=t_N-b_N in [0,1]. At a sum, qualifying positive output <=k has either exactly one positive child (exact probability d b_N^{d-1}s_N), or at least two positive children, all of which are <=k-1 by positivity and integrality. The latter event has probability at most binom(d,2)[P(W_N<=k-1)-b_N]^2, tending to zero by induction. The min branch contributes exactly 1-(1-t_N)^d. Subtracting the zero recursion,
\[
s_{N+1}
=p d b_N^{d-1}s_N
 +(1-p)[(1-b_N)^d-(1-b_N-s_N)^d]+o(1).
\tag{2}
\]
Let S=limsup s_N. The right-hand main expression is increasing in s_N over [0,1-b_N] and continuous, so limsup in (2) gives S<=G(S), where
\[
G(w)=p d b_*^{d-1}w
 +(1-p)[(1-b_*)^d-(1-b_*-w)^d],
 \quad 0\le w\le1-b_* .
\]
For 0<=p<1, G is strictly concave on this interval of positive length (d>=2), G(0)=0, G'(0)=f'_p(b_*)<=1, hence G(w)<w for every w>0. Therefore S=0. For p=1, b_*=0, G is identically0 because d>=2. This completes induction for all parameters. In binary critical case the limiting fixed point has derivative exactly1; strict concavity still supplies the required inequality, not a false strict linear contraction assumption. The lemma says no positive bounded portion of the Bernoulli root distribution survives. It is an unscaled distribution statement; precise critical scaling and small initial probabilities have already been studied in the cited literature.

## 5. Zero bottom

Suppose a=0 and L is not identically zero. For sufficiently small eps>0 we have 0<P(L<eps)<1, by essential infimum zero and positive mass of positive values. The pointwise monotone operator comparison with the iid Bernoulli labels B=1_{L>=eps} gives Y_N>=eps W_N. Thus for every fixed M>0,
\[
\limsup_N P(Y_N\le M)
\le \lim_N P(W_N\le\lfloor M/eps\rfloor)=b_*,
\qquad b=P(L<eps).
\tag{3}
\]
When not binary critical this upper bound is q=q_{d,p}, independently of eps. On the finite-X_infty event, Section 3 gives Y_N→0 in probability and therefore liminf P(Y_N<=M)>=q. Consequently every positive finite threshold has limit q. Moreover
P(Y_N<=M,X_infty=infinity) = P(Y_N<=M)-P(Y_N<=M,X_infty<infinity)→0.
Together with convergence to zero on the finite event, this is the exact compact-topology convergence in probability asserted in (ii).

In binary critical case b_*=P(L<eps), and as eps decreases to zero these upper bounds tend z=P(L=0). The exact zero recursion works also for any extended nonnegative leaf law: P(Y_N=0)=f_p^N(z)=z here. Thus every positive finite threshold has limit z, giving the weak extended law in (iii). If z=0, convergence to infinity in probability follows. If z=1 all labels are zero and the theorem's trivial case applies. If L is identically infinity the root remains infinity; otherwise a<infinity and preceding arguments remain valid even when L has some mass at infinity. This handles all degenerate endpoints and leaf laws.

## 6. Prior credit and bounds on claims

* Auffinger–Cable: https://arxiv.org/pdf/1709.07849, §5(c),(d), source questions.
* Ben Hambly and Jonathan Jordan, *A random hierarchical lattice: the series-parallel graph and its properties*, Adv. Appl. Prob. 36 (2004), 824–838, DOI 10.1239/aap/1093962236. Direct primary https://people.maths.ox.ac.uk/hambly/PDF/Papers/spap.pdf, Theorem 3.1 p.14, proves binary p<1/2 convergence to lambda K for lambda the essential infimum, using the same preserved short path and supercritical branching of its edges; also notes divergence whenever lambda>0 and p>=1/2. That theorem is prior both for the binary essential-infimum statement and the key min-only certificate idea. No claim of originality for those.
* Peter S. Morfe, *Analysis of a class of recursive distributional equations including the resistance of the series-parallel graph*, arXiv:2511.11036, §4.2 Corollary 3, directly https://arxiv.org/pdf/2511.11036, PDF pp.18–19. Gives a strictly stronger binary critical result: arbitrary extended nonnegative initial law including atoms at zero or infinity, preservation of finite-positive probability, and conditional log-distance square-root-time Beta law with rescaled support depending on that probability. This subsumes our binary critical unscaled limit. Credit explicitly, no claim to answer the already resolved critical universality question. 
* J. R. G. Mendonça, arXiv:2608.12295v1 §4, directly https://arxiv.org/pdf/2608.12295, exact binary critical Bernoulli zero-mass identity and extension to all nonnegative integer leaf laws; credited. Zixuan He WRS-P003880-v1 (Dec 5 2026) DOI and exact full scope to be independently checked, titled *Critical windows for min-plus trees with biased vertices or sparse leaves*, https://worldresearchstate.com/research/papers/WRS-P003880/v/1/ . This adjacent prior addresses binary bias and sparse Bernoulli leaves; no first assertion for these windows is made. 
* Chen–Derrida–Duquesne–Shi 2026, *The distance on the slightly supercritical random series–parallel graph*, studies the binary growth exponent (not our subject); also acknowledges Hambly–Jordan's general initial law work.

Primary and indexed searches on arbitrary initial distributions and min-plus essential infimum identified the binary prior above. Direct all-arity WRS and Left To Solve checks are required as a separate publication gate. Priority for higher-arity theorem provisional. The distinctive scope is d>=3 arbitrary leaf distributions, including the coexistence phase and sharp statement that the two-component limit for zero bottom selects the same operator-conditioned event as the unit-leaf model. No arbitrary leaf distribution binary critical scaling, no growth rates and no formal proof label are claimed.
