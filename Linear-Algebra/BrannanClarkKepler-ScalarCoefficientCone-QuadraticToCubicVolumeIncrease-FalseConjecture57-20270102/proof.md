# Brannan–Clark–Kepler Conjecture 5.7 is false: scalar coefficient-ball volume increases from quadratics to cubics

January 2, 2027.

## 1. Source and theorem

Jared Brannan, Benjamin J. Clark and Garrett Kepler, *Properties of the cone of polynomials of fixed degree that preserve nonnegative matrices*, arXiv:2402.04508, August 2024 revision, https://arxiv.org/pdf/2402.04508 [BCK], printed p.8, Conjecture 5.7, explicitly uses positive integers n,k with \(k\ge 2n\) and proposes the strict **unnormalized** unit-ball volume inequality
\[
 H^{k+2}({\cal P}_{n,k+1}\cap B^{k+2}(0,1))
 <
 H^{k+1}({\cal P}_{n,k}\cap B^{k+1}(0,1)).
\tag{1}
\]
Here \({\cal P}_{n,k}\) consists of coefficient vectors of degree-at-most-k real polynomials preserving entrywise nonnegative n-by-n matrices under conventional matrix polynomial calculus. Their concluding Section 6 also explicitly considers \({\cal P}_{1,k}\). Thus n=1,k=2 is within the displayed conjecture. We do not make a claim about the modified conjecture with n≥2, and distinguish the normalized volume Conjecture 5.8.

For n=1 the cone consists exactly of real polynomials nonnegative throughout \([0,\infty)\). Define its actual Euclidean coefficient-ball volumes
\[
 V_k=\operatorname{vol}_{k+1}\{(a_0,\ldots,a_k):\sum a_i^2\le1,\
                        \sum a_i x^i\ge0\ \forall x\ge0\}.
\]
The full-dimensional Hausdorff volume of the source is ordinary Lebesgue volume in the stated Euclidean coefficient space. Reading “degree k” as exact degree does not change the volume (the leading-coefficient-zero hyperplane is null).

**Theorem.** One has the rigorous rational bounds
\[
 V_2<\frac{5137}{5607}<\frac{3944043191}{256^4}\le V_3.
\tag{2}
\]
Thus \(V_3>V_2\), reversing the asserted inequality at n=1,k=2. The quadratic upper bound is analytic. The cubic lower bound is a finite exact integer-volume certificate using inscribed rational columns, no numerical root approximation or Monte Carlo estimate.

## 2. Analytic upper bound for quadratics

A real quadratic \(a+b x+c x^2\) is nonnegative for all x≥0 exactly when a,c≥0 and \(b\ge-2\sqrt{ac}\). This includes the zero-coefficient cases and follows by minimizing for b<0 or by AM–GM.

Let \((a,b,c)\) be a standard real Gaussian triple; its uniform radial direction agrees with that of a point uniform in the Euclidean unit ball. Thus \(V_2=(4\pi/3)\mu_2\) with \(\mu_2\) the Gaussian probability of the quadratic criterion. Conditional on a,c>0, write
\[
 (a,c)=R(\cos\theta,\sin\theta),\quad
 \theta\sim{\rm Uniform}[0,\pi/2].
\]
The spherical axial coordinate \(z=b/\sqrt{R^2+b^2}\) is uniform on \([-1,1]\), independently of \(\theta\), by the normalized surface measure of \(S^2\) in axis-azimuth coordinates. The condition \(b\ge-2\sqrt{ac}\) becomes
\(z\ge-\sqrt{2\sin(2\theta)/(1+2\sin(2\theta))}\).
Since the positive a,c quadrant has probability 1/4, this gives
\[
 \mu_2=\frac18\left[1+
   \mathbb E_{\theta}\sqrt{\frac{2\sin(2\theta)}{1+2\sin(2\theta)}}\right].
\tag{3}
\]
The function \(f(s)=\sqrt{2s/(1+2s)}\) is increasing concave on \([0,\infty)\): its derivative for s>0 is \(1/[\sqrt{2s}(1+2s)^{3/2}]\), which decreases. Since \(\mathbb E\sin(2\theta)=2/\pi\), Jensen yields
\[
 V_2\le\frac{\pi}{6}
            \left(1+\frac2{\sqrt{\pi+4}}\right).
\tag{4}
\]
The strict bounds \(3.14<\pi<22/7\) and \(2.67^2<7.14\) imply
\[
 V_2<\frac{11}{21}\left(1+\frac{200}{267}\right)=\frac{5137}{5607}.
\]
No quadrature is required.

## 3. Exact cubic membership test for column endpoints

For nonnegative a,d with d>0, consider a cubic \(p(x)=a+b x+c x^2+d x^3\). Its coefficients will be integers at the grid endpoints up to one common positive scale. Put
\[
 D=c^2-3bd,\qquad T=27ad^2-9bcd+2c^3 .
\]
If b,c≥0 the cubic is nonnegative. If \(D\le0\), its derivative is nonnegative everywhere (positive leading coefficient and discriminant≤0), so again \(p(x)\ge0\) on x≥0. In the remaining case \(D>0\) and at least one of b,c is negative, the larger derivative root
\[
 r=(-c+\sqrt D)/(3d)
\]
is strictly positive: if c<0 this is immediate, while if c≥0 then b<0 and \(\sqrt D>c\). The derivative is an upward-opening quadratic. Thus the minimum of p on \([0,\infty)\) is attained either at zero or at this local minimum r. Since a≥0 only \(p(r)\ge0\) is needed. Substitution of the root or depression of the cubic gives exactly
\[
 27d^2 p(r)=T-2D^{3/2}.
\]
Consequently the following disjunction is a complete exact test for d>0:
\[
 (b,c\ge0)\quad\hbox{or}\quad D\le0
 \quad\hbox{or}\quad \big(T\ge0,\ T^2\ge4\max(D,0)^3\big).
\tag{5}
\]
For integer coefficients it uses only integer arithmetic. For d=0 we use only the sufficient case of all coefficients nonnegative; ignoring other d=0 polynomials is conservative.

## 4. Exact inscribed-column volume certificate

Choose \(N=256\). Partition the first three coefficient coordinates into cells
\[
 C_{a,b,c}=
 [a/N,(a+1)/N]\times[b/N,(b+1)/N]\times[c/N,(c+1)/N]
\]
with integers \(0\le a<N\), \(-N\le b,c<N\); shared boundaries have zero volume. The fourth coefficient lies in a subinterval to be chosen. We reuse a,b,c for the lower endpoints multiplied by N.

Let
\[
 R_{a,b,c}=N^2-(a+1)^2-\max(|b|,|b+1|)^2-\max(|c|,|c+1|)^2 .
\]
Ignore cells with \(R_{a,b,c}\le0\). For the others take the exact integer \(H=\lfloor\sqrt{R_{a,b,c}}\rfloor\). Then every coefficient vector in the cell and with fourth coordinate between 0 and \(H/N\) lies in the Euclidean unit ball by squared absolute-coordinate comparison.

Next find the smallest positive integer \(h\le H\) for which integer coefficient vector \((a,b,c,h)\) passes (5); if none exists set h=H+1. For b,c≥0 set h=0 instead. Since the polynomial is pointwise nondecreasing in each coefficient for x≥0, this test is monotone in d, and a binary search over positive d suffices. If \(h\le H\), every vector in
\[
                     C_{a,b,c}\times[h/N,H/N]
\]
represents a nonnegative polynomial on x≥0: its coefficients are coordinatewise at least those of the certified endpoint polynomial \((a,b,c,h)/N\). For the special h=0 case its lower endpoint is coefficientwise nonnegative. The column is also in the unit ball. Since distinct cells overlap only in volume-zero boundaries, their total volume gives the exact lower bound
\[
 V_3\ge N^{-4}\sum_{a,b,c:R_{a,b,c}>0}\max(H-h,0).
\tag{6}
\]

The portable integer-only certificate below uses NumPy vectorization. Its only floating operation seeds the integer square root H, validated by the exact assertions \(H^2\le R<(H+1)^2\) before any use. All cubic decisions and the volume count use exact integer arithmetic. Signed int64 suffices: \(|T|\le38N^3\), so \(T^2\le38^2N^6<2^{63}\), and \(|D|\le4N^2\) implies \(4\max(D,0)^3\le256N^6<2^{63}\) at N=256. Sphere comparisons are much smaller. Each positive binary-search lower endpoint is independently checked by the exact test (5), and the accumulated total uses Python integers. Even if some lower endpoint were not minimal, success of this direct check suffices for a lower volume estimate.

Exact returned count:
\[
 \sum\max(H-h,0)=3\,944\,043\,191 .
\]
The final rational comparison is
\[
 3\,944\,043\,191\cdot5607-5137\cdot256^4
             =51\,003\,172\,385>0.
\]
Together with (4)–(6) this proves the theorem.

## 5. Scope and verification

Actual primary BCK arXiv:2402.04508 printed p.8 Conjectures 5.7/5.8 and Section 6 were directly reopened. The conjecture refuted here is precisely the unnormalized inequality for positive integers n,k with k≥2n, as literally stated. No claim for a variant restricted to n≥2 or for monotonicity of normalized Gaussian angles is made. Our affirmative normalized-limit Conjecture 5.8 persistence companion is mathematically independent.

Exact certificate file `diagnostic.py`, also reproduced below. The independent proof and source checks are recorded below.

```python
import numpy as np

# All operations in the test and volume count are exact signed int64 or
# Python integers. The initial sqrt only seeds an integer square root;
# its output is certified by exact integer squares before any use.
N=256
b,c=np.meshgrid(np.arange(-N,N,dtype=np.int64),
                np.arange(-N,N,dtype=np.int64),indexing='ij')
bb=np.maximum(abs(b),abs(b+1))
cc=np.maximum(abs(c),abs(c+1))
S=bb*bb+cc*cc
mask=S<N*N
b=b[mask]; c=c[mask]; S=S[mask]
count=0

def cubic_nonnegative(a,b,c,d):
    # Caller uses d>0. Return exact nonnegativity on x>=0.
    # If all a,b,c,d nonnegative, obvious. Otherwise derivative minimum.
    D=c*c-3*b*d
    T=27*a*d*d-9*b*c*d+2*c**3
    return (((b>=0)&(c>=0)) | (D<=0) |
            ((T>=0)&(T*T>=4*np.maximum(D,0)**3)))

for a in range(N):
    R=N*N-(a+1)**2-S
    mask=R>0
    B=b[mask]; C=c[mask]; R=R[mask]
    H=np.sqrt(R).astype(np.int64)
    H-=H*H>R
    H+=(H+1)*(H+1)<=R
    assert np.all((H*H<=R)&(R<(H+1)*(H+1)))
    # hi is a sentinel H+1 or a certified positive integer lower endpoint.
    # Binary search only over positive integer d (conservative at d=0).
    lo=np.zeros_like(H); hi=H+1
    for _ in range((N+2).bit_length()):
        v=hi>lo+1
        md=(lo+hi)//2
        ok=cubic_nonnegative(a,B,C,np.maximum(md,1))
        hi=np.where(v&ok,md,hi)
        lo=np.where(v&~ok,md,lo)
    assert np.all(hi==lo+1)
    ok=(hi<=H)
    if np.any(ok):
        assert np.all(cubic_nonnegative(a,B[ok],C[ok],hi[ok]))
    # d=0 allowed for the coefficientwise positive cells.
    hi=np.where((B>=0)&(C>=0),0,hi)
    count+=int(np.maximum(H-hi,0).sum())

assert count==3944043191
assert count*5607>5137*N**4
print("PASS",N,count,N**4,count*5607-5137*N**4)
```


### Independent audit receipt
Director and prior-review mathematical cold HARD, consistent with the exact analytic quadratic bound and integer cubic column certificate. Independent prior-review execution of the actual checker returned PASS 256 3944043191 4294967296 51003172385, matching the independent author run. Current broad BCK author and title aliases plus exact Conjecture 5.7 searches found the actual primary source and no subsequent resolution; the live raw WRS14,045/AIRR5,372 title/abstract gate at 10:27 UTC was clear. Director's separate exact Python replay also returned the identical PASS 256 3944043191 4294967296 51003172385. No mathematical changes. Final proof accepted with these independent exact and mathematical receipts.