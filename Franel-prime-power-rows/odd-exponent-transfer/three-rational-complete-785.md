# Complete rational-zero classification for multiplier three

Let $p\ge5$ be prime, $P=p^q$, $U=P/p$, with $q\ge1$, and let $\Delta_e(z)$ be the full-row transfer for multiplier $a=3$ defined in the [integer-root note](three-integer-roots-783.md). The exponent branch $e$ is taken modulo $p-1$.

**Theorem.** For every $p,q,e$ in this scope, its rational zeros in $\mathbb Z_p$ are exactly
$$
\{0:\ e\text{ is odd}\}\quad\cup\quad
\{1:\ (-2)^{e-1}\equiv1\pmod p\}.
$$
In particular no rational root other than 0 or 1 occurs at any depth. Combine this with [batch 781](first-two-even-rational-781.md) for the first two multipliers. Nothing here classifies irrational $p$-adic roots or general multipliers.

## 1. The remaining integer phase

Batch 783 gives the exact tests at $m=0,1$, excludes negative integers, and for $m\ge2$ reduces the question to $s=1,\eta=1$, meaning that $e-m$ is odd and $\omega(2)^{e-m}=1$. This phase requires odd multiplicative order of 2 modulo $p$. The [previous alternating comparison](three-alternating-flip-783.md) leaves only $U>1$ and $5\le m<(3U+1)\lceil\log_2(6U)\rceil$.

Use its notation $n_T=3T-1$, $b_T(k)=2^{-n_T}\binom{n_T}k$, $O_T=\sum_{k<T}(-1)^k b_T(k)^m$, $L_T=\sum_{k\le n_T}(-1)^k b_T(k)^m$, and $W_T=4O_T-L_T$. We show $W_P\ne W_U$. For odd $T$, the increasing first-block probabilities and the positive terminal sign give $0\le O_T\le c_T^m$, where $c_T=b_T(T-1)$. As proved before, $c_T$ decreases with $T$. Also
$$
 c_T\le \gamma^{n_T},\qquad \gamma=3/2^{5/3}<189/200.
$$
Indeed, relative to the probability of the same index in the binomial law with success probability $1/3$, the fair probability has factor $(3/4)^{n_T}2^{T-1}=2^{-2/3}\gamma^{n_T}$, and the biased probability is at most 1.

### Uniform Fourier lower bound for $U\ge450$

Write $J_T=|L_T|=F_{n_T}^{*m}(\pi)$ on the circle with normalized measure, where $F_n(t)=\cos(t/2)^n$. Put $c_m^*=\cos(\pi/(2m))$. For any arguments $t_1,\dots,t_m\in[-\pi,\pi]$ with sum congruent to $\pi$, the product of $\cos(t_i/2)$ is at most $(c_m^*)^m$: sum of absolute arguments is at least $\pi$ and $\log\cos(t/2)$ is decreasing and concave for $0\le t<\pi$. Thus, with $D=n_P-n_U>0$,
$$
 J_U-J_P\ge(1-(c_m^*)^{mD})J_U>\frac{J_U}{m+1}.
$$
For the last step use $\cos x\le e^{-x^2/2}$, $\pi^2D/8>1$, and $e^{1/m}\ge1+1/m$.

For the lower bound on $J_U$, set $w=1/200$ and restrict the first $m-1$ integration arguments to $\pi/m+[-w,w]$, retaining those whose deviations sum to a point in $[-w,w]$. The proportion retained is at least $1/(m-1)>1/m$. In detail, a sum of independent uniform deviations on $[-w,w]$ is symmetric and unimodal: convolution with a uniform preserves this by differentiating its interval-average formula on $x\ge0$. The central interval of length $2w$ therefore has maximal mass among such intervals, and $m-1$ intervals of length $2w$ cover the support. The last angle is $\pi/m$ minus the summed deviation. So every angle has absolute value at most $\pi/5+w$ and every cosine is strictly greater than $19/20$. For an exact numerical check, use $\pi<22/7$ and the alternating Taylor lower bound $1-x^2/2+x^4/24-x^6/720$ at $x=22/70+1/400$. Also $w/\pi>1/629$. Hence
$$
 J_U>\frac{(19/20)^{m n_U}}{m\,629^{m-1}}.
$$
For $U\ge450$ we have $(190/189)^{n_U}>1000$ (check at $n_U=1349$ by integer powers). Combining the bounds gives
$$
 \frac{J_U-J_P}{c_U^m}>
 \frac{1000^m}{m(m+1)629^{m-1}}>4 .
$$
The last ratio exceeds 4 at $m=5$ and increases thereafter, since its consecutive ratio is $1000m/(629(m+2))>1$. The signed alternating difference satisfies $|L_U-L_P|\ge J_U-J_P$, whereas $4|O_U-O_P|\le4c_U^m$. Equality of the $W$ values is impossible.

### Exact residual for $U<450$

All remaining widths are $U=p^k<450$, $k\ge1$, with $p\ge5$ of odd order for 2. For each width test the integer interval $5\le m<(3U+1)\lceil\log_2(6U)\rceil$. The [standalone modular sieve](verify-three-integer-complete-785.cjs) covers **187,696** such exponent/width pairs in 28 prime-power profiles, and each survivor is eliminated by a nonzero reduction. The first engine evaluates individual binomials by Lucas' theorem; the second enumerates the Cartesian product of Lucas-nonzero choices in a different prime family. Both independently exhaust the same set. Using residues of $b_T(k)$, group by nonzero field value and attach the sign $(-1)^k$ outside the middle block, with the opposite sign inside, where $k$ is the full-row index. The resulting signed power sum is $W_T$, periodic in $m$ modulo the auxiliary prime minus one for $m>0$. All normalizing denominators are powers of 2 and are units at the auxiliary odd primes. The sieve checks its coverage and fails if any pair is left unresolved.

## 2. All nonintegral rational exponents, at every depth

Use the [prime-isolation argument of batch 775](all-full-row-prime-isolation-775.md). We need a prime $\ell\ne p,2$, absent from the parent and not dividing $p-1$, such that the child has only valuations 0 and 1 at $\ell$ and its valuation-one coefficient is nonzero modulo $p$. Then exactly the earlier cyclotomic/Kummer character proof excludes any reduced $m/d\in\mathbb Z_p$ with $d>1$: the isolated radical would have to share a character with a monomial in the other prime radicals, forcing $d$ to divide the cyclotomic ramification index at $\ell$, which is impossible for $\ell\nmid p-1$. Teichmüller parts do not alter these valuations.

For even $e$, or odd $e$ with $C_e=2+2^e\ne0\bmod p$, choose $\ell\in(2P,3P)$. [Nagura](https://doi.org/10.3792/pja/1195570997) supplies it for $2P\ge25$; below this threshold use respectively 11, 17, 23 for $P=5,7,11$. The valuation-one support is $[3P-\ell,\ell)$, with $\ell^2>3P-1$. By the block coefficient sum from batch 775, the weight modulo $p$ is $2\ell$ for even $e$, and $C_e$ for odd $e$ (the two truncated outer blocks have even start and odd length in their local indices). Both are nonzero in the stated regimes.

For odd $e$ with $C_e=0$, the branch weights modulo $p$ are $1,-2,1$ on the three length-$P$ blocks, each times the alternating local signs. The interval $(2P/3,3P/4)$ of batch 775 gives coefficient $-2\bmod p$. Pierre Dusart's [explicit prime-interval theorem](https://www.unilim.fr/pages_perso/pierre.dusart/Documents/T1998_01.pdf#page=36), Theorem 1.9, gives a prime in this interval for $2P/3>3275$ (since the upper multiplicative factor is below $9/8$). The interval is above the last parent index $3U-1$, and $\ell$ cannot divide $p-1$: at depth one it exceeds half of $p-1$ and is smaller than $p-1$ here for all eligible nonexceptional $p$; at greater depth it exceeds $p-1$. For $P<4913$, the [exact prime-support checker](verify-three-rational-primes-785.cjs) exhausts all 284 eligible prime-power profiles. The interval succeeds except at $P=p=5,13,17,29,37$, where primes $3,23,29,47,59$ respectively have coefficient $2\bmod p$ and all valuations at most one. The potentially delicate $(P,\ell)=(5,3)$ uses literal binomial valuation support $\{6,7,8\}$ in row 14, and also has no contribution from its parent row 2.

This excludes every noninteger rational exponent. The two tests from batch 783 give the claimed root set, since $\omega(2)^{e-1}=(-1)^{e-1}$ is equivalent to $(-2)^{e-1}=1$ modulo $p$.

Exact replays: [integer sieve](three-integer-complete-785.out), [finite prime supports](three-rational-primes-785.out).
