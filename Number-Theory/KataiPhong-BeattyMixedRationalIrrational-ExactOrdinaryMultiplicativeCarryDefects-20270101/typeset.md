# Exact ordinary multiplicative Beatty rigidity when one slope is rational

Blake Stone — January 1, 2027

## Abstract

We finish the two-function ordinary multiplicative classification in the mixed rational/irrational Beatty case. When the rational slope is \(a/d\) in lowest terms, the function on the irrational row is a pure Archimedean twist and the rational-row function is that same twist times a multiplicative defect depending only on \(\gcd(n,a)\). An exact finite carry criterion describes every such defect and the scalar in the relation, with no pretentiousness assumption. It also gives a finite integer presentation for the complete parameter space and characterizes which rational bases force both functions to be twists. This completes the remaining rational-base finite-defect issue in the earlier irrational-slope theorem. Together with the already proved both-irrational cases, it determines all ordinary two-function absolute-logarithmic Beatty relations when at least one slope is irrational.

## 1. Statement

Let \(\alpha=a/d>0\), where \(a,d\) are relatively prime positive integers, and let \(\beta>0\) be irrational. Let \(f,g:\mathbb N\to\mathbb T\) be ordinary multiplicative functions, meaning \(f(1)=g(1)=1\) and multiplicativity on coprime arguments. Omit finitely many zero-floor indices. Suppose
\[
 \frac{1}{\log X}\sum_{n\le X}\frac{
 |g(\lfloor\beta n\rfloor)-C f(\lfloor\alpha n\rfloor)|}{n}\longrightarrow0 .
 \tag{1}
\]
This forces \(|C|=1\). Write \(e_p=v_p(a)\) for every \(p\mid a\), and let \(i_r=\lfloor ar/d\rfloor\), \(0\le r<d\). In taking gcds put \(\gcd(0,a)=a\).

**Theorem.** Relation (1) holds if and only if there exist \(t\in\mathbb R\) and unit numbers \(z_{p,j}\), one for every \(p\mid a,\ 1\le j\le e_p\), such that, with \(z_{p,0}=1\),
\[
 \begin{split}
 H(n)&=\prod_{p\mid a}z_{p,\min(v_p(n),e_p)},\\
 g(n)&=n^{it},\qquad f(n)=n^{it}H(n),\\
 H(\gcd(i_r,a))&=H(a)\quad(0\le r<d),\\
 C&=(\beta/\alpha)^{it}H(a)^{-1}.
 \end{split}\tag{2}
\]
Empty products equal one, so this includes \(a=1\). Every solution satisfies the pointwise version with the absolute error tending to zero, not just its logarithmic mean.

The criterion is finite, with no dependence on the particular irrational value of \(\beta\) except the common twist ratio. It also shows that if \(f\) is completely multiplicative, then both \(f,g\) are the same pure twist. There is no analogous exclusion of defects merely from complete multiplicativity of the irrational-row function \(g\), which is always completely multiplicative by (2). Swapping the two rows and replacing \(C\) by \(C^{-1}\) gives the opposite mixed-slope orientation.

## 2. Proof

The prior rational-base theorem [1, Theorem (a)] states exactly that under (1), for every positive rational \(\alpha\) and positive irrational \(\beta\), \(g(n)=n^{it}\) identically for some real \(t\), and \(f(m)=m^{it}\) when \((m,a)=1\). It was proved there for ordinary multiplicative functions using Bohr transfer and Klurman's logarithmic gap rigidity. We use its conclusion rather than reprove that analytic theorem.

Put \(F(n)=f(n)n^{-it}\), which is ordinary multiplicative and equals one at every \(n\) relatively prime to \(a\). Since \(\lfloor\beta n\rfloor/\lfloor\alpha n\rfloor\to\beta/\alpha\), divide (1) by the unit \(\lfloor\alpha n\rfloor^{it}\) and use the triangle inequality to conclude
\[
 \frac{1}{\log X}\sum_{n\le X}
 \frac{|F(\lfloor\alpha n\rfloor)-L|}{n}\longrightarrow0,\qquad
 L=(\beta/\alpha)^{it}C^{-1}\in\mathbb T.
 \tag{3}
\]

On \(n=dm+r\) the rational floor equals \(am+i_r\). The summands in (3) are nonnegative, so each fixed residue class separately has vanishing logarithmic mean. Changing variables and using \(dm+r\asymp_d m\) gives
\[
 \frac{1}{\log X}\sum_{1\le m\le X}\frac{|F(am+i_r)-L|}{m}\longrightarrow0
 \quad(0\le r<d).
 \tag{4}
\]
For this deduction the image indices lie within \(n\le dX+d\), and \(\log(dX+d)/\log X\to1\). Omitting \(m=0\) has no effect.

Because \(F\) is one at all primes outside \(a\), it is exactly a product of its finitely many prime-power factors:
\[
 F(n)=\prod_{p\mid a}F(p^{v_p(n)}).
\]
Using the branch \(r=0\) in (4), fix an arbitrary tuple \(k_p\ge e_p\) of finite valuations, one for each \(p\mid a\). There is a positive-density arithmetic congruence set of \(m\) on which \(v_p(am)=k_p\) for all such primes. Indeed the conditions \(v_p(m)=k_p-e_p\) specify nonempty residue sets modulo \(p^{k_p-e_p+1}\), and CRT combines them. The natural density is the product of the positive local fractions, and the logarithmic density is the same by partial summation. On this set the error in (4) with \(r=0\) is the constant
\[
 \left|\prod_{p\mid a}F(p^{k_p})-L\right|.
\]
Because its average is zero, this constant must vanish for **every** tuple, with each tuple separately fixed before the limit.

Taking first \(k_p=e_p\) for all \(p\) gives \(F(a)=L\). Then varying only one \(k_p\) and dividing by the other nonzero factors gives
\[
 F(p^k)=F(p^{e_p})\quad\text{for all }k\ge e_p.
 \tag{5}
\]
This also covers the single-prime case by an empty product; if \(a=1\), already \(F(n)=1\) for all \(n\) and \(L=1\). Thus \(F(n)=H(n)\) with the form in (2), taking \(z_{p,j}=F(p^j)\). In particular it is periodic of period dividing \(a\).

For each branch \(r\), the value \(H(am+i_r)\) is exactly \(H(\gcd(i_r,a))\). Equation (4) consequently becomes the assertion that the constant error \(|H(\gcd(i_r,a))-L|\) is zero. Since \(L=H(a)\), this proves every claimed constraint and the specified scalar \(C\).

Conversely, start with arbitrary parameters satisfying (2). The function \(H\) is ordinary multiplicative because for coprime integers no prime divides both; \(n^{it}\) is completely multiplicative. The rational row has \(H(\lfloor\alpha n\rfloor)=H(a)\) for every positive-floor index by its exact carry branch. Hence the difference in (1) has modulus
\[
 \left|(\lfloor\beta n\rfloor/\lfloor\alpha n\rfloor)^{it}
              -(\beta/\alpha)^{it}\right|,
\]
which tends to zero. This implies (1). Thus the classification is exact.

If \(f\) is completely multiplicative then so is \(F\). In (5), compare \(k=e_p\) and \(k=e_p+1\): the nonzero equal powers \(F(p)^{e_p}=F(p)^{e_p+1}\) imply \(F(p)=1\). All powers then equal one, and \(H\equiv1\). This proves the extra complete-multiplicative assertion.

## 3. Exact parameter space and examples

The finite test in (2) determines the entire space of defects even when it has nontrivial torsion. Put \(s=\sum_{p\mid a}e_p\). For a divisor \(b\mid a\), define \(u(b)\in\mathbb Z^s\) with coordinate \((p,j)\) equal to \(1_{\{v_p(b)=j\}}\), \(1\le j\le e_p\). (At a prime of valuation zero all that prime's coordinates are zero.) Let \(\Gamma_{a,d}\) be the integer subgroup generated by the \(d\) rows
\[
 u(\gcd(i_r,a))-u(a)\quad(0\le r<d).
 \tag{6}
\]
Writing \(z^w=\prod_{p,j}z_{p,j}^{w_{p,j}}\), the carry conditions are precisely \(z^w=1\) for every \(w\in\Gamma_{a,d}\). Therefore the defect parameter group is
\[
 \operatorname{Hom}(\mathbb Z^s/\Gamma_{a,d},\mathbb T).
\]
This gives explicit finite integer relations, so the free torus dimension and finite cyclic components follow by Smith normal form. The base forces pure twists for every pair of functions in (1) exactly when \(\Gamma_{a,d}=\mathbb Z^s\), since characters of finitely generated abelian groups separate points. This is an exact criterion, not a polynomial-bit claim in a binary denominator.

If \(0<\alpha\le1\), the rational floor sequence attains every positive integer: its increments are zero or one and it tends to infinity. Hence the periodic \(H\) is constant on every positive integer by the carry conditions, giving \(H\equiv1\). This also follows directly from the available gcd residues.

For integer base \(\alpha=a\ge2\), \(d=1\) and the only carry is zero. Thus \(\Gamma_{a,1}=0\); all the \(z_{p,j}\)'s are free. The irrational-row function is still a pure twist, but the rational-row function can have arbitrary finite \(a\)-divisor defects and a correspondingly changed scalar.

A noninteger example is \(\alpha=9/2\) with arbitrary irrational \(\beta>0\). Here \(i_0=0,i_1=4\), so choose \(z_{3,1}=-1,z_{3,2}=1\). Then \(H(n)=-1\) exactly when \(v_3(n)=1\), otherwise \(1\). The rational floor is \(9m\) at even indices and \(9m+4\) at odd indices, so \(H\) equals one along its entire rational row. The function is ordinary multiplicative and not completely multiplicative, and \(C=(\beta/\alpha)^{it}\). This illustrates why the two-function rational-base ordinary statement needs an actual defect classification rather than a pure-twist conclusion in every base.

## 4. Relation to the complete at-least-one-irrational result and sources

The source Kátai–Phong 2015 Conjectures 1 and 2 are at-least-one-irrational statements about rational quotient groups and complete additive functions; they were resolved in [2]. Kátai's 2023 Conjecture 7 has irrational-ratio scope, with literal disk/signed-log ambiguities addressed in [1,3]. None of those already resolved same-function or complete-multiplicative statements is claimed newly here. Our result fills the two-function ordinary rational-base exceptional-prime issue left by [1, Theorem (a)]. With both irrational slopes, [3] gives rational-affine finite defects and [4] gives pure twists for rational ratio; [1] gives the independent case. Hence all at-least-one-irrational ordinary two-function cases are classified. The distinct both-rational problem is not addressed by the present paper.

[1] B. Stone, *Beatty rigidity for arbitrary irrational slopes over a rational base and independent slopes*, Theorem (a), January 1, 2027. https://github.com/blakestone-x/math/tree/2bb1bddf6b90e76c65f569c5191a65d9f16e8638/Number-Theory/KataiPhong-BeattyRigidity-AllIrrationalRationalBase-IndependentSlopes-20270101 .

[2] B. Stone, *Beatty rigidity at rational ratios and the complete 2015 Kátai–Phong group and additive conjectures*, January 1, 2027. https://github.com/blakestone-x/math/tree/1a29c204e072833b15beccc95a045f7a0c44fca3/Number-Theory/KataiPhong-BeattyRationalRatio-Complete2015GroupAndAdditiveConjectures-20270101 .

[3] B. Stone, *The complete rational-affine-dependent Beatty rigidity theorem*, January 1, 2027. https://github.com/blakestone-x/math/tree/1a29c204e072833b15beccc95a045f7a0c44fca3/Number-Theory/KataiPhong-BeattyRigidity-AllRationalAffineDependence-FullCorrectedIrrationalRatioConjecture-20270101 .

[4] B. Stone, *Ordinary multiplicative rigidity for two irrational Beatty slopes of rational ratio*, January 1, 2027. https://github.com/blakestone-x/math/tree/03e5dd125d6358dc631a210a9f677a201aab6fae/Number-Theory/KataiPhong-BeattyRationalRatio-OrdinaryMultiplicative-ExactBlockRigidity-20270101 .

Primary original sources: I. Kátai and B. M. Phong, *Some unsolved problems on arithmetical functions*, Annales Univ. Sci. Budapest., Sect. Comp. 44 (2015), 233–235, https://ac.inf.elte.hu/Vol_044_2015/233_44.pdf ; I. Kátai, *Some old and new problems on arithmetical functions*, same journal 55 (2023), 133–150, §9 Conj7, DOI10.71352/ac.55.133, https://ac.inf.elte.hu/Vol_055_2023/doi/133_55.pdf . The earlier complete square-root-two theorem appeared in Kátai–Phong, Notes Number Theory Discrete Mathematics 29(2) (2023), 348–353, DOI10.7546/nntdm.2023.29.2.348-353. The analytic inputs to [1] (Frantzikinakis–Host, Klurman, and adjacent Teräväinen–Walker Bohr correlations) are credited in that manuscript. This short paper adds only the exact rational carry/prime-power classification; it does not claim a new general pretentiousness or correlation theorem.

Current targeted searches for the two-function mixed-base ordinary rigidity and rational carry defect found the previous source [1], classical square-root-two results, and the adjacent independent-slope work of Goel (Hexagon 2612.03286v3) without the exact finite-defect statement. The Dubickas 2024 broader rational quotient subgroup conjecture and its separate both-rational classification concern a different setting. Independent mathematical audit requested.
