# When is the ordinary logarithmic Sobolev constant half the gap? Complete three-state reflection-symmetric classification and the uniform triangle

In 2008 Chen, Liu and Saloff-Coste asked in Question Q3 for a characterization of three-state ergodic chains with \(\alpha=\lambda/2\) [1, p. 242]. Their substantial partial results determined several one-parameter three-stick families, including a sharp transition at \(p=3/4\) in Theorem 4.3; the general classification was left open. We give a complete classification for every reflection-symmetric reversible three-state chain, including arbitrary positive direct endpoint interaction and both possible eigenvalue orderings. As a consequence we classify every reversible uniform-stationary three-state chain, without assuming reflection symmetry. The two orderings give quite different answers: a completely explicit algebraic/logarithmic threshold in one, and a unique one-variable transcendental threshold in the other.

We do not claim a complete answer to Q3 for all nonuniform, non-reflection-symmetric reversible chains. The classical upper bound and cubic obstruction, the exact two-state formula, the compact variational setup, and the fourth-order perturbation method already illustrated in [1] are explicitly credited. What is new here is the extension from the studied paths to a complete reflection-symmetric all-rate classification, its proof at the matching threshold, and the consequent full uniform-stationary classification.

## 1. Statement

We work with a continuous-time reversible chain with positive stationary probabilities \(\pi\) on three points, generator \(-L\), and Dirichlet form
\[
 {\cal E}(f)=\langle f,Lf\rangle_\pi=
       \frac12\sum_{i,j}\pi_i q_{ij}(f_i-f_j)^2,
\]
where \(q_{ij}\ge0\) for \(i\ne j\) are transition rates, \(\pi_iq_{ij}=\pi_jq_{ji}\), and the graph is connected. The same conclusion applies to \(L=I-K\) for a reversible ergodic stochastic matrix \(K\); no absolute-value gap or periodicity convention is used. All logarithms are natural. Define
\[
 \lambda=\min_{\pi(f)=0,\ \|f\|_2=1}{\cal E}(f),\qquad
 \alpha=\inf_{\operatorname{Ent}_\pi(f^2)>0}
                  \frac{{\cal E}(f)}{\operatorname{Ent}_\pi(f^2)},\quad
 \operatorname{Ent}_\pi(f^2)=\pi(f^2\log f^2)-\pi(f^2)\log\pi(f^2).
\]
Both constants scale by the same factor under a common scaling of rates.

A reflection-symmetric irreducible reversible three-state chain has, after labeling the endpoints \(1,3\) and middle \(2\), stationary law and rates
\[
 \pi=\left(\frac{p}{2(1+p)},\frac1{1+p},
                         \frac{p}{2(1+p)}\right),\quad p>0,\qquad
 q_{12}=q_{32}=x>0,\quad
 q_{21}=q_{23}=px/2,\quad q_{13}=q_{31}=y\ge0.
 \tag{1}
\]
This includes every connected chain invariant under exchanging two vertices, with its necessarily invariant stationary law. The nonzero eigenvalues and normalized real eigenfunctions are
\[
 \begin{array}{c|c}
 \lambda_a=x+2y & u=\sqrt{(1+p)/p}\,(1,0,-1)\\
 \lambda_s=(1+p)x & v=(1,-p,1)/\sqrt p .
 \end{array} \tag{2}
\]
Here \(a\) labels antisymmetric and \(s\) symmetric. They are orthonormal in \(L^2(\pi)\), with zero mean, as direct substitution verifies.

For \(p>0\) set
\[
 B(p)=\begin{cases}
 \dfrac{(p+1)\log p}{2(p-1)},&p\ne1,\\
 1,&p=1,
 \end{cases}
 \qquad T_*(p)=\max\left\{1+\frac3{4p+1}, B(p)\right\}.
 \tag{3}
\]

**Theorem 1 (complete reflection-symmetric classification).**
   
* If \(\lambda_a\le\lambda_s\), write \(T=\lambda_s/\lambda_a\in[1,1+p]\). Then
\[
 \boxed{\quad\alpha=\lambda/2 \ \Longleftrightarrow\ T\ge T_*(p).\quad} \tag{4}
\]
For \(T<T_*(p)\) there is strict inequality. If the right hand region is empty within the allowed rates, every chain there has strict inequality.

* If \(\lambda_s<\lambda_a\) and \(p\ne1\), then \(\alpha<\lambda/2\).

* If \(\lambda_s<\lambda_a\) and \(p=1\), write \(K=\lambda_a/\lambda_s>1\). There is a unique universal constant \(K_*\in(1,3/2]\) such that
\[
 \boxed{\quad\alpha=\lambda/2\ \Longleftrightarrow\ K\ge K_*.\quad} \tag{5}
\]
The following exact one-variable characterization specifies this constant. For \(0<s<s_{\max}\) put
\[
 A(s)=\frac{2e^s-(1+s)^2-1}{(1+s)^2},\quad
 z(s)=\operatorname{arctanh}\sqrt{A(s)},\quad
 r(z)=\frac{2z}{\sinh(2z)},\quad
 \ell(z)=1-z\coth z+\log\cosh z.
 \tag{6}
\]
Here \(s_{\max}\) is the unique positive solution of \(A(s)=1\). There is exactly one zero \(s_*\) in this interval of
\[
 F(s)=r(z(s))-1+\ell(z(s))
              +\frac12\left(\frac{s}{1+s}+s\right)-\log(1+s).
 \tag{7}
\]
Then
\[
 K_* =r(z(s_*))+\frac{s_*}{2(1+s_*)}. \tag{8}
\]
This is a unique-root characterization by elementary functions, not an optimization over three-state functions. The exact rational interval certificate in §4.4 gives \(1.1438023403<s_*<1.1438023404\) and \(1.1647823975<K_*<1.1647823979\). At the threshold there is a positive nonconstant minimizer as well as the usual constant perturbation limit.

**Corollary 2 (every uniform-stationary three-state chain).** Suppose the stationary law is uniform and arbitrary symmetric edge rates \(q_{12},q_{23},q_{13}\ge0\) give a connected graph. Then \(\alpha=\lambda/2\) if and only if, after relabeling vertices, the three rates are
\[
 q_{12}=q_{23}=x>0,\qquad q_{13}=y,\qquad
                    0\le y\le 5x/8. \tag{9}
\]
Thus a fully uniform chain must have reflection symmetry to attain equality, and there is an exact sharp ratio of its two kinds of conductances. No symmetry assumption is made in this corollary.

For comparison with [1], the family there called Theorem 4.3 has \(x=1,\ y=0,\ 0<p\le1\); thus \(T=1+p\). The necessary quartic inequality in (3) reduces exactly to \(p\ge3/4\), and the two-point constraint holds there, recovering its known equality regime. Theorem 4.1 is another previously proven special family. We explicitly show these correspondences after the proof.

## 2. Preliminaries

We will use the classical first-eigenfunction perturbation observation of Rothaus, stated in [1, Theorem 1.1]. If \(u\) is a bounded first eigenfunction of zero mean, the positive test \(f=1+\epsilon u\) has
\(\operatorname{Ent}_\pi(f^2)=2\epsilon^2\pi(u^2)+O(\epsilon^3)\), and energy \(\epsilon^2\lambda\pi(u^2)\). Hence \(\alpha\le\lambda/2\). Moreover, if \(\pi(u^3)\ne0\), the cubic term proves strict inequality by choosing the sign of \(\epsilon\). For completeness the expansion used throughout this paper is, with \(\pi(g)=0\) and sufficiently small \(\|g\|_\infty\),
\[
 \operatorname{Ent}_\pi((1+g)^2)
 =2\pi(g^2)+\frac23\pi(g^3)-\frac16\pi(g^4)
                     -\frac12\pi(g^2)^2+O(\|g\|_\infty^5).
 \tag{10}
\]
It follows by expanding \((1+g)^2\log(1+g)^2\) and subtracting
\((1+\pi(g^2))\log(1+\pi(g^2))\), and is the same classical expansion as [1, Lemma 4.4]. In particular the cubic obstruction is not new.

The exact two-state LSI for the two masses \(p/(1+p)\) and \(1/(1+p)\), with gap one, is (see [1, Corollary 2.4], and its references)
\[
 \alpha_{\rm bin}(p)=
 \begin{cases}
 \dfrac{p-1}{(p+1)\log p}, &p\ne1,\\
 1/2,&p=1.
 \end{cases} \tag{11}
\]
Thus \(B(p)=1/(2\alpha_{\rm bin}(p))\). For \(p=1\) its inequality is strict on all nonconstant nonnegative tests. Here is an elementary proof of this strictness. By scaling a nonzero nonnegative vector can be written \((1+s,1-s)\), \(0\le s\le1\). Its balanced entropy \(H(s)\) has \(H(0)=H'(0)=0\) and, for \(0<s<1\),
\[
 H''(s)=4+2\log\frac{1-s^2}{1+s^2}-\frac{4s^2}{1+s^2}<4.
\]
Hence \(H(s)<2s^2\) for \(s>0\), also at the endpoint by continuity and integration of the strict inequality on subintervals. This is the strict balanced binary inequality.

We also recall the finite-state minimizer fact needed to justify our critical point equations. For every connected positive-stationary finite chain, if \(\alpha<\lambda/2\), then a nonconstant positive minimizer exists. Indeed, energy and entropy are homogeneous of degree two, so consider the compact unit \(L^2\) sphere. The graph-energy contraction under absolute value permits minimizing on nonnegative vectors; the only nonnegative zero-entropy normalized vector is the constant one. A sequence approaching this constant has limiting lower ratio at least \(\lambda/2\), by (10), after separating its mean from the perturbation. Thus a strict smaller infimum is attained on a nonconstant nonnegative vector. Its entropy is nonzero. If an entry is zero, at least one such zero has a positive-rate neighbor of positive value, by connectedness. The directional derivative of \({\cal E}(f)-\alpha\operatorname{Ent}(f^2)\) when increasing that entry from zero is \(2\pi_i(Lf)_i<0\), because the entropy derivative in a zero entry is zero (also for its normalization term). This contradicts the global minimum zero. Hence the minimizing vector is strictly positive.

For any positive normalized minimizer of ratio \(\beta\), including a positive nonconstant equality witness when the infimum is exactly \(\lambda/2\), the global homogeneous deficit has zero gradient. Its Euler equation with \(\pi(f^2)=1\) is
\[
                  L f=2\beta f\log f. \tag{12}
\]
The derivative can be taken in all real directions since \(f>0\); no normalization multiplier is necessary because the homogeneous deficit is nonnegative and zero at the witness. Conversely, a positive normalized solution of (12) satisfies \({\cal E}(f)=\beta\operatorname{Ent}(f^2)\) by pairing with \(f\). This direct critical-point formulation follows [1, §2].

## 3. Antisymmetric first eigenfunction

Normalize \(\lambda_a=1\) and \(\lambda_s=T\ge1\). Then (1) has \(x=T/(1+p)\in(0,1]\), and the symmetric subspace \(\{(a,b,a)\}\) is a two-point chain of masses \(p/(1+p)\), \(1/(1+p)\) and gap \(T\). By (11),
\[
             \alpha\le T\alpha_{\rm bin}(p). \tag{13}
\]
Consequently equality \(\alpha=1/2\) requires \(T\ge B(p)\).

### 3.1. The other necessary threshold

The antisymmetric function \(u\) in (2) has
\[
 \pi(u^3)=0,\quad \pi(u^2)=1,\quad
 \pi(u^4)=(p+1)/p,\quad \pi(u^2v)=1/\sqrt p .
 \tag{14}
\]
These follow by substituting the three entries and probabilities into the sums. For \(T>1\) use \(g=\epsilon u+\epsilon^2 d v\) in (10) and compare with
\({\cal E}(1+g)=\epsilon^2+T\epsilon^4 d^2\).
The coefficient of \(\epsilon^4\) in \({\cal E}(1+g)-\operatorname{Ent}((1+g)^2)/2\) is
\[
 (T-1)d^2-\frac{d}{\sqrt p}
       +\frac{p+1}{12p}+\frac14.
\]
It is minimized at \(d=[2\sqrt p(T-1)]^{-1}\), with minimum
\[
              \frac{4p+1}{12p}-\frac1{4p(T-1)}. \tag{15}
\]
If \(T-1<3/(4p+1)\), this is negative and all lower-order coefficients vanish, so a sufficiently small nonzero \(\epsilon\) gives strict inequality. At \(T=1\) the whole zero-mean plane is first eigenspace. Some \(u+\eta v\) has nonzero third moment, since \(\pi(u^2v)\ne0\) is the linear coefficient of \(\pi((u+\eta v)^3)/3\) at zero. The standard cubic obstruction gives strict inequality there too. This establishes the necessary first threshold in (3). In contrast, the sufficiency at this precise optimized fourth-order threshold will use a global scalar inequality.

### 3.2. A useful hyperbolic inequality

For \(z>0\) use \(r,\ell\) as in (6). Then
\[
 0<r(z)<1,\qquad \ell(z)>\frac{1-r(z)}4. \tag{16}
\]
The first statement is \(\sinh(2z)>2z\). To prove the second, differentiate \(4\ell-(1-r)=4\ell-1+r\):
\[
 (4\ell-1+r)'(z)
   =\frac{z(2+\cosh2z)-(3/2)\sinh2z}{\sinh^2z\cosh^2z}.
\]
The numerator vanishes at zero and has derivative
\(4\sinh z\,(z\cosh z-\sinh z)>0\) for \(z>0\); positivity of the last parenthesis follows by differentiating it and using its zero initial value. The expression \(4\ell-1+r\) tends to zero at \(z=0\) by the elementary Taylor expansions of the hyperbolic functions. Integrating the strictly positive derivative proves (16).

### 3.3. Global exclusion of an unequal-endpoint minimizer

Suppose both conditions in (3) hold but \(\alpha<1/2\). By §2 choose a positive nonconstant minimizer with entries \(a,b,c\) and unit norm, and put \(h=2\alpha\in(0,1)\). We will exclude the stricter range \(h\in(0,1]\) for unequal endpoints. The first and third Euler equations (12) are
\[
 h a\log a=x(a-b)+y(a-c),\qquad
 h c\log c=x(c-b)+y(c-a).
 \tag{17}
\]
Here \(x+2y=1\). The middle equation is
\[
 h b\log b=px(b-(a+c)/2). \tag{18}
\]
If \(a=c\), the exact symmetric two-state inequality (13) in this subspace would give ratio at least \(1/2\), contradicting the strict assumption. We may therefore swap the endpoints to assume \(a>c>0\). Define
\[
 z=\tfrac12\log(a/c)>0,\quad m=(a+c)/2,\quad
 q=b/m .
\]
Then \(a=m(1+\tanh z), c=m(1-\tanh z)\).
Subtracting (17) yields \(h(a\log a-c\log c)=a-c\). This relation can be solved explicitly for \(m\), giving
\[
 \log m=1/h-1+\ell(z),\qquad
 \frac h{2m}(a\log a+c\log c)=1-h r(z). \tag{19}
\]
We record a direct derivation to fix the signs. With \(w=c/a=e^{-2z}\) the difference equation gives
\(\log a=1/h+w\log w/(1-w)\). Multiplying by \(a,c\) and adding gives the sum formula, since
\(-2w\log w/(1-w^2)=2z/\sinh 2z=r(z)\).
Also \(m=a(1+w)/2\), so
\[
 \log m=1/h-2z/(e^{2z}-1)+\log((1+e^{-2z})/2)
       =1/h-z\coth z+\log\cosh z
       =1/h-1+\ell(z).
\]
Adding (17) now gives
\[
 x(1-q)=D:=1-h r(z)>0.
\]
In particular \(0<q<1\) and \(D/x<1\) because \(b>0\). Divide (18) by \(m\) to obtain the exact scalar constraint
\[
 0=h q\log(mq)+pD. \tag{20}
\]

But (16) and (19) imply
\[
 h\log m=1-h+h\ell(z)\ge D/4,
\]
since \(D=(1-h)+h(1-r(z))\) and \(1-h\ge0\). Write \(H=D/x=1-q\in(0,1)\). The elementary scalar inequality
\[
        q\log q\ge -H+H^2/2
\]
follows either by integrating \(-\log(1-H)\ge H\), or from its convergent Taylor series. Furthermore \(h q\log q\ge q\log q\) as \(h\le1\). The right hand side of (20) is therefore bounded below by
\[
 \begin{split}
 qD/4-H+H^2/2+pD
 &=D(p+1/4-1/x)+\frac{D^2}{x}\left(\frac1{2x}-\frac14\right).
 \end{split} \tag{21}
\]
By the assumed \(T\ge1+3/(4p+1)=4(p+1)/(4p+1)\), one has \(1/x=(1+p)/T\le p+1/4\). Also \(x\le1\). Thus the first term is nonnegative and the second is strictly positive. This contradicts (20). No strictly smaller LSI constant can exist; the general upper bound proves equality, completing (4).

This argument establishes sufficiency for the exact maximum of the two necessary thresholds for every allowed \(p,T\), not merely for the path \(y=0\). It also shows that at or above the threshold any positive minimizer at value \(1/2\) with unequal endpoints is impossible (if such a minimizer is considered, the same equations hold with \(h=1\)).

## 4. Symmetric first eigenfunction

Now suppose \(\lambda_s<\lambda_a\). If \(p\ne1\), the first eigenfunction \(v\) in (2) satisfies
\(\pi(v^3)=(1-p)/\sqrt p\ne0\). The classical cubic obstruction immediately proves strict inequality. Thus it remains to treat \(p=1\).

Normalize \(\lambda_s=1\), write \(K=\lambda_a>1\). In (1) this means \(x=1/2\), \(y=(K-1/2)/2\), so every \(K>1\) is allowed. The stationary law is now \((1/4,1/2,1/4)\), \(v=(1,-1,1)\) and \(u=(\sqrt2,0,-\sqrt2)\) are the normalized first and second modes. For a real vector \(f\) let \(a_1=\langle f,u\rangle_\pi\) and \(a_2=\langle f,v\rangle_\pi\). Its energy is exactly \(K a_1^2+a_2^2\).

### 4.1. Existence of a finite nontrivial threshold and an attained witness

On nonnegative vectors of unit norm, equality \(\alpha=1/2\) is equivalent to the full inequality
\[
                 K a_1^2+a_2^2\ge\operatorname{Ent}(f^2)/2
                 \quad\text{for every such }f. \tag{22}
\]
If \(a_1=0\), the endpoints coincide and (22) is just the balanced two-state inequality of §2, independently of \(K\). Thus the threshold is equivalently
\[
 K_*=\sup_{f\ge0,\ \|f\|_2=1,\ a_1\ne0}
       \frac{\operatorname{Ent}(f^2)/2-a_2^2}{a_1^2}.
 \tag{23}
\]
This is a definition used to prove existence; we will evaluate it by the explicit unique scalar root, eliminating the three-variable optimization.

First \(K_*>1\). The unnormalized test \(f=(3,1,1)\) has the same quotient in (23) by homogeneity, with \(a_1^2=1/2,\ a_2^2=1/4,\ \operatorname{Ent}(f^2)=(3/2)\log3\). Hence
\[
 K_*\ge (3/2)\log3-1/2>1. \tag{24}
\]
The final inequality follows from \(\log3>1\), equivalently \(3>e\).

Next \(K_*\le3/2\). Suppose \(K\ge3/2\) and there is a strictly smaller constant \(\alpha<1/2\). A positive minimizer cannot have equal endpoints by the balanced binary inequality. Repeat the subtraction and addition computation (17)–(19), now using \(x+2y=K\), \(x=1/2\). With \(h=2\alpha\le1\), unequal endpoints give
\[
 \log m=K/h-1+\ell(z),\qquad
 \frac h{2m}(a\log a+c\log c)=K-h r(z),\qquad
 q=b/m=1-2(K-h r(z)). \tag{25}
\]
These identities are the same algebra as (19) with the right side of the difference equation multiplied by \(K\). But \(K-h r(z)>K-1\ge1/2\). Hence \(q<0\), contradicting positivity. Thus (22) holds at \(K=3/2\), proving the bound.

We show that the supremum (23) is attained at a nonnegative vector with unequal endpoints. Let \(f_j\) be a maximizing sequence of unit vectors. Compactness gives a convergent subsequence. If its limit satisfies \(a_1=0\) but is nonconstant then \(\operatorname{Ent}(f^2)/2-a_2^2<0\) by strictness of the balanced two-state inequality. The quotient would tend to negative infinity, impossible by (24). If the limit is constant, it is the vector \(1\). Write \(f_j=m_j\,1+a_{1j}u+a_{2j}v\); then \(m_j\to1\) and both amplitudes tend to zero. For fixed \(m,a_2\), the entropy functional evaluated at \(m\,1+a_1u+a_2v\) is even in \(a_1\), by reflection symmetry, and is smooth in a neighborhood of \((m,a_1,a_2)=(1,0,0)\). Its half has second derivative in \(a_1\) equal to \(2\) at this point by (10). Taylor in \(a_1\), using the binary inequality at \(a_1=0\), therefore shows
\[
 \frac12\operatorname{Ent}\big((m_j1+a_{1j}u+a_{2j}v)^2\big)-a_{2j}^2
       \le (1+o(1))a_{1j}^2.
\]
This contradicts (24) again. Hence the limiting vector has \(a_1\ne0\), and the continuous quotient attains its supremum there.

At \(K_*\) the inequality (22) is valid by its definition and the equal-endpoint case. The attained vector has equality in (22). The same zero-entry variation argument from §2 shows it must be strictly positive, since the generator at \(K_*\) is irreducible; it is nonconstant with unequal endpoints. Consequently it solves (12) with \(\beta=1/2\), normalized by \(\pi(f^2)=1\). This proves all the existence properties needed to evaluate \(K_*\). Monotonicity of (22) in \(K\) already gives (5) once the constant is identified.

### 4.2. Eliminating the critical-point variables

Choose the positive equality witness with \(a>c\), and use \(z,m,q\) as in (25) with \(h=1,\ K=K_*\). Since \(K_*>1>r(z)\), the last relation gives \(0<q<1\). Set \(s=(1-q)/q>0\). We have
\[
 q=\frac1{1+s},\qquad
 K_*=r(z)+\frac{1-q}2=r(z)+\frac{s}{2(1+s)}. \tag{26}
\]
The middle Euler equation is \(b\log b=(b-m)/2\), and therefore
\[
 q\log(mq)=-(1-q)/2,\qquad
 \log m=\log(1+s)-s/2. \tag{27}
\]
The unit norm is
\[
 1=\frac{a^2+c^2}{4}+\frac{b^2}2
   =\frac{m^2}2\big(1+\tanh^2z+q^2\big).
\]
Combining with (27) gives \(1+\tanh^2z+q^2=2e^s/(1+s)^2\), hence
\[
                  \tanh^2z=A(s).
\]
This is exactly (6), with \(0<A(s)<1\). Finally \(\log m=K_*-1+\ell(z)\) from (25) and (27), combined with (26), gives \(F(s)=0\) in (7). Thus the desired variational threshold is recovered from a root in this positive scalar domain. Conversely all equations were reversible: a root with \(0<A(s)<1\), using \(q=(1+s)^{-1}\), \(m=\exp(K-1+\ell(z))\), \(K=r(z)+(1-q)/2\), and \(a=m(1+\tanh z),c=m(1-\tanh z),b=qm\), reproduces the normalized positive Euler witness for value \(1/2\).

### 4.3. Uniqueness of the scalar root

We prove all uniqueness assertions for (6)–(7). Direct differentiation gives
\[
 A'(s)=\frac{2[1+(s-1)e^s]}{(1+s)^3},\qquad
 A''(s)=\frac{2[(s^2-2s+3)e^s-3]}{(1+s)^4}. \tag{28}
\]
The numerator of \(A'\) vanishes at zero and has derivative \(2s e^s>0\). The numerator of \(A''\) vanishes at zero and has derivative \(2(s^2+1)e^s>0\). Thus \(A\) is strictly increasing and convex for \(s>0\), starts from zero, and tends to infinity. There is a unique \(s_{\max}>0\) with \(A=1\), equivalently \(e^s=(1+s)^2+1/2\). Because \(e^3>16+1/2\), one has \(s_{\max}<3\).

For the functions of \(z\), a direct cancellation using their derivatives gives
\[
           \frac{d}{dz}(r(z)-1+\ell(z))
               =-z\,\operatorname{sech}^2 z. \tag{29}
\]
For instance \(r=z/(\sinh z\cosh z)\), so its derivative over the common denominator \(\sinh^2z\cosh^2z\) has numerator \(\sinh z\cosh z-z(\sinh^2z+\cosh^2z)\). The derivative of \(\ell\) has numerator \(z\cosh^2z-\sinh z\cosh z\). Adding gives (29). With \(A=\tanh^2z\) we consequently obtain
\[
 F'(s)=\frac{s^2}{2(1+s)^2}
      -\frac{z(s)}{\tanh z(s)}
                      \frac{1+(s-1)e^s}{(1+s)^3}. \tag{30}
\]
The derivative of the last two terms in (7) is \(s^2/[2(1+s)^2]\), and the chain rule for (29) gives the other term exactly.

Define
\[
 P(s)=\int_0^1 2t e^{st}\,dt
       =\frac{2[1+(s-1)e^s]}{s^2},\qquad
 H(s)=\frac{1+s}{P(s)},\qquad
 R(A)=\frac{\operatorname{arctanh}\sqrt A}{\sqrt A}
         =\int_0^1\frac{dt}{1-A t^2}.
\]
The last equality is the convergent direct integral for \(0<A<1\), with continuous value one at \(A=0\). Equation (30) implies that \(F'(s)>0\) exactly when \(H(s)>R(A(s))\).

The function \(\log H=\log(1+s)-\log P\) is strictly concave. Indeed \((\log P)''\) is the variance of \(t\) under the positive exponentially tilted probability law on \([0,1]\), so is nonnegative, and \((\log(1+s))''<0\). On \(0\le A<1\), \(\log R(A)\) is convex and increasing: for each \(t\), the logarithm of \((1-A t^2)^{-1}\) is convex and increasing, and integration preserves log-convexity by Holder's inequality. Composition with the increasing convex function \(A(s)\) preserves convexity. Consequently
\[
                 \log H(s)-\log R(A(s))
\]
is strictly concave on \((0,s_{\max})\). Its continuous value at zero is zero. Its right derivative there is \(1/3\): \((\log P)'(0)=\int_0^1 2t^2\,dt=2/3,\ A'(0)=0\), and \(R'(0)\) is finite. At \(s_{\max}\) it tends to negative infinity because \(R(A)\to\infty\) as \(A\uparrow1\), while \(H\) is finite and positive. A strictly concave function with these properties has a unique zero in the positive interval, is positive before and negative after. (Equivalently its chord slope from zero is strictly decreasing.) It follows that \(F\) strictly increases up to a unique interior maximum and strictly decreases afterwards.

Finally \(F(0)=0\) by continuity, and \(F(s_{\max}^-)\) is strictly negative. Indeed as \(A\uparrow1\), \(z\to\infty\), \(r(z)\to0\) and \(\ell(z)\to1-\log2\). Thus
\[
 \lim_{s\uparrow s_{\max}}F(s)
   =-\log2+\frac12\left(s_{\max}+\frac{s_{\max}}{1+s_{\max}}\right)
                    -\log(1+s_{\max}).
\]
The last two terms constitute an increasing function \(B_0(s)\) with derivative \(s^2/[2(1+s)^2]\). Because \(s_{\max}<3\), they are less than
\(B_0(3)=15/8-\log4<\log2\). The strict inequality follows from \(\log2>2/3\), for example by the power series for \(2\operatorname{arctanh}(1/3)\). This proves negativity at the endpoint. Hence the increasing-then-decreasing \(F\) has exactly one positive root. The root extracted from the attained threshold must be this one, proving (7)–(8) and completing the reflection-symmetric classification.

### 4.4. Exact rational numerical certificate

For direct numerical evaluation without relying on floating-point hyperbolic functions, observe from (6) that
\[
 r=(1-A)R(A),\quad \ell=1-R(A)-\tfrac12\log(1-A),
 \quad
 F=-A R(A)-\tfrac12\log(1-A)+B_0(s).
\]
The supplied independently runnable Python code uses only exact rational arithmetic and outward rational rounding to denominator \(10^{40}\). At each rational \(s\) it brackets \(e^s\) by its 60th Taylor partial sum and the next term divided by \(1-s/62\), valid on the tested endpoints \(s<2\). It brackets \(R(A)=\sum_{j\ge0}A^j/(2j+1)\) and \(-\log(1-A)=\sum_{j\ge1}A^j/j\), for \(0<A<1\), by their 60th partial sums and tails bounded by their respective first omitted term times \(1/(1-A)\). For \(\log(1+s)\) it uses \(2\sum_{j\ge0}t^{2j+1}/(2j+1)\), \(t=s/(2+s)\), and an analogous geometric tail factor \(1/(1-t^2)\). These one-sided tails follow directly from the nonnegative coefficients and decreasing denominators. Monotonicity in \(A\) and the sign of each term in the displayed formula give a rational interval for \(F\).

At \(s_0=1.1438023403\) and \(s_1=1.1438023404\) the computed rational intervals establish \(F(s_0)>0>F(s_1)\). Uniqueness then proves \(s_0<s_*<s_1\). Since \(A(s)\) strictly increases and \(r(z)=2z/\sinh2z\) strictly decreases in \(z>0\), bracketing the two terms in (8) separately gives the rigorous reported interval \(1.1647823975<K_*<1.1647823979\). This numerical certificate is optional for the analytic threshold and its uniqueness, and is not a replacement for the proof.

## 5. Uniform stationary law without assumed reflection

Let \(\pi=(1/3,1/3,1/3)\). Reversibility means the rates are symmetric. Suppose \(\alpha=\lambda/2\). If both nonzero eigenvalues coincide, the entire mean-zero plane is the first eigenspace and contains \((1,1,-2)\) with nonzero third moment, contradiction. Otherwise choose a normalized real first eigenvector \(u\). The necessary cubic condition is \(\sum_i u_i^3=0\), while \(\sum_i u_i=0\). By the identity \(a^3+b^3+c^3=3abc\) when \(a+b+c=0\), at least one entry is zero. The remaining two must be opposite and nonzero. After relabeling the eigenvector is proportional to \((1,0,-1)\). Its orthogonal complement in the mean-zero plane is spanned by \((1,-2,1)\). Thus the symmetric generator, being scalar on these two lines and zero on constants, commutes with exchanging endpoints. It necessarily has rates (1) with \(p=2\), \(x>0\), \(y\ge0\), and its first eigenvalue is the antisymmetric one.

By (3), with \(p=2\), the threshold is
\[
 T_*(2)=\max\{4/3,\ 3\log2/2\}=4/3.
\]
For the strict comparison \(\log2\le3/4<8/9\), apply the trapezoid bound to the convex function \(1/x\) on \([1,2]\). The required ratio is \(T=3x/(x+2y)\ge4/3\), equivalent to \(5x\ge8y\). This proves necessity of (9). Conversely those rates give \(T\ge4/3\), so Theorem 1 gives equality. Thus every connected uniformly reversible triangle is classified, including the absence of a possible nonsymmetric counterfamily with equality.

## 6. Checks against the original one-parameter cases

In [1, Theorem 4.3], \(x=1,\ y=0,\ 0<p\le1\), so \(T=1+p\). The first bound in (3) becomes \(4p^2+p-3\ge0\), exactly \(p\ge3/4\). For \(3/4\le p<1\), \(B(p)=(1+p)(-\log p)/[2(1-p)]\le(1+p)/(2p)\le1+p\), using \(-\log p=\int_p^1 t^{-1}dt\le(1-p)/p\) and \(p\ge1/2\). At \(p=1\) the binary bound is simply one. Thus (4) reproduces exactly the previously proved range; our matching global sufficiency proof works for all reflection-symmetric triangles, with both the previously identified local threshold and the new necessary two-state competing threshold.

Theorem 4.1 in [1] has equal endpoint-loop probabilities \(r\in[0,1)\), no endpoint edge, and rates \(x=1-r\) from endpoints to the middle and \(1/2\) from the middle to each endpoint. In our notation its parameter is \(p=1/(1-r)\ge1\), with \(T=1+p\). The first threshold holds since \(p\ge1\), and \(B(p)\le(1+p)/2\le1+p\) for \(p>1\) by \(\log p\le p-1\), also at \(p=1\) by continuity. Thus its whole known equality range is recovered. The previously treated asymmetrically weighted chains in [1, Theorems 4.2 and 4.8] are not subsumed by an all-asymmetric theorem.

The repeated-eigenvalue case is already included, with strict inequality since the zero-mean eigenspace has nonzero cubic on some direction. The definitions use positive \(\pi_i\) and connected graphs, so no zero-mass or reducible endpoint limits are silently inferred.

## 7. Scope and attribution

The literal 2008 Q3 remains broader than this theorem: it asks about every three-state ergodic chain (in the paper's reversible setup), including nonuniform stationary measures and no reflection symmetry. We determine all reflection-symmetric cases, and every uniform-stationary case without assumptions on the edge rates. The cubic eigenfunction obstruction and quartic variational method are classical, credited to [1] and Rothaus; [1, Theorem 4.3] already identified the \(p=3/4\) threshold on its path family. Our use of an exact one-variable hyperbolic inequality to match the quartic obstruction on the entire antisymmetric-first region, the competing lumped binary threshold, and the unique-root characterization for the other eigenvalue ordering are the substantive extensions. No formula for the non-equality LSI value or all asymmetric chains is asserted.

Targeted current literature and broad raw/own comparisons found the 2008 source and earlier finite-chain exact subcases, but not the above full reflection-symmetric / uniform arbitrary-rate classification; two independent mathematical cold reviews reconstructed the full proof with no identified gap. The final scoped live registry review of 14,045 WRS and 5,279 AIRR entries plus direct current-source and own-tree checks did not identify the complete reflection-symmetric/uniform classification. The independent exact root certificate is `ThreeStateLogSobolev-ReflectionThreshold-ExactRationalRootCertificate-20270101.py` with the reported sign and threshold intervals.

## References

[1] G.-Y. Chen, W.-W. Liu, L. Saloff-Coste, *The logarithmic Sobolev constant of some finite Markov chains*, Annales de la Faculté des Sciences de Toulouse 17 (2008), 239–290, [actual source PDF](https://www.numdam.org/item/10.5802/afst.1183.pdf), Question Q3 printed p. 242; Theorem 1.1 (classical gap and cubic obstruction), §2 and Corollary 2.4 (two-point constant), Theorems 4.1–4.3 (previous three-point partial results), Lemma 4.4 and the quartic test in the proof of Theorem 4.3. All directly inspected.

[2] O. S. Rothaus, *Lower bounds for eigenvalues of regular Sturm--Liouville operators and the logarithmic Sobolev inequality*, Duke Math. J. 45, 351–362 (1978), standard perturbative gap comparison as credited in [1].

[3] P. Diaconis and L. Saloff-Coste, *Logarithmic Sobolev inequalities for finite Markov chains*, Ann. Appl. Probab. 6, 695–750 (1996), classical exact two-state and finite-chain estimates; as credited in [1].

