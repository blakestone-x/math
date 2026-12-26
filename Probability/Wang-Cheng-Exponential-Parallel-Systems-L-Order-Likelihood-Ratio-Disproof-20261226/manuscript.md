# The Wang–Cheng l-order conjecture for exponential parallel systems is false
Internally audited research manuscript, 26 December 2026. Primary source Jiantian Wang and Bin Cheng, *Likelihood ratio ordering for parallel systems with exponential components*, Communications in Statistics – Theory and Methods 51(19) (2022), 6741–6759, published online Jan 6 2021, DOI 10.1080/03610926.2020.1866205, publicly accessible author PDF https://www.columbia.edu/~bc2159/LR5.pdf, Eq. (2) on PDF p3 and §3 discussion. The authors conjecture that their l-order on vectors of exponential rates implies likelihood ratio order of the corresponding parallel-system lifetimes, proving the claim for n≤5 and reporting numerical support up through n≤10. We give a complete counterexample in finite dimension, even when the two rate vectors differ by the same positive increment in every coordinate, and an analytic family of counterexamples.

## 1. Exact question and result

For a vector λ=(λ_1,...,λ_n) of positive rates in nondecreasing order, let T_λ=max_i X_i, where the X_i are independent exponential variables with rates λ_i. Let F_λ and f_λ be its CDF and density. For vectors λ,μ of the same size, the source says λ is l-larger than μ if μ−λ is a positive linear combination of basic l-vectors. A basic vector has first entry 1, entries in {0,1} up to some cut index and in {0,−1} afterward, and at least as many +1 entries as −1. In particular the all-one vector is a basic l-vector (cut index n), so for every δ>0 the pair λ, μ=λ+δ1 meets the source's hypothesis. Both sorted orders remain intact.

The conjecture Eq. (2) asserts T_λ≥_lr T_μ, i.e. f_λ(t)/f_μ(t) is nondecreasing in t>0, whenever λ is l-larger than μ. We disprove it. This is a failure of likelihood ratio order itself, not merely of the sufficient reversed-hazard monotonicity condition used in the source proof. Ordinary stochastic ordering still holds for the constructed pairs by coordinatewise rate increase and direct independent coupling.

Theorem. Fix any a>0, and for large x>a let m=m(x) be a positive integer with
\[
 m\,\frac{x}{e^x-1}\longrightarrow \frac{a}{e^a-1}.
\]
For instance take m the nearest integer to the positive ratio of the two displayed functions. There exist arbitrarily large finite x and, for each sufficiently large such x, a positive δ for which the rate vectors
\[
 \lambda=(a,x,\ldots,x),\qquad
 \mu=(a+\delta,x+\delta,\ldots,x+\delta),
\]
of length m+1 violate the conjecture. An explicit finite example is
\[
 a=\log 2,\quad x=32\log 2,\quad m=2^{27},\quad
 \delta=\log(1025/1024).
\]
At time t=1 its exact log-density slope satisfies
\[
 \frac1{10000}<\left.\frac{d}{dt}\log f_\mu(t)\right|_{1}
                  -\left.\frac{d}{dt}\log f_\lambda(t)\right|_{1}
                  <\frac1{4000}.
\]
Thus n=134,217,729 is one explicit finite counterexample. This n is not claimed minimal; small dimension cases established by the source are unaffected.

## 2. Density derivative and asymptotic mechanism

Independence gives F_λ(t)=∏_i(1−e^{-λ_i t}) for t>0, and
\[
 f_\lambda(t)=F_\lambda(t) \sum_i\frac{\lambda_i}{e^{\lambda_i t}-1}.
\]
Define for z>0
\[
 b(z)=\frac{z}{e^z-1},\qquad d(z)=z+b(z)=\frac{z e^z}{e^z-1}.
\]
Writing vectors x_i=λ_i t, the reversed hazard function is t^{-1}∑ b(x_i), and its derivative with respect to time is −t^{-2}∑ b(x_i)d(x_i) (λ_i are fixed for this derivative). Therefore for t=1,
\[
 L(\lambda):=\left.\frac{d}{dt}\log f_\lambda(t)\right|_{t=1}
       =S-U,\qquad S=\sum_i b(\lambda_i),
 \qquad U=\frac{\sum_i b(\lambda_i)d(\lambda_i)}{S}.                 (1)
\]
All terms finite and positive where required; f itself strictly positive and smooth for t>0.

Differentiate (1) with respect to a single rate at a vector y, keeping t fixed at1. With b_i=b(y_i), d_i=d(y_i), and d'_i=1+b'_i, this gives
\[
 \frac{\partial L}{\partial y_i}
 =b'_i\left(1+\frac{U-d_i}{S}\right)-\frac{b_i(1+b'_i)}{S}.        (2)
\]
This derivative of the full log-density slope, rather than of the quotient U alone, is critical to establishing actual LR failure.

Fix a>0 and write B=b(a)>0, A=b'(a). As x→∞, b(x)~x e^{-x}, b'(x)/b(x)→−1, d(x)/x→1, d(a)/x→0. For m=m(x) with m b(x)→B, at λ=(a,x^m) we have S→2B and U/x→1/2. From (2), the contribution of the first rate to the directional derivative along the all-one vector, divided by x, tends to
\[
 \frac{A}{4B}.
\]
The sum of the contributions of the m other coordinates, divided by x, tends to 1/4: indeed m b'(x)→−B, (U−d(x))/x→−1/2, and the remaining undivided contributions m b'(x) and m b(x)(1+b'(x))/S are bounded. Consequently
\[
 \lim_{x\to\infty}\frac1x
 \left.\frac{d}{d\delta}L(\lambda+\delta\mathbf 1)\right|_{\delta=0}
 =\frac{A+B}{4B}
 =\frac{e^a-1-a}{4a(e^a-1)}>0.                                  (3)
\]
The last identity is direct: b+b'=(e^a-1-a)/(e^a-1)^2, and strict positivity follows e^a>1+a. Hence for all sufficiently large finite x the directional derivative is positive. By differentiability in δ, choose sufficiently small δ>0 such that L(μ)>L(λ), with μ=λ+δ1. Then at t=1,
\[
 \frac{d}{dt}\log\frac{f_\lambda(t)}{f_\mu(t)}=L(\lambda)-L(\mu)<0.
\]
The smooth positive density ratio decreases on a nonempty neighborhood of1, contradicting LR order. Since λ is l-larger than μ, this disproves Eq. (2), and yields an entire counterexample family for every fixed a>0.

## 3. Explicit finite pair and exact certificate

Choose a=ln2, x=32a, q=2^32, m=2^27=q/32, and δ=ln(1025/1024). Then the respective rate exponentials are exact rationals:
\[
 e^a=2,\quad e^x=q,\quad e^{a+\delta}=2r,\quad
 e^{x+\delta}=qr,\quad r=1025/1024.
\]
Consequently in (1) the b's are positive linear functions of the two logarithms with exact rational coefficients. The following small standalone Python 3 certificate uses only integer/rational arithmetic and interval operations; it establishes the displayed strict bounds without floating arithmetic, matrix operations, or enumerating all n components. For the logarithms, use y=(R−1)/(R+1) for R>1 and the convergent power series
\[
 \log R=2\sum_{j=0}^\infty\frac{y^{2j+1}}{2j+1}.
\]
The tail after K terms is strictly below 2 y^{2K+1}/[(2K+1)(1−y²)], from bounding each denominator by 2K+1. This identity follows from integrating the geometric expansion of 2/(1−y²) between 0 and y, and the tail bound is a direct positive series sum. All divisions in the interval code are by strictly positive intervals, as asserted.

```python
from fractions import Fraction as Q

def pt(x):
    return (Q(x), Q(x))

def add(a, b):
    return a[0]+b[0], a[1]+b[1]

def sub(a, b):
    return a[0]-b[1], a[1]-b[0]

def mul(a, b):
    vals = [x*y for x in a for y in b]
    return min(vals), max(vals)

def div(a, b):
    assert b[0] > 0
    return mul(a, (1/b[1], 1/b[0]))

def log_interval(R, K):
    y = (R-1)/(R+1)
    assert 0 < y < 1
    y2 = y*y
    p = y
    lower = Q(0)
    for j in range(K):
        lower += 2*p/(2*j+1)
        p *= y2
    upper = lower + 2*p/((2*K+1)*(1-y2))
    return lower, upper

m = 2**27
q = Q(2**32)
r = Q(1025,1024)
a = log_interval(Q(2), 16)
delta = log_interval(r, 4)
x = mul(pt(32), a)

def L(a, x, e_a, e_x):
    b1 = div(a, pt(e_a-1))
    b2 = div(x, pt(e_x-1))
    d1 = add(a, b1)
    d2 = add(x, b2)
    S = add(b1, mul(pt(m), b2))
    U = div(add(mul(b1,d1),mul(pt(m),mul(b2,d2))),S)
    return sub(S,U)

old = L(a,x,Q(2),q)
new = L(add(a,delta),add(x,delta),2*r,q*r)
D = sub(new,old)
assert D[0] > Q(1,10000)
assert D[1] < Q(1,4000)
print("Exact finite counterexample PASS")
```

The certificate is an optional explicit instantiation of the independent analytic disproof (3), which already proves the theorem without computation. Equivalent exact rational interval arithmetic has been executed in JavaScript BigInt and both strict inequalities passed; decimal visualization of the enclosed difference was approximately 0.000207085819778–0.000207085819779, not used in the proof. The Python code above is given for independent reproduction. No external proof system or peer review claimed.

## 4. Originality and scope
Source exact author PDF p2 defines basic l-vector and l-larger orientation (μ−λ in its cone), p3 Eq. (2) states the conjecture explicitly for general n and notes the paper's proof n≤5, §3 p7 repeats it as open. The all-positive vector is explicitly covered by its definition; no crossing, zeros, negative rates, or non-independent samples in our counterexample. This is a disproof of the general theorem, not of the proved restricted dimensions. The source's use of monotonicity of U to imply a reversed-hazard condition is prior; our density identity uses the full difference S−U and shows directly that its LR conclusion fails in an all-increment direction. The behavior is caused by a large collection of fast components whose total reversed hazard remains comparable to a single slow component. No assertion that the likelihood ratio order fails for typical n or every common increment.

Conventional primary and prior searches December 26, 2026 used exact title, DOI, author names plus l-order conjecture, all-component LR order exponential maxima, and indexed query for later proof/counterexample. Results returned the source's limited result, related prior two-component or majorization theorems, and no matching disproof or later general answer. Internal exact author/title query returned zero matching research packets. Specialist archive priority not established; no first-priority or external peer-review claim. No external publication or edits.
