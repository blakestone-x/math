# Hall–Lang uniform integral-point heights from the moving-binary-forms theorem

Blake Stone — January 1, 2027. Conditional historical consequence of OpenAI mathematical family 383.

## Abstract

The Hall–Lang conjecture asks for a polynomial bound on the \(x\)-coordinate of every integral point on a nonsingular integral Weierstrass equation, uniformly in its coefficients. We derive it from the stated moving-binary-forms theorem in OpenAI's December 11, 2026 preprint *The abc conjecture*, with a short primitive-quartic argument. More generally we obtain uniform linear logarithmic height bounds, including all solutions and no exceptional curves, for S-integral superelliptic equations of fixed degrees over number fields of bounded degree whenever the truncated-height exponent dominates the perfect-power contribution. The Hall–Lang implication to finite-index arboreal Galois representations proved by Hindes is an illustrative established downstream consequence; we credit it and the older abc-based finite-index implication, not claim a new arboreal theorem. This note uses the reported moving-form statement conditionally and does not independently verify the originating result.

## 1. Historical conjecture and exact hypothesis

The weak Hall conjecture concerns the Mordell equation \(y^2=x^3+D\). Lang's extension to general nonsingular elliptic curves asserts the existence of absolute \(C,\kappa>0\) such that for every \(A,B\in\mathbb Z\) with \(4A^3+27B^2\ne0\) and every \((x,y)\in\mathbb Z^2\) on
\[
y^2=x^3+Ax+B,
\]
\[
 |x|\le C\max(1,|A|,|B|)^\kappa.
 \tag{1}
\]
This is the Hall–Lang conjecture, as stated in J. H. Silverman, *The Arithmetic of Elliptic Curves*, Chapter IX, §7, and explicitly in W. Hindes, *The arithmetic of curves defined by iteration*, Acta Arithmetica 169 (2015), 1–27, [arXiv:1305.0222](https://arxiv.org/abs/1305.0222), actual Conjecture 3.3 (p. 14 of arXiv v3). It is an upper bound on integral-point height, not the different Lang conjecture giving a lower bound on canonical height of non-torsion points, or the conjecture bounding the number of integral points. The latter notions have separate antecedents and are not substitutes for (1). We do not assert the sharp exponent proposed by Stark in the stronger Hall–Lang–Stark formulation.

Our only originating mathematical input is the reported Theorem B, *Moving binary forms*, in OpenAI, *The abc conjecture*, December 11, 2026, [primary manuscript](https://github.com/openai/math/tree/main/preprints/The-abc-conjecture-December-11-2026), actual [source statement and normalization](https://github.com/openai/math/blob/main/preprints/The-abc-conjecture-December-11-2026/build/main.tex#L163-L188). Fix a positive integer \(D\), an integer \(R\ge3\), and \(\eta>0\). For every number field \(K\) of degree at most \(D\), every squarefree binary form \(F\) of degree \(R\) over \(K\), and \(P\in\mathbb P^1(K)\) outside its zero divisor, the statement gives
\[
(R-2-\eta)h(P)
 \le N_K^{(1)}(F,P)+C_{D,R,\eta}(1+h(F)+\delta_K).
\tag{2}
\]
Here \(h\) is absolute logarithmic projective height, \(h(F)\) is the projective height of its coefficient vector, \(\delta_K=\log|\operatorname{Disc} K|/[K:\mathbb Q]\), and \(N_K^{(1)}\) counts each finite prime at which the separately primitive reductions of \(F\) and \(P\) meet, once with weight \(\log N\mathfrak{p}/[K:\mathbb Q]\). Crucially the constant is uniform in the coefficients and in \(K\) subject to the listed degree bound. This is a stronger input than classical integer abc with any fixed coefficient-dependent constant.

## 2. Uniform theorem for moving superelliptic equations

Let \(K\) be a number field of degree at most \(D\), \(S\) a finite set of its finite primes (archimedean places are tacitly permitted in the usual S-integral convention), and define
\[
 h_S=\frac1{[K:\mathbb Q]}\sum_{\mathfrak{p}\in S}\log N\mathfrak{p} .
\]
Fix integers \(r\ge2\), \(m\ge2\) for which
\[
 g=r-1-\frac rm>0.
 \tag{3}
\]
Let \(f(T)=a_rT^r+\cdots+a_0\in\mathcal O_{K,S}[T]\) be squarefree of degree \(r\), \(a_r\ne0\), and put
\[
 H_f=h(1:a_0:\cdots:a_r).
\]
The affine coefficient height is intentional: it controls the scale of \(f\), unlike the projective height of the coefficient vector alone.

**Theorem.** Conditional on (2) in degree \(R=r+1\), there exists a constant \(A_{D,r,m}\), independent of \(K,S,f,x,y\), such that any solution
\[
 x,y\in\mathcal O_{K,S},\qquad y^m=f(x)
 \tag{4}
\]
satisfies
\[
 h(x)+h(y)\le A_{D,r,m}(1+H_f+\delta_K+h_S).
 \tag{5}
\]
All solutions are included, including roots with \(y=0\). In fact \(x\in\mathcal O_{K,S}\) and \(y\in K\) satisfying (4) automatically force \(y\in\mathcal O_{K,S}\), since \(m v_{\mathfrak{p}}(y)=v_{\mathfrak{p}}(f(x))\ge0\) outside \(S\).

This includes every \(r\ge3,m=2\), and every \(r\ge2,m\ge3\) satisfying (3), and in particular all cubics. It does not cover (3) equal to zero or negative, such as quadratic Pell-type equations.

### Proof

Write \(d_K=[K:\mathbb Q]\). Suppose first \(y\ne0\), so \(f(x)\ne0\). Set
\[
 F(X,Y)=Y\sum_{j=0}^{r}a_j X^jY^{r-j}.
\]
Since \(f\) is squarefree and \(a_r\ne0\), its homogenization has \(r\) distinct finite projective roots and no root at infinity. Multiplication by \(Y\) adds exactly one distinct root at infinity. Thus \(F\) is squarefree of degree \(r+1\). At the point \(P=(x:1)\) we have \(F(P)=f(x)=y^m\ne0\), and \(h(P)=h(x)\). The projective coefficient height of \(F\) is at most \(H_f\), since its nonzero coefficients are precisely those of \(f\).

We next bound its truncated prime count. For a finite prime \(\mathfrak{p}\notin S\), the point \((x:1)\) is already integral and primitive locally. All coefficients of \(f\) are integral locally. Write \(u=\min_{a_j\ne0} v_{\mathfrak{p}}(a_j)\ge0\). To make the form primitive separately one scales by an element of valuation \(-u\). Thus contact with the reduced divisor at this prime means
\[
v_{\mathfrak{p}}(f(x))-u>0.
\]
In particular \(m v_{\mathfrak{p}}(y)=v_{\mathfrak{p}}(f(x))>0\), so the integral valuation \(v_{\mathfrak{p}}(y)\) is at least one. This argument does not require the coefficients to be globally primitive and introduces no erroneous contribution from their common content. At each prime in \(S\) we simply bound the contribution by its full single weight. Hence
\[
N_K^{(1)}(F,P)\le h_S+
 \frac1{d_K}\sum_{\substack{\mathfrak{p}\text{ finite}\\v_{\mathfrak{p}}(y)>0}}
 v_{\mathfrak{p}}(y)\log N\mathfrak{p}
 \le h_S+h(y).
 \tag{6}
\]
For the last inequality, the sum is the nonarchimedean part of \(h(y^{-1})\), which equals \(h(y)\) by the product formula. This remains true when \(y\) is not an ordinary algebraic integer.

The standard polynomial evaluation inequality for absolute logarithmic heights is
\[
 m h(y)=h(y^m)=h(f(x))
 \le r h(x)+H_f+\log(r+1).
 \tag{7}
\]
Indeed at an archimedean place the modulus of the polynomial sum is at most \((r+1)\max(1,|a_0|,\ldots,|a_r|)\max(1,|x|)^r\), and at each nonarchimedean place the identical bound holds without the factor \(r+1\) by the ultrametric inequality. Summing with normalized local weights gives (7).

Apply (2) with \(R=r+1\) and \(\eta=g/2>0\), and combine (6)–(7):
\[
\begin{aligned}
(r-1-\eta)h(x)
&\le h(y)+h_S+C_{D,r+1,\eta}(1+H_f+\delta_K),\\
(g-\eta)h(x)
&\le \frac{H_f+\log(r+1)}m+h_S+
C_{D,r+1,\eta}(1+H_f+\delta_K).
\end{aligned}
\tag{8}
\]
Since \(g-\eta=g/2>0\), this is the bound for \(h(x)\), uniformly over the listed data. The bound for \(h(y)\) follows again from (7).

If \(y=0\), then \(f(x)=0\). At a nonarchimedean place with \(|x|>1\), the root equation implies
\[
|x|\le \max(1,\max_{j<r}|a_j/a_r|),
\]
since otherwise the leading monomial would strictly dominate the others. At an archimedean place it implies the same bound times \(r\) (or times \(r+1\)). Summing local bounds gives
\[
h(x)\le h(1:a_0/a_r:\cdots:a_{r-1}/a_r)+\log(r+1)
=h(a_0:\cdots:a_r)+\log(r+1)\le H_f+\log(r+1).
\]
The equality is projective invariance under scaling by \(1/a_r\). Together with \(h(0)=0\), this covers the point excluded from the use of (2). The proof of (5) is complete.

## 3. Hall–Lang, including general integral Weierstrass models

Take \(K=\mathbb Q\), \(S=\varnothing\), \(r=3,m=2\), so \(g=1/2\). For \(f(T)=T^3+AT+B\) squarefree we have
\[
H_f=\log\max(1,|A|,|B|),\qquad \delta_{\mathbb Q}=0.
\]
Theorem (5) gives \(h(x)\le A_0(1+\log\max(1,|A|,|B|))\). Since \(x\) is an integer, \(h(x)=\log\max(1,|x|)\). Exponentiating proves (1) with absolute constants \(C=e^{A_0}\) and \(\kappa=A_0\), after enlarging them if necessary.

The argument also gives a uniform bound for arbitrary integral Weierstrass equations
\[
 y^2+a_1xy+a_3y=x^3+a_2x^2+a_4x+a_6,
 \qquad \Delta_E\ne0,
 \tag{9}
\]
over \(K\) with \(a_i,x,y\in\mathcal O_{K,S}\). Completing the square algebraically without any division gives
\[
 (2y+a_1x+a_3)^2=4x^3+b_2x^2+2b_4x+b_6,
 \quad b_2=a_1^2+4a_2,\quad b_4=2a_4+a_1a_3,\quad
 b_6=a_3^2+4a_6.
\tag{10}
\]
The cubic on the right is squarefree if \(\Delta_E\ne0\), by the usual nonsingularity criterion in characteristic zero (equivalently its square model under the invertible change by the factor 2 over \(K\) is nonsingular). Its affine coefficient height is at most
\[
2h(1:a_1:a_2:a_3:a_4:a_6)+O(1),
\]
since each coefficient has total degree at most two with fixed integral constants, and the bound follows placewise as in (7). Apply (5) to \(Y'=2y+a_1x+a_3\) and \(x\). The height bound for \(y\) itself follows from \(y=(Y'-a_1x-a_3)/2\), using the elementary height bounds for sums, products and rational constants. Thus for all such models and points,
\[
 h(x)+h(y)\ll_D
 1+h(1:a_1:a_2:a_3:a_4:a_6)+\delta_K+h_S
 \tag{11}
\]
with a uniform constant for bounded field degree. No minimality restriction on the displayed model is necessary. In particular (11) specializes to the entire ordinary Hall–Lang conjecture, not merely a family of special twists or at most finitely many exceptional curves.

## 4. Classical and recent attribution

Vojta already connected his conjecture with the stronger Hall–Lang–Stark problem: P. Vojta, *Diophantine Approximations and Value Distribution Theory*, Lecture Notes in Mathematics 1239 (Springer, 1987), Chapter 5 §5, Example 5.5.5 and Conjecture 5.5.5.1, discusses a stronger exponent of Stark and a derivation from the General Conjecture modulo exceptional curves. The present result is not a claim to be the first conditional connection of a Vojta-type height principle to Hall–Lang. We give the direct moving-binary-form specialization with a weaker unspecified polynomial exponent, but no exceptional solution locus and with the precise S-integral, bounded-field-degree and superelliptic generalization (5). Classical weak Hall on Mordell curves is already a consequence of ordinary abc and is not presented as new. The general Hall–Lang coefficient-uniform conclusion here depends on the stronger moving-form premise (2).

For a concrete established downstream implication, Hindes's actual Theorem 1.2(i), *The arithmetic of curves defined by iteration* (Acta Arithmetica 169, 2015), proves that Hall–Lang implies finite index of the arboreal Galois image for \(f(X)=X^2+c\), \(c\in\mathbb Z\), provided \(c\ne-2\) and \(-c\) is not a square. Then our conditional Hall–Lang conclusion also supplies the premise of that theorem, under exactly these hypotheses. The same finite-index result was already deduced from ordinary abc by Hindes and independently Gratton–Nguyen–Tucker (see the paragraph following Theorem 1.2 in the actual source). Accordingly no first arboreal finite-index consequence or new full classification of dynamical Galois groups is claimed.

Recent uniform-height and Vojta-type releases in December 2026, including the separate Alpöge–Anonymous–Claude program and OpenAI's *Vojta's conjecture and strong Bombieri–Lang*, are closely related to the original conditional framework; we do not claim separation or independence of the foundations. Our exact new route is through the stated single theorem on moving binary forms over bounded-degree fields and elementary height estimates (6)–(8). The larger elementary constant in (5) and (11) is not a sharp Hall–Lang–Stark exponent, and no numerical constant is asserted without tracking the original theorem's constants.

All consequences are conditional on the reported OpenAI moving-form theorem; independent machine-checking of a different classical abc statement does not verify the moving-form result. The theorem is used as a stated premise, not independently proved here.
