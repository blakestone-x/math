# Exact Stieltjes-moment threshold for Gaussian homogeneous functionals; the Gaussian permanent, all sizes, and moment-equivalent laws with a zero atom

AI-assisted manuscript dated 27 December 2026. Two independent internal mathematical/source audits passed; priority provisional. This is a prior-derived answer to a specifically stated source question, not a claim that the general moment-problem techniques are new.

## 1. Primary question and current prior

Sepehr Nezami, *Permanent of random matrices from representation theory: moments, numerics, concentration, and comments on hardness of boson-sampling*, arXiv:2104.06423v1, April 2021, https://arxiv.org/pdf/2104.06423, §7 printed p47, Definition 7.1 and subsequent paragraph, explicitly formulates the Stieltjes moment question for the squared absolute permanent of an i.i.d. standard complex Gaussian matrix and says that uniqueness was unknown, suspecting nonuniqueness. The moment sequence in his Eq.(1)–(2) and throughout is E|Perm(M)|^{2t}. We answer that question exactly, including small sizes: the Stieltjes moment problem for the squared magnitude is determinate for sizes 1,2 and indeterminate for every size ≥3. We give bounded perturbations and moment-equivalent laws with strictly positive mass at zero, despite the original having no mass there.

Direct standard antecedents: J. Stoyanov, *Stieltjes classes for moment-indeterminate probability distributions*, J. Appl. Prob. 41A (2004), 281–294, https://www.cambridge.org/core/journals/journal-of-applied-probability/article/abs/stieltjes-classes-for-momentindeterminate-probability-distributions/3D6EA0EEC47B46B3DDA05BA0DC709F83; Stoyanov–Tolmatz, *New Stieltjes classes involving generalized gamma distributions*, Stat. Probab. Lett. (2004), https://www.sciencedirect.com/science/article/pii/S0167715204001889; A. G. Pakes, *Structure of Stieltjes classes of moment-equivalent probability laws*, J. Math. Anal. Appl. (2007), §5 random scaling of Stieltjes classes, https://www.sciencedirect.com/science/article/pii/S0022247X06002873. See also Gwo Dong Lin 2017 survey https://doi.org/10.1186/s40488-017-0059-2, explicit random scaling of Stieltjes classes and standard Carleman/Hardy results. The gamma perturbation and independent scaling mechanism are classical. The application to the exact Gaussian permanent question is proposed as an explicit direct corollary, not new general methodology or a first-priority assertion. The zero-atom construction is an elementary constructive version of general Stieltjes indeterminacy theory; no novelty claim for existence of extremal representing measures.

Important later related prior: Frederic Koehler and Pui Kuen Leung, *Anticoncentration of the Permanent in Ginibre Ensembles*, arXiv:2607.20329 (July 2026), https://arxiv.org/pdf/2607.20329, establishes the actual permanent anticoncentration conjecture in a stronger real/complex/quaternion result. It is not open here. The paper *Moments of Random Permanents and Hafnians: A Replica Approach*, arXiv:2610.27872 (October 2026), https://arxiv.org/pdf/2610.27872, Eq.(54) computes the fixed-size large moment ratio constant conjectured by Nezami. We do not claim that result or any joint-size moment bound. Direct text searches in these two later primary PDFs found no moment-indeterminacy discussion. Indexed searches of Nezami, Gaussian permanent moment determinacy, Stieltjes classes, aiXiv, WRS, Luminary and AIProofWatch and live repo exact source queries found no exact same source-specific application. This priority screen remains incomplete; no claim of peer review.

## 2. Statement and reduction

Let G be a centered nondegenerate Gaussian vector in R^N and F:R^N→[0,∞) a measurable positively homogeneous function of degree q>0: F(tz)=t^q F(z) for t>0. Suppose F is bounded on the unit sphere and positive on a set of positive spherical measure (equivalently F(G)>0 with positive probability). Then its nonnegative integer moment sequence is Stieltjes determinate if q≤4, and indeterminate if q>4. In the latter regime there is a continuum of distinct absolutely continuous changes of the original probability law (relative to that law, possibly an existing atom at zero), and there is also a moment-equivalent law with strictly *larger* atom at zero than the original.

In particular, for a nonzero homogeneous real or complex-valued polynomial P of degree m on R^N (or polynomial in complex coordinates viewed in real coordinates), the law of |P(G)|^s for s>0 is Stieltjes determinate iff ms≤4. For complex Gaussian k×k matrices, real and imaginary coordinates of independent entries form a real nondegenerate Gaussian vector; the permanent is nonzero homogeneous of degree k as a real-argument complex-valued polynomial. Hence |Perm|² has threshold k≤2, and |Perm| itself threshold k≤4. The original law of |Perm|² has no atom at 0 because a nonzero real polynomial |Perm|² has Lebesgue-null zero set. The same statements apply to determinants, hafnians and other nonzero homogeneous Gaussian polynomial functionals, with their actual degrees. This does not encompass arbitrary inhomogeneous polynomials, non-Gaussian ensembles or moments under a restricted hypothesis that the alternative law must itself be a Gaussian permanent.

Whiten G=LZ where Z standard real normal and L invertible. F∘L still homogeneous and bounded on sphere. Let a=N/2 and b=q/2, then radius squared S=||Z||²/2 has Gamma(a,1) law with density s^{a−1}e^{-s}/Γ(a), and U=Z/||Z|| is independent and uniform on the sphere. So
\[
 X=F(G)=S^bY,\qquad Y=2^b F(LU)\ge0,\quad {\mathbb P}(Y>0)>0,\quad \|Y\|_\infty<\infty.
\tag{1}
\]
In fact the theorem holds for all a,b>0 and any such independent angular multiplier Y, not only Gaussian origin.

## 3. Determinacy b≤2 and explicit continuum for b>2

If M=||Y||∞, the nth moment satisfies m_n≤M^n Γ(a+bn)/Γ(a). Stirling gives m_n^{-1/(2n)}≥c n^{-b/2} for all large n. The Stieltjes Carleman criterion (or Hardy's exponential moment criterion for √X) gives determinacy when b≤2, including equality. Positivity with nonzero probability avoids an unnecessary zero-moment exception; zero variable itself is trivially determinate.

Let b>2 and θ=π/b∈(0,π/2). For ε∈[-1,1] change the Gamma(a,1) density by the bounded factor
\[
 1+\varepsilon\, h(S),\qquad h(s)=\sin(s\tan\theta-a\theta).
\]
Since 1−i tan θ=e^{-iθ}/cos θ has positive real part, the gamma integral gives, for every real r≥0,
\[
 {\mathbb E}[S^{br}h(S)]
 =\frac{\Gamma(a+br)}{\Gamma(a)}
     (\cos\theta)^{a+br}\sin(\pi r).
\tag{2}
\]
This follows by taking the imaginary part after multiplying the gamma integral by e^{-iaθ}; complex powers use the principal branch on the right half-plane. At r=0 it vanishes, so the modified density has integral one; at every nonnegative integer r it vanishes, preserving all moments of S^b. Independence of Y then preserves all nonnegative integer moments of X under the product distribution. At r=1/2 the difference is strictly positive times ε E Y^{1/2}; hence different ε give distinct laws. They are changes of the original measure with Radon–Nikodym derivatives bounded between 1−|ε| and 1+|ε|, obtained by conditional expectation of h(S) given X. In particular, the product distributions are mutually absolutely continuous with the original for |ε|<1. If Y>0 almost surely then all are atom-free; if Y has a zero atom its mass is unchanged in this construction. This is precisely the classical generalized gamma Stieltjes perturbation with independent random scaling, credited above.

For finite-dimensional Gaussian permanent squared, q=2k and b=k, proves the complete sharp threshold. In the actual source, complex entries have unit variance; scaling by their real-coordinate std=1/√2 simply modifies Y and not the threshold. For every fixed Haar unitary dimension and minor, the squared permanent is bounded (polynomial on compact group), hence its moments are determinate by the compact-support moment theorem. This contrast is elementary and is not the Gaussian source question.

## 4. Explicit moment-equivalent larger zero atom

We strengthen the source's information-theoretic limitation: even all integer moments of a nonzero homogeneous Gaussian functional of degree q>4 allow an alternative law with more mass at zero. This is a constructive statement about scalar representing measures, not a claim that the actual Gaussian distribution fails its proven small-ball bound.

Work first with W=S^b. It has strictly positive density
\[
 f(x)=\frac1{b\Gamma(a)}x^{a/b-1}e^{-x^{1/b}},\qquad x>0 .
\]
Fix an integer l≥1 with a/b−1+l≥0. Define the nonzero integrable signed density
\[
 g(x)=x^l f(x)e^{-x^{1/b}}
       \sin(2x^{1/b}\tan\theta-a\theta),\qquad x>0 .
\tag{3}
\]
The same gamma calculation as (2), replacing rate 1 by 2 and including x^l, gives for every integer j≥0:
\[
 \int_0^\infty x^j g(x)\,dx
 =\frac{\Gamma(a+b(l+j))}{\Gamma(a)}
   \left(\frac{\cos\theta}{2}\right)^{a+b(l+j)}
   \sin(\pi(l+j))=0 .
\tag{4}
\]
All absolute moments are finite, and g is nonzero since the sine has nonzero frequency and the weight positive. The damping provides stronger tail decay than f, while l makes g bounded near zero.

For δ>0 set g_δ(x)=1_{x>δ}g(x−δ). Its every nonnegative integer moment vanishes by the finite binomial expansion of (x+δ)^j. There is some δ>0 for which
\[
 J_\delta=\int_\delta^\infty \frac{g_\delta(x)}x\,dx
       =\int_0^\infty\frac{g(y)}{y+\delta}\,dy\ne0.
\tag{5}
\]
Indeed, if the Stieltjes transform of the finite signed measure g(y)dy vanished for all δ>0, uniqueness of the Stieltjes transform would imply g=0. For an elementary verification, write 1/(y+δ)=∫_0^∞ e^{-(y+δ)t}dt and use Fubini (||g||_1 finite). Uniqueness of the Laplace transform first implies the bounded continuous Laplace transform of g vanishes, then uniqueness again implies g=0. It follows there is an admissible δ, and by continuity δ may even be chosen rational.

Also
\[
 |g_\delta(x)|/x\le C_\delta f(x)
\tag{6}
\]
for all x>0 (or a.e.). Below δ left side zero. On bounded x≥δ, f is strictly positive continuous and g shifted is bounded, including the lower endpoint. As x→∞ the ratio is bounded by a polynomial times exp[x^{1/b}−2(x−δ)^{1/b}], tending to zero because (x−δ)^{1/b}/x^{1/b}→1. This proves a finite uniform Cδ.

For 0<η<1/Cδ, define a measure
\[
 \nu_\eta(dx)=
 \left[f(x)-\eta\,{\rm sgn}(J_\delta)\frac{g_\delta(x)}x\right]1_{x>0}dx
 +\eta |J_\delta|\,\delta_0(dx).
\tag{7}
\]
The continuous part is nonnegative by (6), the atomic part positive, and total integral is 1 because continuous perturbation has total −η|Jδ|. For every integer j≥1, the perturbation contributes −η sgn(Jδ)∫x^{j−1}gδ(x)dx=0 by (4) and translation, and the atom contributes zero. Thus (7) has precisely the same nonnegative integer moments as W, with actual mass η|Jδ| at zero.

Now let W' have distribution (7), independent of Y from (1). Then X'=W'Y has all the moments of X, by independence for each positive integer and normalization for zero. Its atom at zero equals P(Y=0)+η|Jδ|P(Y>0), strictly larger than the original P(Y=0). This completes the claimed constructive alternative. In particular, for Gaussian permanent squared with k≥3, X' has positive mass at zero while the *actual* distribution has no such atom. Thus the scalar integer moment sequence alone cannot imply a vanishing small-ball bound in the class of all probability measures on [0,∞). This does not contradict Koehler–Leung's real result, which uses structural features of Gaussian matrix permanents.

Optional general consequence: even adding any fixed finite list of fractional positive-order moments cannot restore uniqueness in the indeterminate regime. Choose distinct rates c_i≥1, more than the number of noninteger moment constraints. The bounded functions h_i(s)=exp[−(c_i−1)s]sin(c_i s tanθ−aθ) have weighted Mellin formula (2) times c_i^{−(a+br)}. Take a nonzero real linear combination annihilating the finitely many extra scalar moments; all integer moments already vanish. Scale to sup norm≤1. The resulting product perturbation is nonzero because its fractional moment difference is a nontrivial finite exponential polynomial in r multiplied by Γ(a+br)(cosθ)^{a+br} sinπr E Y^r /Γ(a). Distinct exponentials are independent (e.g. derivatives at a point yield Vandermonde determinant), and Y positive with positive probability implies E Y^r>0 for r>0. Thus some other noninteger moment differs. This is a statement about finite extra data, not a claim about all negative/fractional moments.

## 5. Scope and relevance

This resolves the precisely formulated 2021 scalar moment-uniqueness question via standard prior moment-problem techniques combined with the permanent's homogeneity. The proof does not evaluate high matrix moments, prove Nezami's uniform moment-growth conjecture, derive the actual distribution, or address computational hardness. The original actual anticoncentration was independently resolved in 2026, credited above. No external peer review, accepted priority, formal verification, or publication claimed.