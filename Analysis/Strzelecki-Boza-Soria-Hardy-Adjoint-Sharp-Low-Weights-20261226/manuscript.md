# Exact low-weight constants for the Hardy-to-adjoint comparison on decreasing functions

**Research manuscript — December 2026**

## Abstract

For the Hardy averaging operator $H$ and its adjoint $H^*$ on the positive half-line, we determine the optimal ratio of their power-weighted $L^p$ norms restricted to nonnegative decreasing inputs in two regions of the parameter plane. If $p\ge 2$ and $-1<a\le 0$, or $1<p\le 2$ and $-1<a\le p-2$, the best constant in $\|Hf\|_{L^p(t^a dt)}\le D_{p,a}\|H^*f\|_{L^p(t^a dt)}$ has $p$-th power $(a+1)^p/[(p-a-1)\Gamma(p)]$. Step functions attain this value. The proof uses a cumulative-mass change of variables and a one-dimensional auxiliary differential inequality. These regions give a partial answer to the weighted optimal-constant question in Strzelecki (2020), equation (2.6). The unweighted case is known from Kolyada (2020), and other weighted branches follow from Strzelecki's earlier estimates. We make no claim concerning the remaining intermediate weights.

## 1. Introduction and related work

For $p>1$ and $-1<a<p-1$, Strzelecki [1, Eq. (2.6)] considers the optimal constant $D_{p,a}$ in the comparison

  ∫_0^∞ (Hf(t))^p t^a dt ≤ D_{p,a}^p ∫_0^∞ (H*f(t))^p t^a dt,

where Hf(t)=t^{-1}∫_0^t f(v)dv and H*f(t)=∫_t^∞ f(v)dv/v, restricted to nonnegative decreasing functions. This extends the unweighted investigation of Boza and Soria [2]. Kolyada [3] subsequently determined the sharp unweighted constants, including the noninteger p≥2 cases. Theorem 2.2 and Corollary 2.4 of [1] also yield exact values in certain higher-weight regions, discussed in Section 4. We establish exact low-weight values by a different argument adapted to decreasing inputs. The prior unweighted results are credited and are not presented as new.

## 2. Main theorem

Write q=a+1∈(0,p), r=p−1 and s=p−q. If s≥max{1,r}, then the sharp constant is

  D_{p,a}^p = q^p / (s Γ(p)) = p q^p / ((p−q) Γ(p+1)).

Equivalently, the proved parameter ranges are 0<q≤1 when p≥2, or 0<q≤p−1 when 1<p≤2. For each such pair a step function f(t)=C 1_{(0,T)}(t), C,T>0, attains the sharp bound.

The theorem does not determine all weighted D_{p,a}, and no full conjecture resolution is claimed.

## 3. Proof

### 1. Reduction and mass-coordinate transform

First let f be bounded, nonnegative, nonincreasing, nonzero and compactly supported, with essential support endpoint T>0. Take a monotone representative; values at isolated endpoints do not affect integrals. Let F(t)=∫_0^t f(v)dv and M=F(T)>0. F is strictly increasing on (0,T), since on every compact interval interior to (0,T) the monotone nonzero f is bounded below by some positive number. Hence F has inverse t=t(y), 0<y<M; the inverse is locally Lipschitz on (0,M), by that same positivity on corresponding interior intervals. Put

  h(y)=y/t(y)=Hf(t(y)).

This is locally absolutely continuous and nonincreasing in y, because Hf is nonincreasing. The latter also follows directly from its derivative (f−Hf)/t≤0 a.e. Now change variables x=−log y, x0=−log M, and write h(x) for h(e^{-x}). Then h is nondecreasing, locally AC, and bounded above and below away from zero: M/T≤h≤||f||∞. At the finite endpoint x0 its right limit exists and equals M/T. Set

  J(x)=∫_{x0}^x h(v)dv,
  X=J/h,
  W=e^{-qx}h^s,
  u=h'/h≥0 a.e.

The dual operator becomes exactly H*f(t(y))=∫_y^M dz/t(z). Indeed dy=f(t)dt, valid by monotone AC substitution. In x coordinates this is J(x). Therefore X=H*f/Hf on the mass coordinates. In particular X(x0+)=0. Locally AC and a.e.,

  X'=1−uX,             W'=(−q+s u)W.

Since h is nondecreasing, 0≤X≤x−x0; bounded positive h also suffices for an O(x−x0) bound.

### 2. Norm identity

Write A=Hf, B=H*f, I=∫ A^p t^{q−1}dt, L=∫ B^p t^{q−1}dt (all ranges (0,∞)). The derivatives A'=(f−A)/t, B'=−f/t give by integration by parts,

  I = p/s ∫ f A^{p−1} t^{q−1}dt,
  L = p/q ∫ f B^{p−1} t^{q−1}dt.

To justify the endpoints, A≤||f||∞ near zero and A=M/t beyond T; B≤||f||∞ log(T/t) on (0,T), and B=0 beyond T. Thus t^q A^p and t^q B^p vanish at both endpoints as q>0 and q<p, and the relevant integrals converge. One may first integrate on compact intervals and pass to the endpoints.

With y=F(t), dy=f dt, and t=y/h, the first integral is ∫_0^M y^{q−1}h^{p−q}dy, and the second equals that same expression with the multiplicative factor (B/A)^{p−1}. Changing to x gives the exact quotient

  I/L = (q/s) [∫_{x0}^∞ W dx] / [∫_{x0}^∞ W X^r dx].

Both integrals have finite values by the preceding bounds or directly by the exponential factor in W and the linear upper bound on X.

### 3. A Bellman inequality

For z≥0 define

  V(z)=∫_0^∞ e^{-q v}[(z+v)^r−v^r]dv,
  K=Γ(r+1)/q^r.

Then V≥0, V(0)=0, and V(z) is continuously differentiable with the one-sided derivative at zero. For r≥1 this follows by differentiating under the integral with polynomial domination on compact z intervals; for 0<r<1 the positive derivative r(z+v)^{r−1} is bounded by r v^{r−1}, integrable with the exponential. Integration by parts in v yields

  V'(z)−qV(z)=K−z^r.

For r≥1, z(z+v)^{r−1}≤(z+v)^r−v^r pointwise (expand the first term as z(z+v)^{r−1}+v(z+v)^{r−1} and use v(z+v)^{r−1}≥v^r). Multiplying by r, integrating, gives zV'(z)≤rV(z). For 0<r≤1, the function V is concave in z, so its tangent at z≥0 bounds V(0) above, yielding zV'(z)≤V(z). Hence in either case

  zV'(z)≤max{1,r} V(z)≤sV(z).

Along the mass-coordinate path, differentiate to obtain

  (−WV(X))' = W[qV(X)−V'(X)+u(XV'(X)−sV(X))]
              ≤ W[X^r−K].

Boundary terms vanish: at x0, W remains bounded and V(X) tends to zero; at infinity, h is bounded, W decays exponentially, X≤x−x0, and V(X) grows at most polynomially, using (z+v)^r≤max(1,2^{r−1})(z^r+v^r). Integrate over compact subintervals and pass to the endpoints to get

  ∫ W X^r dx ≥ K∫ W dx.

Substitution into the exact quotient proves I/L ≤ q/(sK)=q^p/[sΓ(p)] for the bounded compactly supported case.

### 4. General inputs and extremizers

For arbitrary nonnegative nonincreasing measurable f, set f_m(t)=min(f(t),m)1_{(0,m)}(t). These are bounded, nonnegative, nonincreasing, compactly supported and pointwise increase to f for a.e. t. Both operators are positive, so monotone convergence first in their defining integrals and then in their norms proves the inequality in the extended nonnegative integrals. In particular whenever the right side is finite the left side is finite and bounded. The zero function is immediate.

For f=1_{(0,1)}, A=1 on (0,1) and 1/t above 1, while B=log(1/t) below 1 and zero above. Hence

  I=1/q+1/s=p/(qs),
  L=Γ(p+1)/q^{p+1}.

The quotient is p q^p/(s Γ(p+1)); homogeneity and dilation give all indicated step extremizers. If a strictly positive strictly decreasing class is imposed, the same sharp lower value follows from f_epsilon=1_{(0,1)}+epsilon exp(−t), with epsilon decreasing to zero. For epsilon≤1, domination by 1_{(0,1)}+exp(−t) suffices: both operator norms of this latter function are finite (at zero the dual grows at most logarithmically; at infinity Hf=O(1/t) and H*f decays exponentially). This also handles the interpretation of sharpness in that class.

## 4. Boundary with prior exact high-weight regions

For reference the power lower bound D≥q/s holds over the entire admissible parameter plane. Here is an elementary proof to avoid treating a formal nonintegrable pure power as an extremizer. For R>1 let f_R be 1 on (0,1), t^{-q/p} on [1,R) and zero on [R,∞). For 1≤t≤R,

  Hf_R=(p/s)t^{-q/p}−(q/s)t^{-1},
  H*f_R=(p/q)(t^{-q/p}−R^{-q/p}).

The two p-th power integrals over this range are respectively (p/s)^p log R+O(1) and (p/q)^p log R+O(1). Indeed their integrands factor into a constant times t^{-1}(1−z(t))^p, with z(t)=(q/p)t^{-s/p} and (t/R)^{q/p}, respectively; the integral of each z(t)dt/t is bounded independently of R, and 0≤1−(1−z)^p≤pz. The contribution on (0,1) is uniformly bounded for both: the first operator is 1 and the second is at most log(1/t)+p/q. Beyond R the second vanishes and the first equals (∫ f_R)/t=O(R^{s/p}/t); its p-th power tail weighted integral is O(1). Taking R→∞ yields D≥q/s.

The exact sharp companion weighted Hardy-minus-identity bounds in Strzelecki Theorem 2.2 and Corollary 2.4 imply D≤q/s in their high-weight branches: for 1<p≤2, q≥p−p^{(p−2)/(p−1)}; for p≥2, q≥p^{(p−2)/(p−1)}. Together with the power lower bound this is an already available exact conclusion of that source, not a new theorem here. The low-weight theorem above narrows the unknown part of the original question to the intermediate regions q∈(p−1,p−p^{(p−2)/(p−1)}) for 1<p<2 and q∈(1,p^{(p−2)/(p−1)}) for p>2. At p=2 there is no open gap. The unweighted p≥2 case is an alternative derivation of prior Kolyada results, not first priority.

## 5. Limitations and remaining problem

The proof above uses the unrestricted positive control u=h'/h≥0 and the inequality zV'≤sV. It cannot simply extend to the middle where s<max(1,r). A naive control optimization of arbitrary monotone h ignores the requirement that t(y)=y/h(y) is the inverse of the concave cumulative F, hence is convex in y. In smooth coordinates the latter gives u'≤u(1+u), and upward jumps of u may violate convexity. Thus the present method is a rigorous low-weight answer, not a global Bellman characterization. Any extension must account for these feasibility constraints.

## References

[1] M. Strzelecki, Hardy's operator minus identity and power weights, Journal of Functional Analysis 279 (2020), 108532. DOI: https://doi.org/10.1016/j.jfa.2020.108532. Preprint: https://arxiv.org/abs/1909.04780.

[2] S. Boza, J. Soria, Averaging operators on decreasing or positive functions: Equivalence and optimal bounds, Journal of Approximation Theory 237 (2019), 135–152. DOI: https://doi.org/10.1016/j.jat.2018.09.001.

[3] V. I. Kolyada, On the optimal relationships between Lp-norms for the Hardy operator and its dual for decreasing functions, Journal of Approximation Theory 252 (2020), 105362. DOI: https://doi.org/10.1016/j.jat.2019.105362.

[4] V. I. Kolyada, Optimal relationships between Lp-norms for the Hardy operator and its dual, Annali di Matematica Pura ed Applicata 193 (2014), 423–430. DOI: https://doi.org/10.1007/s10231-012-0283-9.

[5] A. Ben Said, G. Sinnamon, Best bounds for the dual Hardy operator minus identity on decreasing functions, arXiv:2507.02290 (2025); related but different H*−I estimates. https://arxiv.org/abs/2507.02290.

## Verification and priority status

The mathematical argument underwent independent internal review. Its scope is the optimal value in the two stated low-weight regions, not a full determination of $D_{p,a}$. This manuscript has not been externally peer reviewed or formally verified. The bibliography includes the known unweighted sharp results and identifies the exact earlier weighted result. A conventional literature search (December 26, 2026) did not establish priority for the genuinely weighted parameter regions; a complete novelty determination remains outstanding.
