# Fixed rational ascent weight: a sharp length-series dichotomy

Companion to the exact frozen theorem `freeze.md` (19398 bytes, SHA-256 0bc5aa01b80ba0ecdbc9f9cff34c3f5e996135fcf7c3baffe9f86dc2e618561e). All definitions of G(z,q), primitive P(x,q), P_k(x), length saddle a,b,u,v,Lambda and cone exponent p are as there.

THEOREM. For every nonnegative rational q0, the length series z -> G(z,q0) is D-finite if and only if q0=0 or q0=1. In those two exceptional cases it is algebraic: q0=0 gives G(z,0)=1/(1-z), and q0=1 is the earlier proved algebraic scalar A202062 enumerator. In all other positive rational cases it is not D-finite over C(z). Together with the first theorem this establishes the bivariate non-D-finiteness and both rational coordinate-specialization behaviors. It gives no claim for negative q0 or arbitrary real irrational q0.

## 1. Critical length and singular exponent at every positive ascent weight
Fix a real q0>0. For positive x, a=a(x) in (0,1/2) is the unique solution of x=a^3/(1-2a), with b=1-a. Using the previous definitions, simplify the tilted inventory:
    Lambda(x) = (x u + x^2 v/(1-b))/(1-a)
              = x(1+x)/(b(1-2a))
              = a^3(1-a-a^2)/(1-2a)^3.
Here u=(1+x)/b, v=u/a, and 1+x=(1-a)(1-a-a^2)/(1-2a). The middle expression shows that Lambda is continuous and strictly increasing in x because x increases strictly with a, its numerator increases and denominator decreases. It tends to 0 at x=0 and to infinity at infinity. Thus a unique x_c>0 satisfies q0 Lambda(x_c)=1. Put p_c=pi/arccos(1/(2 sqrt(b(x_c)))).

By the proven coefficient bound at the fixed x_c,
    q0^k P_k(x_c) = Theta(k^{-1-p_c}).
For x<x_c the positive series sum_k q0^k P_k(x) converges (indeed P_k(x)<=P_k(x_c)); for x>x_c it diverges because the preceding theorem at x gives growth q0 Lambda(x)>1. These sums agree with the ordinary primitive length series P(x,q0) by nonnegative term rearrangement: each fixed length has only finitely many ascent counts. Its radius of convergence as a series in x is therefore x_c. No uniform-in-x version of the cone limit theorem is needed.

Take an integer m>p_c and let r=x/x_c in (0,1). Every primitive word with k>=1 ascents has length ell between k+1 and 3k (the lower bound is because at most one ascent per adjacent pair). For fixed m and all k>=2m, the falling factorial (ell)_m lies between positive multiples of k^m and r^ell lies between r^{3k} and r^{k+1}. Thus writing P_k(x)=sum_ell p_{k,ell} x^ell with nonnegative integer coefficients, the positive length-derivative summand satisfies
   c k^m r^{3k} P_k(x_c) <= x^m P_k^{(m)}(x) <= C k^m r^{k+1} P_k(x_c)
for k>=2m. The finitely many other k contribute bounded polynomials. Sum after multiplying by q0^k, using the same power-series comparison as in the first proof. Since 1-r^3 is comparable to 1-r as r↑1, both bounds give
   F(x)=x^m (d/dx)^m P(x,q0) = Theta((1-x/x_c)^{p_c-m})
as x↑x_c.

If q0 is positive rational, coefficients of P(x,q0) are rational with common denominator through length n dividing d^n, where d is the denominator of q0, since k<=ell-1; exponential growth is guaranteed by the positive radius x_c (or evaluate the convergent generating series at x_c/2). So if the series were D-finite over C(x), it would be D-finite over Q(x) by rational linear algebra and hence a G-function. Its derivative F then has the rational-Frobenius-exponent property from the first proof. Therefore a necessary condition for D-finiteness is p_c rational. To prove non-D-finiteness it remains to classify which positive rational q0 give rational p_c. The irrational power bound is enough, without an exact amplitude.

## 2. Exact cyclotomic exclusion: only q0=1 can give rational angle
Let c=1/(1-a(x_c)) in (1,2). In terms of c, the inventory is
    Lambda = ((c-1)^3(-c^2+3c-1))/(c^2(2-c)^3)=N(c)/D(c).
At the critical length Lambda=1/q0, rational if q0 is rational. The nonzero polynomial N(c)-Lambda D(c) has degree at most 5 and rational coefficients (it is nonzero by evaluating at c=1). Hence deg_Q(c)<=5.

If p_c=pi/gamma is rational, gamma/pi is rational, so zeta=exp(2i gamma) is a root of unity with exact order n>=3 and c=2+zeta+zeta^{-1}. Its minimal polynomial degree is phi(n)/2. The complete list of n with phi(n)<=10 is
   1,2,3,4,5,6,7,8,9,10,11,12,14,15,16,18,20,22,24,30.
For an elementary check, every prime factor l of n satisfies l-1<=10, so l in {2,3,5,7,11}; its exponent is at most 4,2,1,1,1 respectively. Enumerate these 120 exponent tuples and retain those whose product of prime-power totients is <=10. Also gamma lies strictly between pi/4 and pi/3, hence zeta has primitive angle 2pi r/n with 1/4<r/n<1/3. Restricting the list to such primitive r leaves exactly n=7,10,11,15,16,18,22,24 (with r=2,3,3,4,5,5,7,7 respectively).

In the table below variable C stands for c; f is its monic minimal polynomial, and L is the unique reduced remainder of the rational expression N(C)/D(C) modulo f (the denominator is invertible because actual c in (1,2), f irreducible). All rows are finite exact rational identities:

n | f(C) | L(C)
7 | C^3-5C^2+6C-1 | 1
10 | C^2-5C+5 | (2C-2)/5
11 | C^5-9C^4+28C^3-35C^2+15C-1 | 3C^4-24C^3+62C^2-57C+17
15 | C^4-9C^3+26C^2-24C+1 | C^3-3C^2-17C+54
16 | C^4-8C^3+20C^2-16C+2 | -C^3/4+2C^2-9C/2+3
18 | C^3-6C^2+9C-3 | -C^2+14C/3-2
22 | C^5-11C^4+44C^3-77C^2+55C-11 | -35C^4/11+304C^3/11-76C^2+69C-15
24 | C^4-8C^3+20C^2-16C+1 | -C^3+9C^2-25C+21

For reproducibility, each f is certified by the identity Z^{deg f} f(2+Z+Z^{-1})=Phi_n(Z), where Phi_n is the standard cyclotomic polynomial. This follows by multiplying the linear factors for the real conjugates, and the explicit identities are checked in the accompanying `verify_cyclotomic.py` with integer/rational polynomial arithmetic. Each displayed L satisfies N-D*L=0 modulo f, also directly checked. Since every displayed L except n=7 is nonconstant of degree strictly below deg(f), evaluating at c cannot be rational in those cases (otherwise f would divide a nonzero polynomial of smaller degree). The only rational Lambda on the list is 1, corresponding to n=7 and q0=1. Conversely n=7,r=2 gives gamma=2pi/7 and Lambda=1 by the same exact identity, consistent with the known unrefined critical exponent p_c=7/2. Thus for every rational q0>0 other than 1, p_c is irrational (indeed transcendental by Gelfond-Schneider as before, since cos gamma algebraic).

## 3. Conclusion and nonnegative rational dichotomy
For rational q0>0 other than 1, the divergent length derivative in Section1 therefore has irrational logarithmic power exponent, violating the G-function regular singularity rational-exponent theorem exactly as in the first proof. Hence P(x,q0) is not D-finite over C(x). If G(z,q0) were D-finite, its rational substitution G(x/(1+x),q0)=P(x,q0) would be D-finite: repeated differentiation via the chain rule expresses derivatives of the substituted function in the finite span of substituted derivatives of the original function, over C(x); the rational substitution is nonconstant and invertible. Contradiction. For q0=0 only the empty and all-zero words have no strict ascents (the first letter is 0 and any positive letter would have first ascent), yielding G(z,0)=1/(1-z). For q0=1 the prior all-length A202062 algebraic solution stands. This proves the complete classification over nonnegative rational ascent weights.
