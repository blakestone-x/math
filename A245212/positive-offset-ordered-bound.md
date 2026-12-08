# Ordered support bound from positive-offset floors

Keep the hypotheses and notation of the [positive-offset theorem](positive-offset-floors.md): first prime \(p\ge29\), \(a=p+j\), \(K=j+1\), \(b_*=\lfloor p/K\rfloor\ge4\), and at the endpoint \(B=b_*+1,\ w=p-1,\ d=w(p\bmod K)+K,\ N=(a+1)Bw^2\). Write \(H,S,W,\Delta=W-H\) for the exact endpoint prefix coefficients and let \(F\) be any certified lower bound on the two remaining exponent-factor product \(CD\), at least \(F_0=1+\lfloor pw/d\rfloor\). Then every possible second prime satisfies
\[
 q+1<
 \frac{2(N+1)NF}{(N+1)(Fd-pw)-26F}.
\]
The denominator is positive. In particular, taking \(F=F_0\) gives the uniform elementary estimate \(q<(200/99)p^4(p+1)\), with no local powers or prime search required to obtain it.

**Proof.** In the floor theorem's exact notation \(Z=p(Bw-1)+G/X\), one has \((N+1)Z<26t\). Put \(D_0=Fd-pw\ge1\) and \(T=FW/(F\Delta-S)\). Clearing the common \(w^2/X\) gives
\[
 T=\frac{NF t}{D_0 t-FZ+pw+Jw/X}
 <\frac{(N+1)NF}{(N+1)D_0-26F}.
\]
For positivity, at \(F=F_0\le p\) one has \(26F_0/(N+1)<1/100\) since \(N\ge5(p+2)(p-1)^2\), and increasing \(F\) increases \(D_0-26F/(N+1)\). For any actual product \(CD\ge F\), the normalized local factors are strictly below \(q/(q-1)\) and \(r/(r-1)\) in each variable. Consequently \((FH+S)qr>FW(q-1)(r-1)\). Since \(r/(r-1)\) decreases and \(r\ge q+2\), this implies
\[
 (FH+S)q(q+2)>FW(q-1)(q+1).
\]
Its positive root in \(q\) is \(T-1+\sqrt{T^2-T+1}<2T-1\), because \(T>1\). This proves the rational estimate. At \(F=F_0\), \(D_0\ge1\) and \(N<2p^3 B\), \(B\le(p+1)/2\), give the stated polynomial bound.

If \(p\equiv1\bmod K\), the nominal mixed crossing simplifies further: \(d=w+K=KB\) and \(N/d=(a+1)w^2/K\) is an even integer, since \(K\mid w\). Hence an actual odd second prime is at least \(1-1/d\) from the mixed crossing.

At \(a=33,p=29,b=5\), \(F=14\) by parity and the rational estimate gives \(q\le5420\), identical to the exact integer startup cutoff. At \(a=33,p=31,b=10\), \(F=30\) and it gives \(q\le336612\); the exact ordered bound is \(q\le336598\). The [checker](verify_v2_thirtythree_three_odd_primes.js) verifies the prescribed endpoint floors and exact startup bounds directly.
