# Exact characterization of nonnegative unbiased mean factories on unbounded orthants and compact boxes

Research manuscript, 25 December 2026; priority correction 29 December 2026. Internal mathematical audits completed; no external peer review or verified priority.

**Priority correction, 29 December 2026.** We thank the reader of [issue #7](https://github.com/blakestone-x/math/issues/7) for identifying Johan Wästlund, *Functions arising by coin flipping* (1999 manuscript), [Theorems 1.3 and 3.3](https://www.math.chalmers.se/~wastlund/coinFlip.pdf). These establish the scalar open-event characterization and lower-semicontinuity mechanism. If \(E\) is a coin open event, take its first certifying prefix length \(N\), choose an independent \(J\) with \(P(J=j)=2^{-j}\), and return \(2^J \mathbf{1}_{\{N=J\}}\). This is nonnegative, unbiased for \(P(E)\), and uses mean two Bernoulli inputs. Applying the theorem to powers of \(g=f/(1+f)\) and summing via independent randomization also handles finite unbounded targets on the open interval with a polynomial lower bound. A supplemental elementary endpoint-completion argument extends this to prescribed scalar endpoint values (see [priority note](priority-correction-20261229.md)). Thus the scalar bounded-input characterization and its finite mean input-cost existence are not claimed as original contributions. Wästlund's cited theorems do not themselves cover arbitrary unbounded nonnegative inputs, multivariate face/support conditions, or the explicit half-line counterexample to the 2015 conjecture; those remain separate claims with provisional priority. The mathematical statements and proofs below are otherwise unchanged.

## Abstract

Jacob and Thiéry (Annals of Statistics, 2015, Section 3.1) conjectured that a nonnegative unbiased estimator of \(f(\mathbb E X)\), from iid nonnegative integrable inputs with arbitrary unknown law, exists only for nonnegative-coefficient power series. We disprove this conjecture by a simple bounded nonconstant example and give an exact characterization far beyond it. On the half-line, the admissible finite nonnegative functions are zero and the nondecreasing lower-semicontinuous functions satisfying a polynomial lower bound at zero, with the constant-positive-at-zero case automatic. Our proof extends to arbitrary finite-dimensional nonnegative vectors with dependent coordinates and to arbitrary compact boxes, including discontinuous lower-semicontinuous targets. The construction is a sum of nonnegative Bernstein polynomial expectations in truncated means, with a uniformly integrable input-sample count independent of the input distribution. The distinction between bounded and merely nonnegative outputs is essential. No claim of uniformly bounded estimator variance or computational efficiency is made.

## 1. Source and model

P. E. Jacob and A. H. Thiéry, *On nonnegative unbiased estimators*, Annals of Statistics 43(2) (2015), 769–784, DOI 10.1214/15-AOS1311, arXiv:1309.6473v4. Definition 2.2 asks for an algorithm with an independent auxiliary uniform random variable, iid samples from an arbitrary distribution on a prescribed \(\mathcal X\) with finite first moment, an almost surely finite stopping index, and almost surely nonnegative output with mean \(f(m_1)\). There is no upper bound on the output or requirement of finite variance. The source's Section 3.1, p. 779 (arXiv PDF p. 11) defines the subclass \(\mathcal F\) of nonnegative-coefficient power series in (3.1), and \(\mathcal C\) of admissible f-factory functions on \([a,\infty)\), and explicitly conjectures their equality. Lemma 3.1 proves the necessity of monotonicity using rare mean-changing contamination. Section 3.2, p. 780, proves Theorem 3.1 for **continuous** functions on compact intervals with a polynomial lower bound (3.2); its preliminary text also asserts continuity is necessary. The latter assertion is not valid with merely nonnegative, potentially unbounded random outputs, as we demonstrate below; the stated continuous-function theorem itself remains valid. Section 4.1 explicitly notes that multidimensional targets were not considered. Our model uses precisely Definition 2.2 for the scalar case and its direct finite-dimensional generalization.

A function is always finite-valued and nonnegative unless stated otherwise. No computability hypothesis on the given function or on the measurable algorithm maps is imposed, matching the mathematical definition in the source. The proof gives explicit degree and coefficient selection whenever the continuous lower approximations and their moduli are supplied (the general measurable existence claim does not by itself give an effective representation of an arbitrary noncomputable function).

## 2. The main assertions

### 2.1. Half-line and nonnegative orthant

**Theorem 1.** Fix \(d\ge1\). Let \(f:[0,\infty)^d\to[0,\infty)\). A nonnegative unbiased mean factory exists for every iid integrable random vector \(X\in[0,\infty)^d\), with arbitrary coordinate dependence, if and only if either \(f\equiv0\), or the three conditions below hold.

(i) \(f\) is componentwise nondecreasing.

(ii) \(f\) is lower semicontinuous in the usual topology on the orthant.

(iii) Let \(\mathscr S\) be the inclusion-minimal supports of nonnegative vectors \(x\) with \(f(x)>0\), where \(\operatorname{supp}x=\{i:x_i>0\}\). For every \(S\in\mathscr S\) there are \(c_S>0\), \(m_S\in\mathbb N\) such that
\[
 f(x)\ge c_S\prod_{i\in S}\min(x_i,1)^{m_S}
 \quad\text{for every }x\in[0,\infty)^d.
 \tag{1}
\]
Here the empty product is one.

When these conditions hold, there is a factory whose number of input samples is chosen independently of their values and has a finite, uniformly bounded expectation. The bound may depend on the fixed target \(f\), not on the unknown distribution. Both the zero function and positive constants are included.

For \(d=1\) the nontrivial condition (iii) reduces to
\[
 f(x)\ge c\min(x,1)^m\quad(x\ge0)
 \tag{2}
\]
for constants \(c>0\), integer \(m\ge1\) (automatic for \(f(0)>0\)). Translation and reflection give the analogous exact characterization on either scalar half-line \([a,\infty)\) or \((-\infty,b]\), with monotonicity in the direction away from the finite endpoint. In particular the answer to the original conjecture \(\mathcal F=\mathcal C\) is negative, even for continuous bounded strictly increasing functions.

The definition of \(\mathscr S\) is meaningful without assuming that positivity is constant on the relative interiors of faces. Under (iii), each minimal active support is positive at every vector whose support contains it; by definition every positive point contains such a minimal support. Consequently the positivity set is exactly the union of the indicated upward support classes.

### 2.2. Compact boxes

Let \(Q=[0,1]^d\). A face \(F\) has coordinates partitioned into \(I_0,I_1,I_*\), which are fixed at zero, fixed at one, and free respectively. Let \(\operatorname{relint}F\) denote its relative interior (free coordinates strictly between zero and one, with the usual singleton convention). Define
\[
 z_F(p)=\prod_{i\in I_0}(1-p_i)
       \prod_{i\in I_1}p_i
       \prod_{i\in I_*}p_i(1-p_i).
 \tag{3}
\]
It is positive exactly on the relative interiors of faces containing \(F\). Let \(\mathscr F\) be the inclusion-minimal faces having a point in their relative interior where \(f>0\).

**Theorem 2.** Fix \(d\ge1\). A finite nonnegative function \(f:Q\to[0,\infty)\) has a nonnegative unbiased mean factory for every iid random vector \(X\in Q\) if and only if it is identically zero, or it is lower semicontinuous and for each \(F\in\mathscr F\) there are \(c_F>0\), \(m_F\in\mathbb N\) with
\[
 f(p)\ge c_F z_F(p)^{m_F}\quad(p\in Q).
 \tag{4}
\]
The same independent finite-mean sample-count guarantee holds. Coordinatewise affine changes identify any product of nondegenerate compact intervals with \(Q\); degenerate constant coordinates can be omitted.

In the scalar compact case, this is equivalent to the simple criterion
\[
 f\equiv0\quad\text{or}\quad
 \left[f\text{ lower semicontinuous and }\
   f(p)\ge c\min\{p^m,(1-p)^m\}\ \text{for all }0\le p\le1\right].
 \tag{5}
\]
Thus the continuous-function Theorem 3.1 of Jacob–Thiéry is recovered, and lower semicontinuity is the exact extension in the source's unrestricted-output model. In particular bounded discontinuous examples \(1+\mathbf1_{\{p>1/2\}}\) also have such estimators, although an always bounded estimator for a discontinuous target from Bernoulli trials cannot exist.

## 3. Necessity

We give the arguments in vector form and explicitly specialize the source's scalar reasoning.

### 3.1. Nonnegative stopping paths

Suppose a factory exists. For an iid input law supported on finitely many fixed vectors \(v_1,\ldots,v_m\), let \(\Psi(w)\) for word \(w=(v_{i_1},\ldots,v_{i_n})\) be the expected output over auxiliary randomness multiplied by the event that the algorithm stops after exactly these \(n\) inputs. Under a full-support input law all finite words have positive probability; hence the assumption that output is nonnegative and has finite mean implies every \(\Psi(w)\) is nonnegative and finite. This is also true for deterministic or degenerate probabilities within this finite alphabet, since the same measurable word outputs are used. Any allowed zero-sample stopping event contributes an additional nonnegative constant (the source uses positive stopping indices, and the proof is unchanged).

For input probabilities \(q_i\), conditioning on the stopping word and applying Tonelli gives
\[
 \mathbb E_q Y=\sum_{n\ge1}\sum_{w:\,|w|=n}
   \Psi(w) \prod_{j=1}^n q_{i_j}.
 \tag{6}
\]
The terms are continuous nonnegative functions of the probabilities. Their sum is lower semicontinuous, either by Fatou or as a supremum of continuous partial sums. For any mean vector \(x\) in a fixed compact box, choose the input law supported on its corners with independent Bernoulli coordinates so the mean is \(x\). Then the probabilities are products of affine functions of the coordinates. Formula (6) proves lower semicontinuity on every such box, hence on the whole nonnegative orthant as well. In particular a nondecreasing target must take the lower value at each upward jump in the interior, rather than the higher post-jump value. The argument does not imply upper semicontinuity, because the output need not be bounded.

### 3.2. Orthant monotonicity and the lower bound

If \(x\le y\) coordinatewise, feed the factory the deterministic \(x\) input. For \(0<\epsilon<1\), use instead the input law with mass \(1-\epsilon\) at \(x\) and \(\epsilon\) at \(w=x+(y-x)/\epsilon\), which lies in the orthant and has mean \(y\). On every stopping path of the deterministic input containing at most \(N\) samples, the contaminated input follows it with probability at least \((1-\epsilon)^N\). Nonnegativity yields
\[
 f(y)\ge(1-\epsilon)^N\mathbb E_x[Y\mathbf1_{\{\tau\le N\}}].
\]
First let \(\epsilon\downarrow0\), then \(N\to\infty\), obtaining \(f(y)\ge f(x)\). This is exactly the source's rare-contamination monotonicity mechanism, and does not require any sample-cost integrability.

For any minimal support \(S\), choose a deterministic vector \(x^0\) supported on \(S\) with \(f(x^0)>0\). Under deterministic input \(x^0\), some finite stopping index \(n\) has strictly positive expected output contribution \(a>0\), since the sum of all contributions is \(f(x^0)\). When \(S=\varnothing\), monotonicity already gives \(f(x)\ge f(0)>0\). Otherwise let \(x\) have all \(x_i>0\) for \(i\in S\), and put
\[
 p=\min\bigl\{1/2,\ \min_{i\in S}x_i/(2x_i^0)\bigr\}>0.
\]
Then \(w=(x-px^0)/(1-p)\) has nonnegative coordinates. The input law \(p\delta_{x^0}+(1-p)\delta_w\) has mean \(x\). The event that the first \(n\) positions all arise from its \(x^0\) component has probability \(p^n\); on this event the fixed stopping word contribution is \(a\). Therefore \(f(x)\ge a p^n\). There exists \(\eta>0\) depending on \(x^0\) alone with
\[
 p\ge\eta\min_{i\in S}\min(x_i,1)
   \ge\eta\prod_{i\in S}\min(x_i,1).
\]
For example \(\eta=\min\{1/2,\min_{i\in S}1/(2x_i^0)\}\) works. This gives (1) with \(m_S=n\) and \(c_S=a\eta^n\); if \(n=0\) we may replace the exponent by \(1\), as all factors are at most one. If some required \(x_i=0\), the desired right side is zero. This proves necessity of all conditions of Theorem 1.

### 3.3. Compact faces and the lower bound

For any minimal active face \(F\), choose \(p^0\in\operatorname{relint}F\) with \(f(p^0)>0\), and use independent Bernoulli coordinates with this mean as the iid input. Formula (6), now on the corner alphabet, has some positive word term of length \(n\) with coefficient \(a>0\) and nonzero probability at \(p^0\). The probability monomial at a general \(p\in Q\) has the form
\[
 \prod_i p_i^{r_i}(1-p_i)^{n-r_i}.
\]
For \(i\in I_0\), all coordinates of the word must have been zero, so \(r_i=0\); for \(i\in I_1\), all must have been one, so \(r_i=n\). For a free coordinate both exponents are at most \(n\). Since the factors lie in \([0,1]\), the monomial is at least \(z_F(p)^n\), including endpoints with the convention that a zero-th power is one. Thus \(f(p)\ge a z_F(p)^n\). Again \(n=0\) may be replaced by \(1\). This proves (4). Positivity propagates from any active face to all containing faces under this bound; the minimal faces suffice by the finite face lattice.

In the scalar cube, a positive word term implies the lower bound \(f(p)\ge a \min(p,1-p)^n\) directly. Conversely, if (5) holds for a nonzero function, every interior point is positive. If both endpoints are zero, the sole minimal active face is the full interval and (4) follows since \(p^m(1-p)^m\le \min(p^m,(1-p)^m)\). If an endpoint is positive, lower semicontinuity gives a positive lower bound in its neighborhood. If exactly one endpoint is positive, combining this bound with (5) on the rest of the interval gives (4) for that endpoint face (e.g. \(c'(1-p)^m\) for the zero-coordinate face when \(f(0)>0\)). If both are positive, lower semicontinuity and positivity everywhere imply a positive minimum on the compact interval, giving both bounds. This proves the scalar equivalence.

## 4. A constructive positive approximation lemma

The key is to approximate *residuals* from below by positive Bernstein polynomials, rather than apply a signed telescoping estimator to arbitrary approximations.

We use finite coordinate vectors \(t^{(j)}=(t_1,\ldots,t_j)\) (coordinates may themselves be finite blocks). For each stage \(j\), the feasible vectors belong to a known compact convex set \(K_j\subset[0,1]^{D_j}\). Projection of \(K_j\) on preceding coordinates is contained in \(K_{j-1}\). Each scalar coordinate is the expectation of a known measurable \([0,1]\)-valued function of the input. Thus its Bernoulli coin with success probability that coordinate can be generated using an independent input sample \(X\) and auxiliary uniform \(V\).

Suppose there is a fixed nonnegative polynomial baseline \(r(t^{(1)})\), which is the expectation of a nonnegative random variable obtained with a fixed finite number of input samples. We allow \(r=1\) and constant functions. Let \(G_j:K_j\to[0,\infty)\) be continuous real functions with the properties
\[
 G_j\ge G_{j-1}\quad\text{on feasible extensions},\qquad
 G_j\ge c r,\qquad G_j=0\text{ at }r=0,
 \tag{7}
\]
for a fixed \(c>0\). On each actual input distribution, assume \(G_j\to F\) for some desired finite target \(F\). We show how to construct nonnegative unbiased estimators with expectations summing to \(F\), and a finite expected sample count. If \(r\) is identically zero on some set, (7) dictates zero target there.

Choose \(\epsilon_0=1\), \(\epsilon_j=2^{-j}\) for \(j\ge1\), and \(S_0=0\). Inductively construct
\[
 S_j(t^{(j)})=S_{j-1}(t^{(j-1)})+r(t^{(1)})P_j(t^{(j)}),
 \tag{8}
\]
where \(P_j\) is a multivariate Bernstein polynomial with nonnegative coefficients, such that
\[
 0\le S_j\le(1-\epsilon_j)G_j.
 \tag{9}
\]
The normalized residual on the open subset \(r>0\) of \(K_j\) is
\[
 H_j=\frac{(1-\epsilon_j)G_j-S_{j-1}}r.
\]
For \(j\ge2\), (7) and (9) imply
\[
 H_j\ge (\epsilon_{j-1}-\epsilon_j)G_j/r
       \ge (\epsilon_{j-1}-\epsilon_j)c =: \delta_j>0;
\]
the same lower bound holds for \(j=1\) by \(S_0=0,\epsilon_0=1\). The residual is continuous wherever \(r>0\); it need not remain bounded near \(r=0\).

Let \(\theta_j:[0,\infty)\to[0,1]\) be continuous, zero on \([0,1/(2j)]\), one on \([1/j,\infty)\), linear between. Define on \(K_j\)
\[
 L_j=\delta_j/2+\theta_j(r)(H_j-\delta_j/2)\quad(r>0),
 \qquad L_j=\delta_j/2\quad(r=0).
\]
Because the cutoff vanishes on a whole neighborhood of the zero set, this is continuous on the compact set. It satisfies \(L_j\ge\delta_j/2\) everywhere, and \(L_j\le H_j\) where \(r>0\). In particular \(L_j=H_j\) on \(r\ge1/j\).

Extend \(L_j\) continuously to the whole cube by \(L_j\circ\pi_{K_j}\), where \(\pi_{K_j}\) is nearest Euclidean projection onto the nonempty compact convex set. The projection is unique and continuous: uniqueness follows from strict convexity of the squared norm, and continuity follows by compactness and uniqueness of all subsequential limits, or the standard nonexpansivity of convex projection. This extension keeps the same positive lower bound.

For any continuous function \(\ell\) on a finite cube, its tensor-product Bernstein approximants converge uniformly to \(\ell\). For completeness, the polynomial of degree \(n\) in each of \(D_j\) variables is
\[
 B_n\ell(t)=\sum_{k_1,\ldots,k_{D_j}=0}^n
       \ell(k_1/n,\ldots,k_{D_j}/n)
       \prod_{i=1}^{D_j}{n\choose k_i}t_i^{k_i}(1-t_i)^{n-k_i}.
\]
It equals \(\mathbb E\ell(K/n)\) for independent binomial \(K_i\) with parameters \(n,t_i\). Uniform continuity of \(\ell\), and \(\mathbb E\|K/n-t\|^2\le D_j/(4n)\) uniformly, prove uniform convergence via the usual split into the event of distance at most a continuity modulus scale and its complement.

Choose a finite \(n_j\) with uniform approximation error at most \(e_j=\delta_j/8\). Set \(P_j=B_{n_j}(L_j\circ\pi_{K_j})-e_j\). Because Bernstein basis polynomials sum to one, this subtracts \(e_j\) from each coefficient. Every coefficient is at least \(\delta_j/2-e_j>0\). On \(K_j\),
\[
 L_j-2e_j\le P_j\le L_j.
 \tag{10}
\]
At \(r>0\), this yields \(rP_j\le rH_j\) and proves (9); at \(r=0\), both sides of (9) are zero by (7) and induction. Nonnegativity of each increment proves that \(S_j\) is nondecreasing along actual coordinates. When \(r>0\) for an actual distribution, for all sufficiently large \(j\), \(r\ge1/j\). Then (10) gives
\[
 S_j\ge (1-\epsilon_j)G_j - 2re_j.
\]
As \(\epsilon_j,e_j\to0\), the upper bound (9) and convergence of \(G_j\) prove \(S_j\to F\). At \(r=0\), \(G_j=0\) and convergence is automatic. Thus
\[
 F=\sum_{j\ge1}rP_j(t^{(j)})
 \tag{11}
\]
is a pointwise sum of nonnegative polynomial expectations, not a formal power-series expansion in the unbounded mean.

To realize \(P_j\), generate for each coordinate \(n_j\) independent Bernoulli coins (using fresh input samples and independent uniforms), and output the corresponding nonnegative Bernstein coefficient indexed by the resulting success counts. This has expectation \(P_j\). Generate the baseline nonnegative estimator independently using its fixed finite sample count. Their product has expectation \(rP_j\), and its number of input samples \(N_j\) is deterministic and finite. If the baseline is a finite sum of products of independent coins, this procedure uses a fixed number of fresh samples for all products and adds them. There is no assumption of independent input coordinates, because a new independent input vector is used for each individual coin.

Choose an independent positive integer \(J\) with probabilities
\[
 q_j=\frac{2^{-j}/(1+N_j)}{\sum_{\ell\ge1}2^{-\ell}/(1+N_\ell)}.
 \tag{12}
\]
All probabilities are positive, their normalizer is positive and finite, and
\(\mathbb E N_J\le1/\sum_{\ell\ge1}2^{-\ell}/(1+N_\ell)<\infty\).
Output the stage-\(J\) nonnegative estimator divided by \(q_J\), then stop. Conditional expectation and Tonelli give exactly (11). Sample count is independent of all input draws. The source's independent auxiliary uniform can encode the index \(J\) and all independent uniforms used for coins, by a measurable splitting of an infinite fair binary digit sequence. If a compulsory minimum sample count is required, one extra unused sample can be taken. This completes the general constructive lemma.

It is important that (12) controls only the expected number of input samples. It may create very large output weights and does not imply finite variance. Precomputing the entire family of degrees is not counted as an input sample, and no total computational-time guarantee is asserted. For mathematically specified arbitrary functions, the selection of a degree from a known approximation modulus is an existence construction of measurable maps, consistent with Definition 2.2. It is not an oracle-free numerical algorithm for evaluating an arbitrary noncomputable \(f\).

## 5. Sufficiency on the nonnegative orthant

Assume the conditions of Theorem 1, with \(f\) nonzero. For each minimal support \(S\), choose bounds \(c_S,m_S\) as in (1). Set
\[
 R(x)=\sum_{S\in\mathscr S}\prod_{i\in S}\min(x_i,1)^{m_S}.
\]
Since \(\mathscr S\) is finite and nonempty, \(f(x)\ge cR(x)\) for a common \(c>0\); take \(c=\min_S c_S/|\mathscr S|\). Both \(R\) and \(f\) vanish on exactly the same supports. Indeed any positive \(f(x)\) contains a minimal active support, and each summand positive implies \(f(x)>0\) by (1). \(R\) is continuous and componentwise nondecreasing.

Use continuous lower approximants
\[
 h_j(x)=\inf_{y\in[0,\infty)^d}\{f(y)+j\|x-y\|_1\},\qquad
 f_j(x)=\max\{h_j(x),cR(x)\},\quad j\ge1.
\]
The infimum is finite (take \(y=x\)), nonnegative, \(j\)-Lipschitz, and increases with \(j\). Each \(h_j\) is componentwise nondecreasing: for \(x\le x'\) and any \(y\), put \(y'=\min(x,y)\) componentwise. Then \(f(y')\le f(y)\), \(\|x-y'\|_1\le\|x'-y\|_1\); taking infima proves the assertion. Also \(h_j(x)\uparrow f(x)\) at each \(x\): choose \(y_j\) within \(1/j\) of its infimum. The bound on the objective by \(f(x)+1/j\) gives \(y_j\to x\). Lower semicontinuity then gives \(\liminf f(y_j)\ge f(x)\), while \(h_j(x)\le f(x)\). Thus \(f_j\) are continuous nonnegative componentwise nondecreasing, increase pointwise to \(f\), and satisfy \(cR\le f_j\le f\).

At stage \(j\), for \(i=1,\ldots,d\), \(k=1,\ldots,j\), form normalized truncated means
\[
 t_{i,k}=\mathbb E\min(X_i,k)/k\ \in[0,1],\qquad
 u^{(j)}=(jt_{1,j},\ldots,jt_{d,j}).
\]
For each fixed coordinate, the vector \(k\mapsto \min(x,k)/k\), \(k=1,\ldots,j\), as \(x\) ranges over the nonnegative half-line, is the polygonal curve with vertices at integer \(x=0,1,\ldots,j\) (constant after \(j\)). Its expectation set is exactly the convex hull of these finitely many vertices: any input lies on the curve, and any convex combination of vertices is realized by a finitely supported marginal. Across \(d\) coordinates the full feasible set \(K_j\) is the product of those compact polytopes, because arbitrary coordinate dependence is allowed and independent coordinate laws already realize all tuples. Projection consistency holds. In particular \(u^{(j)}\) is componentwise at least \(u^{(j-1)}\) everywhere on feasible extensions, and its support is exactly that of \(u^{(1)}\), since \(\min(X_i,k)>0\) if and only if \(X_i>0\). For each input law, \(u^{(j)}\to\mathbb E X\) by monotone convergence, coordinatewise.

Take \(r=R(u^{(1)})\), a sum of monomials in the first-stage clipped means. It has a nonnegative finite-sample estimator by multiplying independent clipped-mean Bernoulli coins and summing over the finite supports (empty product one). Let \(G_j=f_j(u^{(j)})\) on \(K_j\). This is continuous, nondecreasing along feasible extensions, and at least \(cR(u^{(j)})\ge cr\). If \(r=0\), the support is inactive and \(G_j\le f(u^{(j)})=0\). For each actual mean \(\mu\) and fixed \(k\), when \(j\ge k\) we have \(G_j\ge f_k(u^{(j)})\). Continuity of \(f_k\) and convergence of \(u^{(j)}\) give \(\liminf_j G_j\ge f_k(\mu)\). Take the supremum over \(k\), while \(G_j\le f(\mu)\) by monotonicity. It follows that \(G_j\uparrow f(\mu)\), including discontinuities allowed by lower semicontinuity. All conditions of Section 4 hold; apply its construction. This proves Theorem 1.

In the scalar case with \(f(0)>0\), the empty support is minimal and the bound is constant. With \(f(0)=0\) and \(f\not\equiv0\), the only minimal support is \(\{1\}\), giving (2). Conversely a nonzero nondecreasing lsc \(f\) satisfying (2) meets all the vector theorem's requirements on the half-line; if \(f(0)>0\), choose the baseline constant and note (2) is automatically true. Reflection about the finite endpoint treats an upper-bounded half-line.

## 6. Sufficiency on the compact cube

Assume the conditions of Theorem 2, with \(f\) nonzero. Define
\[
 R(p)=\sum_{F\in\mathscr F}z_F(p)^{m_F},\qquad
 c=\min_{F\in\mathscr F}c_F/|\mathscr F|.
\]
The lower bound yields \(f\ge cR\); the active-face property shows \(f(p)>0\) if and only if \(R(p)>0\). Here \(R\) is a polynomial in \(p_i,1-p_i\) with nonnegative product coefficients; each monomial is the expectation of a product of independent Bernoulli successes and failures. Such coins with means \(p_i=\mathbb EX_i\) are generated using a fresh bounded input and uniform; use independent draws for each occurrence.

Construct \(h_j\) by the same infimum formula on \(Q\); it is continuous, Lipschitz, nondecreasing in the index \(j\) and converges pointwise to \(f\) by lower semicontinuity just as before. We do not need coordinatewise monotonicity. Set \(G_j(p)=\max\{h_j(p),cR(p)\}\). Take the same cube coordinate vector \(p\) at every stage, \(K_j=Q\), and \(r=R(p)\) (the construction in Section 4 allows unchanged finite coordinate lists). Conditions (7) hold, and \(G_j\uparrow f(p)\). The lemma yields the factory with finite expected input count. This proves Theorem 2 including arbitrary compact lower-semicontinuous targets, not merely continuous bounded ones.

For clarity, the lower bound criterion does not permit a nonzero estimator target vanishing at any interior point of the cube, since every finite Bernoulli corner path has positive probability there. If a nonzero target is positive at a corner or face, it is also positive throughout the relative interior of every larger face containing it. These restrictions are represented exactly by (4).

## 7. An especially simple explicit counterexample to the 2015 conjecture

The general classification implies that \(f(\mu)=1-e^{-\mu}\) has a factory on the half-line despite being impossible to express as a power series with all coefficients nonnegative: any such nonconstant series is unbounded on the half-line, while this \(f\) is bounded. We give a shorter elementary construction independent of Sections 4–5, with expected input sample count exactly two (or at most three if an unused compulsory sample is counted). This also provides a direct counterexample without any multivariate machinery.

Choose integer \(J\ge1\) with \(q_j=2^{-j}\). Given \(J=j\), draw \(N\sim\mathrm{Poisson}(j)\) independently. Take \(N\) iid samples \(X_i\ge0\), and iid uniforms \(V_i\). Put
\[
 B_i^{+}=\mathbf1\{V_i\le\min(X_i,j)/j\},\qquad
 B_i^{-}=\mathbf1\{V_i\le\min(X_i,j-1)/j\}.
\]
These are nested \(B_i^{-}\le B_i^{+}\). Define the output
\[
 Y=2^J\mathbf1\{\ \sum_{i=1}^N B_i^{+}>0,\ \sum_{i=1}^N B_i^{-}=0\ \}.
\]
Conditional on \(J=j\), with \(t_j=\mathbb E\min(X,j)\) and \(t_0=0\), \(N\) Poisson and the success means \(t_j/j,t_{j-1}/j\) imply
\[
 \mathbb P\bigl(\sum B_i^+=0\mid J=j\bigr)=e^{-t_j},\qquad
 \mathbb P\bigl(\sum B_i^-=0\mid J=j\bigr)=e^{-t_{j-1}}.
\]
The two no-success events are nested. The event in \(Y\) is their difference, of probability \(e^{-t_{j-1}}-e^{-t_j}\ge0\). Averaging over \(J\) and using \(t_j\uparrow\mu\) proves by telescoping
\[
 \mathbb EY=\sum_{j\ge1}(e^{-t_{j-1}}-e^{-t_j})=1-e^{-\mu}.
\]
Moreover \(\mathbb EN=\sum_{j\ge1}2^{-j}j=2\). The output is nonnegative and finite on every branch, independent of the tail behavior except the target's finite-mean assumption. The algorithm has no input-law-dependent stopping decision. For the original lower endpoint \(a\), replace \(X\) by \(X-a\) and take \(f(\lambda)=1-e^{-(\lambda-a)}\). This explicitly refutes the source's conjecture for every finite \(a\). It also distinguishes the present task from the impossible construction of a nonnegative unbiased estimator for the decreasing function \(e^{-\mu}\) on an unrestricted lower-bounded input law.

The general theorem further supplies factories for \(\sqrt\mu\), \(1+\mathbf1_{\{\mu>1\}}\), and all increasing lsc functions satisfying (2). In contrast, the increasing function \(e^{-1/\mu}\) for \(\mu>0\) with value zero at \(\mu=0\) admits no factory: it decays faster than every polynomial at zero, contradicting (2). A threshold function that vanishes on an interval of positive means but is nonzero later is also impossible. These examples show that monotonicity alone is neither the source's conjectured analytic restriction nor the actual criterion.

In the compact case \(f(p)=1+\mathbf1_{\{p>1/2\}}\) is lsc (its value at the jump equals the lower left-hand value) and everywhere at least one, so it meets (5) and admits a nonnegative estimator with unbounded output permitted. If an estimator were bounded by some fixed \(M\) under all Bernoulli input parameters, then \(f\) and \(M-f\) would both be lower semicontinuous by the path argument applied to the nonnegative outputs \(Y\) and \(M-Y\). This forces continuity, giving a direct distinction from classical Bernoulli factories. Even when the target is bounded, requiring the estimator itself to be bounded is a substantial additional condition.

## 8. Prior-work distinction and reproducibility

The source's monotonicity argument and finite stopping-word necessity on scalar Bernoulli inputs are explicitly credited above (Lemma 3.1 and proof of Theorem 3.1). Its Poisson series construction for the positive exponential is also prior; our negative-exponential-complement increment is nonnegative because of nested thinning of truncated inputs and does not contradict the source's no-factory statement for decreasing functions. The general lower-residual construction uses classical multivariate Bernstein approximation, whose positivity and uniform convergence are proved directly here. Keane and O'Brien, *A Bernoulli factory*, ACM TOMACS 4(2) (1994), 213–219, DOI 10.1145/175007.175019, is prior for the bounded Bernoulli-output factory criterion, as also credited by Jacob–Thiéry. Goyal and Sigman, *On simulating a class of Bernstein polynomials*, ACM TOMACS 22(2) (2012), Article 12, DOI 10.1145/2133390.2133396, is prior for simulation of Bernstein polynomials. We claim neither the polynomial coin simulation nor repeated independent randomization as new; the principal candidate is the exact target-class characterization on unrestricted half-lines/orthants and the corresponding constructive disproof. Scalar compact cases follow from Wästlund (1999) as explained in the priority correction. Multivariate compact-box priority remains provisional.

Indexed prior screening on 25 December 2026 used exact source identifier, title, DOI, author names, “f-factory conjecture”, “nonnegative unbiased lower semicontinuous”, and “unbounded input factory Bernstein”. The indexed hits repeatedly recover the original 2015 conjecture and statements of standard Bernoulli factories. No matching general characterization or explicit nested-thinning bounded nonconstant half-line counterexample was identified. The current sampling-question compilation at https://peteroupc.github.io/sampling.html still records the 2015 power-series conjecture. This is not a proof of priority. A separate direct World Research State search by the prior-checking worker returned zero works for exact 1309.6473 and the original title, zero full-text matches for `Jacob Thiery f factory`, and only the adjacent WRS-P007041 (nonadaptive Bernoulli factories, closed-interval exponential tails/Hölder budgets) on the broad title query. This does not certify priority. No exhaustive independent proof-database search is claimed in this source.

All proofs are independent of simulations. The easiest direct reproduction of the central negative answer is Section 7: derive the two no-success probabilities by the finite Poisson generating function and telescope. An accompanying Python 3 script runs 1,177 nested Poisson increment checks and 80 telescoping finite-support examples (floating point with tolerance 1e-12 for the Poisson probabilities), checks the geometric expected-sample-cost identity in exact rational arithmetic through L=79, and verifies 120 tensor Bernstein positivity and expectation identities on rational finite parameter grids. All checks passed. The companion check is a regression aid rather than the proof of the general theorem.
