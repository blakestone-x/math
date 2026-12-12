# The exact least period of A213507 at every modulus

Let C_j be the Catalan numbers and define a_n by the exponential generating function A(x)=exp(sum_{j>=1} C_j x^j/j), as in [Hanna's OEIS entry](https://oeis.org/A213507). The least positive pure period modulo k is 1 for k=1,2; it is k for even k>=4 and 2k for odd k>1. The exact primes below 100 dividing no term are precisely the eleven listed in the entry's nondivisibility conjecture. This does not classify all prime nondivisors. Hanna's eleven-prime claim was already formally proved in [merged Lean PR #68305](https://github.com/lefttosolve2/open-math-agents/pull/68305) ([accepted proof commit](https://github.com/lefttosolve2/open-math-agents/commit/90a32bf211b282ac3dcca170d7ba3eb2672c39fb)). The contribution here is the exact least period at every modulus; the nondivisibility census is a separate replay and does not claim a new solve.

**Recurrence.** Write C=1+xC^2 and u=C-1. Then A=(1+u)^2 exp(-u): its logarithmic derivative is (C-1)/x=C^2 and its constant is 1. With g=C^2=(1-2x-sqrt(1-4x))/(2x^2), direct differentiation gives
x^2(1-4x) A''=(1-8x+14x^2)A'+(6x-1)A.
Extract exponential coefficients to get a_0=a_1=1 and
a_(n+1)=P(n)a_n-Q(n)a_(n-1), P(n)=n^2+7n+1, Q(n)=2n^2(2n+1), n>=1.
In particular a_2=3 and a_3=17.

**Bala's upper bound, directly.** In the formal residue for [x^n]A(x), change variables by x=u/(1+u)^2. The factor x^(-n-1) dx becomes u^(-n-1)(1-u)(1+u)^(2n-1) du. This gives
`a_n=n! [u^n](1-u)(1+u)^(2n+1) exp(-u)`.
For n=k>=1 all exponential terms of degree j<k contribute multiples of k, since k!/j! is divisible by k. The degree-k term contributes (-1)^k, so a_k=(-1)^k mod k. At n=k the recurrence has coefficients 1,0 modulo k, so a_(k+1)=a_k mod k. Since both coefficients are integer polynomials, induction from these two consecutive values proves a_(n+k)=(-1)^k a_n mod k for every n>=0.

**Sharpness.** For an odd prime p the least period divides 2p. It cannot divide 2 since a_2-a_0=2, nor divide p since a_p=-1 mod p. Thus it is 2p. Modulo 2 the sequence is constant. Modulo 4 the upper bound is 4, and a_2-a_0=2 excludes period 2.

For any true period T modulo p^e that is a multiple of p, suppose v_p(T)<e. At n=T subtract a_1=a_0 and replace a_T,a_(T+1) by a_0,a_1 modulo p^e. This gives
0=(P(T)-P(0))a_0-Q(T)a_(T-1) mod p^e.
Divide by T and reduce modulo p (meaning cancel its p-part and invert the remaining unit). Polynomial differences divided by T reduce to derivatives, and Q(T)/T=0 mod p. Consequently 7=P'(0)a_0=0 mod p.
Repeat at n=T+2 and subtract the n=2 recurrence; dividing similarly yields 0=P'(2)a_2-Q'(2)a_1=11*3-56=-23 mod p. No prime divides both 7 and 23. Hence p^e divides T.

Every period modulo an odd prime power reduces to a multiple of 2p, hence contains both 2 and p^e. Every period modulo 2^e for e>=2 reduces to a multiple of 4, hence contains 2^e. These match the upper bounds. The least period modulo a composite is the least common multiple of the prime-power periods by CRT, giving the stated formula.

**Nondivisibility.** The half-period formula makes a prime p a divisor of some term if and only if one of its first p values vanishes. The supplied standard-library checker uses the defining EGF recurrence a_(n+1)=sum_(j=0)^n (n)_j C_(j+1) a_(n-j) independently of the order-two recurrence. It reports each first zero or the nonzero product of all first p residues for every prime up to 100. For the latter primes this proves nondivisibility at all indices, not just through the computation cutoff. This also avoids the subscript typo C_n instead of C_(j+1) in the displayed formula on OEIS (the entry's Maple code uses the correct subscript).

**Credit and scope.** [OEIS A213507](https://oeis.org/A213507) credits Paul D. Hanna (sequence), Vladimir Kruchinin (equivalent EGF), and Peter Bala (shift congruence, Aug 16 2026); see also [Bala's periodic-sequences paper](https://oeis.org/A047974/a047974_1.pdf) and [Catalan/tree-function note](https://oeis.org/A213507/a213507.pdf). The accepted Left to Solve proof proves the prime nondivisibility statement using a prime-block congruence; it does not state the exact least period for all moduli. No priority claim or external submission. The reported certificates are ordinary mathematics and Python integer arithmetic, not Lean.
