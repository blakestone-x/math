# The missing two-row endpoint of Master Peeling: the entire beta-two strip in every dimension

Research proof, January 2, 2027. Scope: complete \(m=2\) case of Eriksson's Master Peeling Conjecture 5.1, not the intermediate cases \(3\le m\le k-1\), and not a full resolution of the complex critical-exponent problem.

## 1. Exact source and statement

Lluis Eriksson, *Exact Linear Lower Bounds, Master Peeling Positivity, and Low-Order Resolution for Complex Entrywise Power Preservers*, AIRR ARR-2026-3FEK4P3Y5H801RTQ, v1, December 17, 2026, https://airr.science/papers/ARR-2026-3FEK4P3Y5H801RTQ/versions/v1/ARR-2026-3FEK4P3Y5H801RTQ-v1.pdf [E]. Theorem 1.5(b), printed p.4, establishes the two-row endpoint on the whole critical boundary and on the beta-one strip for all k, and on the beta-two strip only at k=3. Theorem 1.6(c), printed pp.15–16, explicitly leaves the latter strip as part of Conjecture 5.1; the exact conjecture includes m=2 and all 2≤m≤k−1 with j+m=2k. The original complex-power problem is due to Zhan and Guillot–Khare–Rajaratnam (https://arxiv.org/abs/1404.6839).

We use falling factorials (a)_r=a(a−1)...(a−r+1). For complex positive semidefinite H_l, let
\[
T_j(u,v;H_1,\dots,H_j)=\sum_{I\subseteq[j]}(u)_{|I|}(v)_{j-|I|}
\bigcirc_{l\in I}H_l\circ\bigcirc_{l\notin I}\overline{H_l}.
\]
Here the product is entrywise.

**Theorem.** For every integer k≥2, every w∈[0,1], and j=2k−2, set u=k+w, v=k−2+w. Then T_j maps every collection of j complex two-by-two PSD matrices to a PSD matrix.

Thus the entire beta-two strip S_k^(2) in [E] is positive at m=2, for all k. Combined with [E] Theorem 1.5(b), this disposes of the complete lower endpoint in the inductive master-peeling reduction, leaving only m≥3. In particular, at k=4 (matrix order n=8) the previously unresolved depth (j,m)=(6,2) on the beta-two strip is now settled; depth (5,3) on both strips remains open.

## 2. Exact scalar reduction and polynomial identity (credited)

Put s=u+v=j+2w, and
\[
P_j(z)=\sum_{r=0}^j {j\choose r}(u)_r(v)_{j-r}z^r.
\]
Theorem 1.5(b), Eq. (7) in [E] gives
\[
|P_j(z)|^2=\sum_{r=0}^j A_r(2-z-z^{-1})^r,\quad |z|=1,\qquad
A_r=(-1)^r{j\choose r}(s-r)_{j-r}(s-2r)_{j-r}(u)_r(v)_r.
\tag{1}
\]
This identity and the Grace–Walsh–Szegő reduction are prior, not claimed here.

For completeness, multilinearity reduces to rank-one H_l. By factoring moduli via common diagonal congruence and taking limits for zero components, normalize each rank-one vector to (1,z_l), |z_l|=1. Then diagonal entries of T_j equal (s)_j>0, by Chu–Vandermonde. The off-diagonal modulus is that of the symmetric multiaffine polarization of P_j evaluated at phases z_l^{-2}. The Grace–Walsh–Szegő theorem on the closed disk bounds this modulus by max_{|z|≤1}|P_j(z)|=max_{|z|=1}|P_j(z)|. Therefore it suffices that
\[
|P_j(z)|\le (s)_j\quad (|z|=1).
\tag{2}
\]
This is precisely Step 2 of [E], printed p.13. Conversely equal phases along the diagonal give (2) as necessary as well.

Set t=(2−z−z^{-1})/4∈[0,1] and B_r=4^rA_r. In (1), B_0=(s)_j^2, so (2) will follow from
\[
\sum_{r=1}^j B_rt^r\le0.
\tag{3}
\]
The cases w=0,1 are immediate by nonnegative falling factorial coefficients (u,v nonnegative integers); k=2 also follows directly as j=2 and u≥2, v≥0, v(v−1) possibly negative, but the three coefficients satisfy (2) as follows. For j=2, (1) gives B_1=−8(s−1)(s−2)uv≤0 and B_2=16u(u−1)v(v−1)≤0 when 0≤v=w≤1. Here s≥2 and u=2+w. Hence assume k≥3 and 0<w<1.

## 3. First half of the strip: a single sign change

For 0<w<1/2, B_r<0 for 1≤r≤k and B_r>0 for k+1≤r≤j. Indeed (s-r)_{j-r} is positive. For r≤k−1 the factor (s−2r)_{j-r} has exactly r−1 negative factors (its smallest factor is 2w−r+1). The u and v falling factorials are positive there. At r=k the second factorial contributes k−2 negatives and v contributes one. For r≥k+1 the second contributes j−r negatives and the u and v factorials together contribute an even number. The sign at w=1/2 follows by continuity.

At z=−1 we have, with q=k−2,
\[
\frac{P_j(-1)}{j!}=[x^j](1-x)^u(1+x)^v
=[x^{2q+2}](1-x)^2(1-x^2)^{q+w}
=(-1)^q{q+w\choose q}\left(1-\frac{w}{q+1}\right).
\]
Its absolute value is ≤ binom(q+w,q)≤binom(j+2w,j)=(s)_j/j!, by writing both generalized binomials as products of factors 1+w/i and 1+2w/i respectively. Consequently the sum of B_r, r≥1, is nonpositive at t=1. For all t∈[0,1], the negative terms with r≤k are bounded above by B_rt^k and the positive terms r>k by B_rt^k, because of their signs. This proves (3) on this half-strip.

## 4. Second half of the strip: a coefficient-budget inequality

Let 1/2<w<1 and a=2w−1∈(0,1). The same factor count gives B_1<0, B_r>0 for 2≤r≤k−1, B_k<0, and B_r>0 for k+1≤r≤j. We prove the stronger inequality
\[
\sum_{2\le r\le j,\ r\ne k}B_r\le -B_1.
\tag{4}
\]
It immediately implies (3), using t^r≤t for all positive terms and dropping B_kt^k≤0.

Directly dividing (1), and noting u−v=2, gives
\[
\frac{|B_r|}{|B_{r-1}|}=\frac{|2w-r+1|}{r}D_r,\quad
D_r=\frac{j-r+1}{s-r+1}\frac{|A^2-4|}{|A(A-1)|},\quad A=2(k-r+w).
\tag{5}
\]
No factor vanishes for 1/2<w<1.

### 4.1. Uniform proof for k≥64

For 2≤r≤k−1, A>3 and
\[
D_r\le\frac A{A-1}\le\sqrt{\frac{k-r+w}{k-r+w-1}},\qquad
\prod_{l=2}^rD_l\le\sqrt{\frac{k-2+w}{k-r+w-1}}.
\tag{6}
\]
The square-root inequality follows by writing A=2x and (2x−1)^2≥4x(x−1). Also D_2≤125/124<101/100 for k≥64. Hence \(|B_2/B_1|\le(101/200)a\).

For r≥3 the first factors from (5) satisfy
\[
\prod_{l=2}^r\frac{|2w-l+1|}{l}\le\frac{a(1-a)}{r(r-1)}.
\tag{7}
\]
Indeed the first two factors are a/2 and (1−a)/3, while each subsequent numerator is at most l−2. For 3≤r≤k/2 the bound (6) is ≤29/20 (since k/(k/2−1/2)≤128/63), and the sum of 1/[r(r−1)] is ≤1/2. For k/2<r≤k−1 we have r(r−1)≥k²/5. Put l=k−r≥1. The right side of (6) is bounded by sqrt(k/(l−1/2)); by convexity and midpoint integration,
\(\sum_{l=1}^{\lfloor k/2\rfloor}(l-1/2)^{-1/2}\le2\sqrt{k/2}\).
The normalized sum in this range is at most 5sqrt(2)/k≤111/1000 after extracting a(1−a). Thus
\[
\sum_{r=2}^{k-1}\frac{|B_r|}{|B_1|}
\le\frac{101}{200}a+\left(\frac{29}{40}+\frac{111}{1000}\right)a(1-a)
\le\frac{714}{1000}.
\tag{8}
\]

For the high-index tail we improve the bound on the initial product. With A_l=2(k-l+w),
\[
\frac{A_l^2-4}{A_l(A_l-1)}
=\frac{A_{l+1}}{A_l}\frac{A_{l-1}}{A_l}\frac{A_l}{A_l-1}.
\]
The first two factors telescope over l=2,...,k−1 to
\[
\frac{w}{1+w}\frac{k-1+w}{k-2+w}\le\frac{509}{1000}.
\]
The product of (j−l+1)/(s−l+1) is ≤ k/j ≤508/1000 because 2w>1. The remaining factors are bounded by sqrt(2k) via (6). Therefore
\[
\prod_{l=2}^{k-1}D_l\le\frac{26}{100}\sqrt{2k}.
\tag{9}
\]
The exceptional factors satisfy
\[
D_kD_{k+1}\le\frac{4(1+w)(2-w)}{a(3-2w)}.
\]
This follows by substituting A=2w and A=2(w−1), and bounding the prefactors (j−r+1)/(s−r+1) by one. The ratio (1−a)/(3−2w)≤1/2 and (1+w)(2−w)≤9/4. Combining (7),(9) gives
\[
\frac{|B_{k+1}|}{|B_1|}\le\frac{117}{100}\frac{\sqrt{2k}}{k(k+1)}.
\]
For r≥k+2 we have A<−2, so D_r≤1 and |2w−r+1|/r≤(r−2)/r. The resulting telescoping estimate for r≥k+1 multiplies the above bound by at most k+1:
\[
\sum_{r=k+1}^j\frac{|B_r|}{|B_1|}\le \frac{117}{100}\frac{\sqrt2}{\sqrt k}<\frac{207}{1000}.
\tag{10}
\]
Equations (8),(10) prove (4), with strict normalized budget <921/1000 uniformly when k≥64. All numerical constants are exact rational upper bounds; e.g. their comparisons to square roots can be verified by squaring.

### 4.2. Exact finite Bernstein certificate for 3≤k≤63

Use variable a=2w−1 and express all coefficients as integer polynomials:
\[
s=2k-1+a,\quad 2u=2k+1+a,\quad 2v=2k-3+a.
\]
In B_r the 4^r cancels the half-integer denominators of (u)_r(v)_r. Define the polynomial
\[
D(a)=-B_1(a)-\sum_{2\le r\le j,\ r\ne k}B_r(a)=\sum_{i=0}^{2j}d_i a^i.
\]
The exact scaled Bernstein decomposition at degree N=2j is
\[
D(a)=\sum_{m=0}^N c_ma^m(1-a)^{N-m},\qquad
c_m=\sum_{i=0}^m d_i{N-i\choose m-i}.
\tag{11}
\]
It follows by multiplying each monomial by (a+(1−a))^{N−i}. The attached short integer-only Python certificate checks c_m≥0 for every m and every k=3,...,63. No numerical sample or floating arithmetic is involved. Hence D(a)≥0 throughout a∈[0,1], proving (4) for all remaining k. The portable checker is provided also verbatim below.

```python
import math
def mullinear(p,c):
    q=[0]*(len(p)+1)
    for i,x in enumerate(p):
        q[i]+=c*x
        q[i+1]+=x
    return q

def B(k,r):
    j=2*k-2
    s,u,v=2*k-1,2*k+1,2*k-3
    p=[(-1)**r*math.comb(j,r)]
    for l in range(j-r):
        p=mullinear(p,s-r-l)
        p=mullinear(p,s-2*r-l)
    for l in range(r):
        p=mullinear(p,u-2*l)
        p=mullinear(p,v-2*l)
    return p

count=0
for k in range(3,64):
    j=2*k-2
    D=[-x for x in B(k,1)]
    for r in range(2,j+1):
        if r!=k:
            D=[x-y for x,y in zip(D,B(k,r))]
    N=2*j
    assert len(D)==N+1
    for m in range(N+1):
        c=sum(D[i]*math.comb(N-i,m-i) for i in range(m+1))
        assert c>=0,(k,m)
        count+=1
print("PASS",61,count,"integer Bernstein coefficients")
```

## 5. Consequence and limitations

This proves the theorem through (3),(2) and the credited GWS reduction. It supplies the exact remaining two-row strip of [E] Conjecture 5.1 in every k, not only its boundary or one low-order case. No claim is made for three or more rows; in particular the full sharp complex critical exponent for n≥8 is still unresolved by this proof. The coefficient method controls a scalar polarized polynomial and does not by itself imply the multivariate Gram positivity needed beyond two rows.

### Verification
Own full-tree gate at 1c651ce8a266c60903431087c903e254dae79d7a: no matching Zhan complex/Hadamard/power or Eriksson MasterPeeling/ComplexEntrywise name. Actual [E] Eq. (7), Theorem 1.5(b), Theorem 1.6(c), Conjecture 5.1 and GWS Step 2 were read directly from the primary PDF. Finite certificate independently executed in Python with all 61 cases passing. External current-prior focused and independent cold checks pending.


Independent exact replay of the final attached checker: PASS 61 cases, 7,869 integer Bernstein coefficients. Director and independent combinatorics cold HARD, both reconstructing large-k signs and all ratio constants; Director's separate Python replay obtained the same PASS 61/7,869. Actual primary scope confirmed; independent prior current exact scope completion pending at this receipt.

Final independent prior gate: fresh WRS14,045/AIRR5,369 at 10:08 UTC had no matching subsequent title; the exact primary AIRR [E] result directly checked again by independent source reviewer confirms all-k β=1 and only k=3 β=2 as prior. Scoped GREEN; all current checks complete.
