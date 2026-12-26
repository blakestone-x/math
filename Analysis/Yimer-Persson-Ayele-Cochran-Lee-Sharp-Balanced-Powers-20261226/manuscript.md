# Sharp multidimensional Cochran–Lee inequalities for every balanced power pair p<q

**Research manuscript — December 2026**

## Abstract

We determine the optimal constant in the multidimensional Cochran–Lee geometric-mean inequality for every balanced pair of power weights, every pair of exponents $0<p<q<\infty$, and every rectangular domain with finite or infinite sides. The constant factors into explicit gamma-function expressions, and on the full orthant it is attained by a product of generalized gamma profiles. The proof conjugates the weighted inequality to exponential-kernel logarithmic averaging on Euclidean space, establishes a sharp one-dimensional calibration using two tangent branches of the exponential, and tensorizes the result. This answers the balanced-weight sharp-constant question in Yimer, Persson and Ayele (2023). We also identify the corrected boundedness condition on finite rectangles; sharp constants for genuinely unbalanced finite weights are not determined here.

## 1. Source, scope and main theorem

Markos Fisseha Yimer, Lars Erik Persson and Tsegaye Gedif Ayele, Some new multidimensional Cochran-Lee and Hardy type inequalities, Mathematical Inequalities & Applications 26 (2023), 887–903, DOI 10.7153/mia-2023-26-54, exact published PDF https://files.ele-math.com/articles/mia-26-54.pdf. Section 3, Proposition 1, equations (27) and (28), followed by Remark 2 and the explicit OPEN QUESTION on printed page 899 (PDF page index 12), requests the sharp constant for 0<p<q<∞. The exact operator is equation (7), and (28) specifies balanced powers. We give the sharp constant on every such balanced power pair in every dimension and on every indicated rectangle, not just the infinite domain.

Set n≥1, 0<p<q<∞, r=q/p>1, β_i>0, γ_i,η_i>−1 and 0<b_i≤∞. Suppose (η_i+1)/q=(γ_i+1)/p for every i. For a nonnegative measurable f on R_b=∏(0,b_i), define

 G_β f(x) = exp[∫_{∏(0,x_i)} log f(t) ∏(β_i x_i^{−β_i} t_i^{β_i−1})dt].

The best constant in

 (∫_{R_b} (G_β f)^q ∏x_i^{η_i}dx)^{1/q}
    ≤ C (∫_{R_b} f^p ∏x_i^{γ_i}dx)^{1/p}

is

 C = exp[Σ_i(γ_i+1)/(pβ_i)] ∏_{i=1}^n S(β_i,r)^{1/p},

where, writing a=1/(r−1),

 A(β,r) = exp(a+1) Γ(a+1) / [β (a+1)^a],
 S(β,r) = r^{−1/r} A(β,r)^{1/r−1}.

For R_b=(0,∞)^n equality is attained by the positive functions

 f(x)^p = c ∏ x_i^{β_i−γ_i−1}
                  exp[− (a+1) (x_i/d_i)^{β_i(r−1)}],

for arbitrary c,d_i>0 (the prefactors arising from d_i are absorbed into c). On finite rectangles the same sharp constant is approached by sending the corresponding d_i to zero, restricting these positive functions to the rectangle.

Scope: this answers the intended balanced-weight sharp-constant question as posed in the source following (28), including all dimensions, all 0<p<q, and both finite and infinite sides. The literal equation (27) has additional finite cases with unbalanced weights which Proposition 1 incorrectly rules out; Section 6 below separates that issue. We do not claim the sharp constant for those extra cases.

## 2. One-dimensional calibration theorem

For β>0 define the probability-kernel averaging operator on R,

 K_β L(x)=∫_0∞ β exp(−βu)L(x−u)du,
 T_β g(x)=exp[K_β log g(x)].

The sharp bound for every g∈L^1(R), g≥0, is

 ||T_β g||_r ≤ S(β,r) ||g||_1.

By convention exp(−∞)=0. For integrable g the positive part of log g is bounded by g and K_β g is finite everywhere representative-wise. Thus the extended logarithmic average is well defined and never +∞.

### 2.1. Regularization, endpoint conditions and log differential equation

First assume g≥ε exp(−|x|) for some ε>0 and g∈L^1(R). Then log g is locally integrable and its one-sided kernel integral converges absolutely at each x: the negative part is bounded by a constant plus |x| and the positive part by g. We may write L(x)=K_β log g(x)=β exp(−βx) ∫_{−∞}^x exp(βy) log g(y)dy. This is locally absolutely continuous with derivative L'=β(log g−L) almost everywhere. Hence h=T_β g=exp L is positive continuous, locally AC and

 g=h exp[v],  v=h'/(βh) a.e.

Jensen gives h≤K_β g. The convolution K_β g lies in L^1, is bounded above by β||g||_1, and tends to zero at both infinities. Indeed at −∞ it is at most β∫_{−∞}^x g; at +∞ split y≤x/2 and y>x/2 in the convolution to obtain βexp(−βx/2)||g||_1 + β∫_{x/2}∞ g. Consequently h→0 at both ends, h∈L^1∩L^r and its positive maximum M is attained at some x0∈R.

### 2.2. Two tangent branches

For z∈[0,1], define b_−(z)∈[0,1] and b_+(z)∈[1,e] by

 b(1−log b)=z,

with the continuous convention at b=0. These branches exist and are continuous because the left side increases from 0 to 1 on [0,1], and decreases from 1 to 0 on [1,e]. Convexity of the exponential gives, for all v∈R and every b>0,

 exp v ≥ b(1−log b)+bv,

with equality iff v=log b. For z=0 the b_− inequality is exp v≥0 and holds as the limiting case.

Let z=(h/M)^{r−1}, and use the positive branch b_+(z) for x≤x0, negative branch b_−(z) for x>x0. Multiplication by h gives the pointwise differential inequality

 g ≥ M^{1−r} h^r + (1/β) b_±((h/M)^{r−1}) h'.

No assumption on the signs of h' or monotonicity of h in these intervals is required, since each tangent is valid for every real v.

Integrate on finite intervals to the left and right of x0 and use the primitive of the continuous function b_±((w/M)^{r−1}) in w. This is legitimate for locally AC h. On passing endpoints to ±∞ the primitive evaluated at h tends to its value at 0. All the nonderivative terms are integrable, as established. Thus with A_h=∫ h^r,

 ||g||_1 ≥ M^{1−r} A_h + (M/β) B_r,
 B_r=∫_0^1 [b_+(w^{r−1})−b_−(w^{r−1})]dw>0.

This calibration accounts for arbitrary multiple peaks, since the exact derivative integrals only depend on reaching the maximum and tending to zero on each side. It does not assert that the positive and negative branches are chosen according to the derivative sign.

### 2.3. Explicit equality profile and optimality

Let k=β(r−1), a=1/(r−1), and set

 h_*(x)=exp[a + βx − a exp(kx)],
 v_*(x)=1−exp(kx),
 g_*(x)=h_*(x) exp(v_*(x))
       =exp[a+1 + βx − (a+1)exp(kx)].

Here max h_*=1, attained at x=0; h_* tends to zero at both ends. It is strictly increasing on (−∞,0) and strictly decreasing on (0,∞). Directly verify T_β g_*=h_* from the logarithmic average: K_β[βx]=βx−1 and K_β exp(kx)=β/(β+k) exp(kx)=exp(kx)/r. Since (a+1)/r=a, the stated identity follows. All logarithmic integrals converge since the exponential term decays to zero as x−u→−∞ and the linear term is integrable against the kernel.

Furthermore

 h_*^{r−1} = exp[1+kx−exp(kx)]
             = exp(v_*) (1−v_*).

Thus b_+(h_*^{r−1})=exp(v_*) for x≤0 and b_−(h_*^{r−1})=exp(v_*) for x≥0, because v_* is nonnegative left of zero and nonpositive right of zero. Every tangent inequality above is an equality for this profile. Although g_* does not have the initial lower bound by ε exp(−|x|), it has all the other established conditions directly (positive smoothness, convergent log convolution, integrable g_*,h_*^r, exact endpoint decay). Hence the same calibration applies to g_*.

The substitution t=exp(kx) yields

 ∫ g_* = exp(a+1)/k ⋅ Γ(a)/(a+1)^a
        = exp(a+1) Γ(a+1)/[β(a+1)^a] = A(β,r),
 ∫ h_*^r = exp(a+1)/k ⋅ Γ(a+1)/(a+1)^{a+1}
          = A(β,r)/r.

The second identity uses ar = a+1, and r=(a+1)/a. More explicitly h_*^r=exp(a+1) exp(rβx) exp(−(a+1)exp(kx)), and rβ/k=a+1, giving that gamma integral.

Calibration equality with M=1 therefore shows

 B_r/β = (r−1) A(β,r)/r.

Writing H_*=∫h_*^r=A(β,r)/r, the general lower bound becomes

 ||g||_1 ≥ A_h M^{1−r} + (r−1) H_* M.

For any given A_h>0, this right side is minimized over M>0 at M=(A_h/H_*)^{1/r}, by differentiation (strictly positive second derivative of the first term), since it diverges at zero and infinity. Substitute to obtain

 ||g||_1 ≥ r H_*^{1−1/r} A_h^{1/r}.

Equivalently ||h||_r ≤ [r H_*^{1−1/r}]^{−1} ||g||_1 = r^{−1/r} A(β,r)^{1/r−1}||g||_1. The explicit profile g_* gives equality, proving sharpness.

### 2.4. Arbitrary inputs

For arbitrary g≥0 integrable, use g_ε=g+εexp(−|x|) with ε>0. The preceding regular case gives the inequality for g_ε. As ε decreases to zero, log g_ε decreases pointwise (possibly to −∞); for ε≤1 the difference log(g+exp(−|x|))−log(g+εexp(−|x|)) is nonnegative increasing. Its kernel integral tends by monotone convergence to the corresponding extended difference. The first kernel logarithm has finite integral by Section 2.1, so T_β g_ε decreases to T_β g. Fatou on the nonnegative r-th powers gives the desired bound on taking ε→0; ||g_ε||_1 tends to ||g||_1. This handles g=0, vanishing intervals, and all integrable measurable inputs without smoothness.

## 3. Tensorization

On R^n let T_i act by T_{β_i} in coordinate i. The composition T_1...T_n equals the exponential of the product-kernel log average. This follows by Fubini separately for the positive and negative logarithmic parts: for g∈L^1(R^n), the product-kernel integral of log^+g is bounded by the integral of g times the bounded product kernel, hence finite. At a.e. fixed other coordinates, intermediate log-positive averages are likewise well defined. The extended negative average may be infinite, but the result is zero and no indeterminate +∞−∞ occurs. In addition Jensen gives T_i g≤K_i g, so each successive intermediate belongs to L^1 globally. These facts justify pointwise application in a.e. sections and iterated integral manipulations.

For two coordinates use the 1D inequality in x, followed by Minkowski's integral inequality in y (r>1), and then the 1D bound in y:

 ||T_1 T_2 g||_{L^r(dxdy)}
 ≤ S(β_1,r) ||∫_R T_2g(x,.)dx||_{L^r(dy)}
 ≤ S(β_1,r) ∫_R ||T_2 g(x,.)||_{L^r(dy)}dx
 ≤ S(β_1,r)S(β_2,r)||g||_1.

For n dimensions apply the same step to the first coordinate and use induction on the remaining n−1 coordinates; Minkowski holds in their joint L^r. For product g(x)=∏g_{*,i}(x_i), the product average factors and Fubini gives equality in the product bound. All norms are finite by the gamma values. Thus the sharp tensor constant is the product of the one-dimensional constants.

## 4. Exact logarithmic conjugation of original power weights

Use x_i=exp(y_i), and define g(y)=f(exp y)^p exp[Σ(γ_i+1)y_i]. Then ∫ g(y)dy is exactly the original right-side integral. The geometric-mean kernel in y becomes a product of the independent backward exponential distributions of rates β_i. Let T=T_1...T_n. The log averaging of the linear function (γ_i+1)y_i equals (γ_i+1)(y_i−1/β_i). Hence

 [G_β f(exp y)]^p
 = T g(y) exp[−Σ(γ_i+1)y_i + Σ(γ_i+1)/β_i].

Raising to r=q/p and multiplying by the original output Jacobian exp[Σ(η_i+1)y_i], the dependence on y cancels exactly because η_i+1=r(γ_i+1). Thus the original ratio of norms equals

 exp[Σ(γ_i+1)/(pβ_i)] (||Tg||_r/||g||_1)^{1/p}.

The n-dimensional bound and product extremals prove the stated formula on the full positive orthant. Solving the conjugation for each product g_{*,i}(y_i−log d_i) gives precisely the f stated in Section 1, up to a positive multiplicative constant.

## 5. Finite rectangles

On the log-coordinate rectangle R'=∏(−∞,log b_i), extend g by zero outside. The backward product kernel only evaluates coordinates y_i−u_i≤y_i, so for y∈R' this extension produces exactly the same T as the rectangle definition. The global bound applies to the zero extension and bounds the restricted numerator. Its denominator equals the restricted input norm.

For the sharp lower bound use a product of full-line equality profiles shifted by −L in each coordinate with finite b_i, unchanged elsewhere. Restrict to R' before considering the original inputs. In the restricted output, the backward nature ensures T has the same value as for the unrestricted shifted product. Changing variables back by the translation replaces each finite cutoff log b_i by log b_i+L. As L→∞, the integrals of the nonnegative product functions over these nested rectangles increase to their respective full-space integrals. Hence their ratio tends to the product sharp constant. These restricted inputs are positive on R' and therefore admissible even if the source is interpreted as requiring strict positivity. This proves equality of sharp constants for all finite or infinite rectangle side lengths under the balanced condition.

## 6. Additional literal finite-weight issue in Proposition 1

This subsection is a scope correction, not a solution of all unbalanced finite cases. In Proposition 1 the source claims condition (28) necessary and sufficient even on finite rectangles. Put δ_i=(η_i+1)/q−(γ_i+1)/p. The conjugation in Section 4 holds without balance except for the factor exp(q Σδ_i y_i) in the output r-th power integral. Consequently for finite b_i and δ_i≥0, exp(qδ_i y_i)≤b_i^{qδ_i}, so the balanced theorem bounds the unbalanced output norm by the balanced constant times ∏ b_i^{δ_i}. For an infinite side, one requires δ_i=0 for this argument. All such power parameters are admissible (choose γ_i>−1 and δ_i≥0). For example n=1, β=1, b=1, p=1,q=2,γ=0,η=2 yields δ=1/2>0 and a finite comparison constant despite failing (28).

Conversely, if δ_i<0 at any coordinate, translate a fixed product of positive full-line equality profiles in that log coordinate toward −∞, restricting to the rectangle. The input norm stays bounded; on a fixed window around the translated output profile, the output factor grows exponentially. For other coordinates choose fixed windows inside their permitted cutoffs; the product positive output has a nonzero finite contribution there. Therefore no finite norm constant exists. For δ_i>0 on an infinite side, translate toward +∞ instead; no upper cutoff in that coordinate interferes. This establishes the corrected boundedness condition: every finite side has δ_i≥0 and every infinite side has δ_i=0. The sharp constant beyond the balanced subset with some positive δ_i on finite sides is not determined here. The original open question arises immediately after the source asserts balance as necessary; our exact formula covers all parameters satisfying that asserted condition, and the entire admissible regime for infinite rectangles. Do not describe as resolving sharp constants in genuinely unbalanced bounded intervals.

## 7. References and verification

[1] M. F. Yimer, L. E. Persson, T. G. Ayele, Some new multidimensional Cochran–Lee and Hardy type inequalities, Mathematical Inequalities & Applications 26 (2023), 887–903. https://doi.org/10.7153/mia-2023-26-54. Published text: https://files.ele-math.com/articles/mia-26-54.pdf. Proposition 1, (27), (28), Remark 2, and the open question on p. 899.

[2] M. F. Yimer, Multidimensional weighted Pólya–Knopp inequalities with sharp constants, Mathematical Inequalities & Applications 25 (2022), 869–880. https://doi.org/10.7153/mia-2022-25-55.

[3] M. Ruzhansky, M. F. Yimer, Levin–Cochran–Lee inequalities and best constants on homogeneous groups, Aequationes Mathematicae 99 (2025), 1603–1623. https://doi.org/10.1007/s00010-024-01143-4. This concerns a related homogeneous-group model, not the scope claimed here.

The classical p=q sharp constants in [1, Theorem 4 and Remark 4] are prior results. As a consistency check, p=1,q=2,n=1,β=1,γ=0,η=1 gives C=1: f(t)=exp(−2t) has Gf(t)=exp(−t), and both weighted sides equal 1/2. The proof is analytic and uses no numerical optimization or discretization.

The mathematical argument underwent independent internal review, including direct examination of the original problem. It has not been formally verified or externally peer reviewed. A conventional literature search on December 26, 2026 identified the related works above, but did not establish priority for the sharp p<q formula. Novelty remains subject to further review. The exact constant is proved for the balanced weights specified in [1, Eq. (28)], including the entire bounded regime for infinite rectangular domains. The corrected boundedness criterion on finite domains does not establish the sharp constant in genuinely unbalanced bounded domains.
