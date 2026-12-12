# The unsigned central sign flip is nonzero for multiplier three

This closes the \(s=0\) case in the [integer-root note](three-integer-roots-783.md). Let \(p\ge5\) be prime, \(P=p^q,\ U=P/p\), \(q\ge1\). For integer \(m\ge2\) put
\[
 b_T(k)=2^{-(3T-1)}\binom{3T-1}k,\quad
 L_T=\sum_{k=0}^{3T-1} b_T(k)^m,\quad O_T=\sum_{k=0}^{T-1} b_T(k)^m,\quad
 W_T=4O_T-L_T .
\]
Then **\(W_P\ne W_U\)**. More precisely \(W_P>W_U\) except \((p,q,m)=(5,1,2)\), where \(W_P<W_U\). The sum \(W_T\) weights the outer blocks positively and the central block negatively, corresponding precisely to \(s=0,\eta=-1\). Only \(s=1,\eta=+1\) remains unresolved for positive integers.

## Uniform bound for \(U\ge5\)

Write \(N=3U-1,\ h=N/2,\ x=b_U(h),\ c=b_U(U-1)\). For \(0\le t\le1\) and \(m\ge2\), put \(A=(1+t^m)/2\). Monotonicity of the power means gives \(A\ge((1+t^2)/2)^{m/2}\). Thus
\[
 A-\left(\frac{1+t}{2}\right)^m
 \ge A\left[1-\frac{(1+t)^2}{2(1+t^2)}\right]
 \ge \frac{(1-t)^2}{8}.
\]
The normalized probabilities at row \(N+1\) are averages of adjacent row-\(N\) probabilities, extended by zero. Sum their Jensen gaps and retain the single pair \(x,b_U(h-1)\) with ratio \(t=N/(N+2)\). Adding more fair flips can only decrease the unsigned moment; hence \(L_U-L_P\ge x^m/[2(3U+1)^2]\). Since \(O_P\ge0\) and \(O_U\le Uc^m\), a sufficient strict comparison is
\[
                       8U(3U+1)^2(c/x)^m<1. \tag{1}
\]
Put \(J=(U+1)/2\). The ratio \(c/x=\prod_{j=1}^J(h-j+1)/(h+j)\le \exp[-J^2/(h+J)]=\exp[-(U+1)^2/(8U)]\), by \(1-t\le e^{-t}\). Thus for all \(m\ge2\) the left side of (1) is at most \(128U^3e^{-U/4}\), decreasing for \(U\ge100\) and below 1 at 100 (use \(e>5/2\)). For all odd \(5\le U<100\), the [exact checker](verify-three-unsigned-flip-783.cjs) certifies (1) at \(m=8\) by integer powers; thereafter it persists since \(c/x<1\). In the remaining range \(2\le m\le7\), enumerate the prime powers \(5\le U<100\) of primes \(p\ge5\). If (1) fails, direct comparison after clearing powers of 2 proves strict positivity; there are 31 direct tests.

## Bottom depth \(U=1\)

Here \(W_1=2(1/4)^m-(1/2)^m<0\), with modulus at least \(2^{-m-1}\). Put \(x_P=\max_k b_P(k)\). Then \(|W_P|\le L_P\le x_P^{m-1}\) since the probabilities sum to one. The central probability for even binomial row index \(n\) decreases when \(n\) increases by two (the ratio is \((n+1)/(n+2)\)). Exact values give \(x_5<1/4\) and \(x_{15}<1/8\). Hence \(|W_P|<|W_1|\) if \(m\ge3\) or \(P\ge15\). The remaining \(m=2,\ P=5,7,11,13\) cases are direct integer comparisons. The first is negative rather than positive, with cleared difference \(-1990268\); the other three are positive. Thus none is zero.
