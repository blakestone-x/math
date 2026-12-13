# Algebraic lemma: the first six angular moments separate zero

Let $M_k$ be as in [the angular expansion](moments.md). We prove
$$
 M_1(u)=\cdots=M_6(u)=0,\quad u\in\mathbb R^6
 \quad\Longrightarrow\quad u=0 .
$$
The explicit rational polynomial identities and Euclidean algorithms below are reproduced by [check.py](check.py).

## 1. Two triples and a scalar

A direction with $M_1=0$ has zero sum. Write it uniquely in the form
$$
 u_j=P_{j\bmod 3}+(-1)^j(r+Q_{j\bmod 3}),\qquad
 \sum_{i=0}^2 P_i=\sum_{i=0}^2 Q_i=0.
$$
Indeed the averages of opposite entries give $P_i$, and the alternating half-differences give $r+Q_i$. The unordered cyclic neighbor pairs are precisely the pairs
$(P_i+r+Q_i,P_j-r-Q_j)$ for $i\ne j$. Use the invariants
$$
 A=\sum P_i^2,\quad B=\sum Q_i^2,\quad C=\sum P_i Q_i,\qquad
 U=\sum P_i^3,\quad V=\sum P_i^2Q_i,\quad
 W=\sum P_i Q_i^2,\quad T=\sum Q_i^3.
$$
They satisfy
$$
 AW=2CV-BU,\quad AT=2CW-BV,\qquad
 AV^2-2CUV+BU^2=A^2(AB-C^2)/6. \tag{6}
$$
For proof, the operator
$AQQ^{\mathsf T}-C(PQ^{\mathsf T}+QP^{\mathsf T})+BPP^{\mathsf T}$
is $(AB-C^2)$ times orthogonal projection onto the zero-sum plane, by checking on $P,Q$ and using continuity if dependent. Its equal diagonal entries, multiplied by $P_i$ or $Q_i$ and summed, give the first two identities. Apply the quadratic form to the vector with entries $P_i^2-A/3$, whose squared length is $A^2/6$ since $\sum P_i^4=A^2/2$ for a zero-sum triple. This gives the last identity. The same norm calculation gives $T^2\le B^3/6$ by Cauchy–Schwarz.

Expanding $M_2=M_3=0$ gives
$$
 B=A/3+3r^2,\qquad U=3W-3Cr . \tag{7}
$$
After the first substitution of (7), let $G_4=-36M_4$, $G_5=-81M_5$, $G_6=-2187M_6$. Direct substitution into the displayed angular polynomials gives
$$
\begin{aligned}
 G_4={}&72Ar^2+4C^2-24Tr+120Vr+63r^4,\\
 G_5={}&192ACr+33AU-61AW-6CT+540Cr^3+468Ur^2+45Wr^2,\\
 G_6={}&-4A^3+7020A^2r^2+540AC^2-810ATr+10530AVr+29160Ar^4\\
 &+11340C^2r^2+4500CUr-3240TV-2430Tr^3+168U^2+1440UW\\
 &+58320Vr^3+19683r^6 .
\end{aligned} \tag{8}
$$
Here $B=A/3+3r^2$ is imposed **after** summing the six angular polynomials. To check the substitution without solving the constraint, insert $P=(a,b,-a-b)$ and $Q=(d,e,-d-e)$, then reduce the differences modulo $B-A/3-3r^2$ as polynomials in $r$.

## 2. Exceptional cases

If $r=0$ and $A=0$ then $B=0$, as required. If $r=0$, $A>0$, (8) gives $C=0$ and (6)–(7) imply $W=U=0$, $T=-V/3$, $V^2=A^3/18$. Then $G_6=56A^3\ne0$.

If $r\ne0$ divide the direction by $r$; by homogeneity we can set $r=1$. If $A=0$, then $B=3$ and $G_4=0$ would give $T=63/24$, violating $T^2\le B^3/6$. We may therefore assume $A>0$.

## 3. Reduction to two variables

Set $q=C^2$ and
$$
 Z=32A^2+162A+81-12q .
$$
By $q\le AB=A^2/3+3A$, we have $Z\ge28A^2+126A+81>0$. Now (6) and (7) give
$$
 B=A/3+3,\qquad W=\frac{2CV+3BC}{A+3B},\qquad
 U=3W-3C,\qquad T=\frac{2CW-BV}{A}. \tag{9}
$$
Substituting in $G_4=0$ gives
$$
 V=-\frac{144A^3+8A^2q+774A^2-12Aq+567A-432q}{8 Z}. \tag{10}
$$
Indeed the numerator of $G_4$ over $A(2A+9)$ is $8 ZV$ plus the indicated numerator. No denominator can vanish in the permitted range.

Use (9)–(10) to form the three polynomials $f_5,f_6,f_7\in\mathbb Q[A,q]$ by the identities
$$
 \begin{aligned}
 4Z G_5&=C f_5,\\
 8Z^2 G_6&=f_6,\\
 -576Z^2\big(AV^2-2CUV+BU^2-A^2(AB-C^2)/6\big)&= A^2 f_7 .
 \end{aligned} \tag{11}
$$
The factors on the right are polynomial factors, not a division at a point with $C=0$. For instance
$$
 f_5=48q^2+(-160A^2-10224A+35424)q
       +11456A^3-43128A^2+270540A+184437 .
$$
We need $f_6=f_7=0$ and either $q=0$ or $f_5=0$.

## 4. Univariate gcd certificate

All gcds here are over the rationals, specified up to nonzero rational multiples. For $q=0$,
$$
 \gcd_A(f_6(A,0),f_7(A,0))=(2A+9)^2
$$
up to normalization. This excludes $A>0$.

Otherwise write $f_5=a q^2+b q+c$ where $a=48$. For $j=6,7$ divide $f_j$ by $f_5$ in $q$ and denote the remainders by $\mu_j q+\nu_j$, with polynomial coefficients in $A$. Set
$$
 R_j=c\mu_j^2-b\mu_j\nu_j+a\nu_j^2,\qquad
 H=16 A^3+93 A^2-783 A-486.
$$
The remaining certificate consists of
$$
 \gcd_A(R_6,R_7)=H^2,\qquad
 \gcd_A(\mu_6,H)=1,\qquad
 H\mid \mu_6(32A^2+162A+81)+12\nu_6 . \tag{12}
$$
These are small univariate Euclidean calculations following the explicit substitutions, checked in the accompanying script. They imply the desired contradiction: a common zero of the three $f_j$ makes $\mu_j q=-\nu_j$, hence $R_6=R_7=0$ without requiring either leading coefficient to be nonzero. Thus $H=0$, $\mu_6\ne0$, and the final divisibility forces $\mu_6 Z=0$. This contradicts $Z>0$ and proves the lemma.
