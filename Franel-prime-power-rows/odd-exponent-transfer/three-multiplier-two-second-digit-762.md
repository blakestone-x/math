# The second transfer digit and the remaining splitting congruence

Let \(P=3^q,\ U=P/3,\ R=2^{2(P-U)}\), \(C_k=(-1)^k\binom{2P-1}{k}\), and \(H_P(z)=\sum_{k<P}(-1)^k C_k^z\). Write \(f_q(z)=(H_P(z)-R^zH_U(z))/3^{3q-1}\), and \(c_j=[z^j]f_q(z)\).

For every \(q\ge3\) there is a coefficientwise congruence
\[
       f_q(z)\equiv z+3z^2+3z^3+8z^4+3z^5\bmod9.
\]
More precisely, writing \(A=f_q'(1)/9\bmod3\), the translated series \(f_q(1+3t)/27\) is integral restricted and reduces to \(At-t^3\). Since the known first digit is \(z-z^4\bmod3\) and 0 and 1 are exact roots, the two additional roots on the closed disk have \(v_3(z-1)\ge1\). Indeed, at \(0<v_3(z-1)<1\), the cubic Taylor term is the unique term of least valuation. The reduction \(At-t^3\) gives:

- \(A=1\): both extra roots are simple in \(\mathbb Z_3\), in residues \(4,7\bmod9\).
- \(A=2\): both roots are simple in the unramified quadratic extension, outside \(\mathbb Q_3\), since \(t^2=2\) has two simple roots in the quadratic residue extension and none over \(\mathbb F_3\).
- \(A=0\): both extra roots satisfy \(v_3(z-1)>1\); that digit alone does not determine their field or simplicity.

The sought all-depth split for \(q\ge4\) is therefore equivalent to \(c_4+c_5\equiv2\bmod27\). This last congruence is not proved uniformly.

## Uniform high-coefficient bounds

Use precisely the signed scale residual and joins of [batch 747](https://github.com/blakestone-x/math/blob/5555feb3f8e4e326ca677fb81a0d8c31d7af1717/Franel-prime-power-rows/odd-exponent-transfer/three-all-depth-second-digit-747.md) and the [amplitude-degree calculation](https://github.com/blakestone-x/math/blob/f87f72e5dd9df22239ef51b5bcd694c477a797f2/Franel-prime-power-rows/odd-exponent-transfer/arbitrary-block-prime-three-digit.md), with amplitude \(2P\) and \(d(k)\) normalized by \(\log R\). The first three residual coefficients \(M,K,T\) at scale \(s\) have valuations \(\ge q+2s-1,2q+s-1,3q-1\). Before a join, \(\delta=q-s+1\) and the linear and quadratic bounds are \(3q-2\delta-1,3q-\delta-1\); the log increment \(W\) has valuation \(\ge\delta\). The term from log degree \(l\) in the multiplier has valuation at least \(l\delta-v_3(l!)\), which is increasing except at jumps that can be dealt with by taking the tail minimum. At any proper join \(\delta\ge2\), quartics have valuation \(\ge3q\) and degrees \(\ge5\) have valuation \(\ge3q+2\): for degree five the first four source candidates have bounds \(3q+2\delta-2,3q+2\delta-2,3q+2\delta-1,3q+\delta\); all larger tails meet these lower bounds. The base scale follows from \(nq-v_3(n!)\). At the top, degree \(\ge8\) has valuation \(\ge3q+2\): the needed multiplier tails for M,K,T,Q start at 7,6,5,4 with bounds 5,4,4,3, respectively. Thus \(f\) has degree \(\le7\) modulo 27 (the restored factor \(R^z=1\bmod27\) for \(q\ge3\)).

At top subblock \(j=0,1,2\), the exact logs are \(0,\log(-5),\log(10)\), respectively. The last has valuation 2; the middle has \(W/3\equiv 4\bmod9\). The middle \(M/3^{3q-3}\equiv2\bmod3\) by the aligned leading harmonic, \(K/3^{3q-2}\equiv-2^2\equiv2\bmod3\), and \(T/3^{3q-1}\equiv0\bmod3\). The latter two are the 747 proper-scale reductions: homogeneous quadratic scales by \(a^2\) and homogeneous cubic for the ordinary Taylor degree three scales by \(a^3\); translation and constant prefixes leave the leading digits unchanged by the same valuation bounds as 747. For \(c_7\) only middle \(MW^6/720\) matters, giving \(-9\cdot2/80=18\bmod27\). For \(c_6\) the middle \(MW^5/120,KW^4/24\) contribute \(-9\cdot2/40,-9\cdot2/8\), hence zero; \(TW^3/6\) vanishes by the digit of T. For \(c_5\bmod9\) the middle terms \(MW^4/24,KW^3/6\) give \(-3\cdot2/8-3\cdot2/2=3\bmod9\).

For \(c_4\bmod9\), the sole internal quartic at each top subblock comes from its own middle child at \(\delta=2\), gives \(-3\bmod9\)–same as multiplier one because it is \(a^4\bmod3\)-scaled (quartic from the middle child's aligned harmonic and cubic of its newly added log). At the top middle \(M/3^{3q-3}\equiv2(8+7\cdot2)-3\cdot4\cdot3/2=8\bmod9\): use 747's \(S_j/(U^2/3)\equiv8+7j(j+1)\bmod9\); scale the linear harmonic term by \(a=2\) and quadratic correction by \(a^2=4\). Outer middle cross terms \(MW^3/6,KW^2/2,TW\) contribute \(-8\cdot4^3/2,-3\cdot2\cdot4^2/2,0\bmod9\). This gives \(c_4\equiv8\bmod9\).

## The linear coefficient and assembly

Let \(F_j\) and \(E_j\) sum inverse \(j\)th powers over unit indices \(1\le u<P\), and over their even subset, respectively. In the signed log sum at zero, multiples of 3 cancel against the parent and the remaining weights select even indices. The exact identity
\[
 \prod_{v\text{ even unit}}\frac{1-2P/v}{1-P/v}=2^{P-U}
\]
holds because each ratio is \(2(P-v/2)/(P-v)\): its numerator runs over upper-half units and its denominator over odd units. The ratio of those two products equals the product of even units divided by the product of lower-half units, which is \(2^{(P-U)/2}\). After the factor 2 in every ratio this proves the identity. Thus, with \(D_q=3^{3q-1}f_q\),
\[
 D_q'(0)=\sum_{v\text{ even unit}}\log\!\left(\frac{(1-P/v)^2}{1-2P/v}\right).
\]
Expanding to cubic order gives \(c_1\equiv3E_2/P+6E_3\bmod27\). Since every inverse cube mod 9 equals the sign of the unit mod 3, \(E_3\equiv8\bmod9\) (write \(v=2u\) and sum the complete triples, leaving one unit \(u\equiv1\bmod3\)). Reflection gives \(F_2\equiv2E_2+2PE_3\bmod9P\). The [reciprocal probe proof](three-multiplier-two-probes-761.md) gives \(F_2/(P/3)\equiv17\bmod27\). Consequently
\[
 c_1\equiv \tfrac12 F_2/(P/3)+3E_3\equiv19\bmod27 .
\]

Using \(f_q(1)=0\), \(f_q(-1)\equiv4\bmod27\) by the reciprocal probe, and \(c_6=0\) and \(c_j=0\) for \(j\ge8\), all taken modulo 27, the even coefficients satisfy \(c_2+c_4\equiv2\bmod27\). In particular \(c_2\equiv3\bmod9\). The value at 1 then gives \(c_3\equiv3\bmod9\), completing the full second digit. The quadratic coefficient at 1 is \(c_2+3c_3+6c_4+c_5\equiv0\bmod9\). With \(c_1=19\), \(c_6=0\), \(c_7=18\bmod27\), the linear coefficient at 1 is \(5+2(c_4+c_5)\bmod27\). Thus it is divisible by 9, and is congruent to 9 precisely when \(c_4+c_5\equiv2\bmod27\). The cubic Taylor digit is \(-1\bmod3\) by the first digit, proving the reduction and the trichotomy above.

The [exact raw-coefficient replay](verify-three-multiplier-two-second-digit-762.js) checks degrees 0 through 7 modulo 27 at depths 3–8 via signed products and truncated principal logarithms. The finite checks are corroboration, not a substitute for the coefficient estimates.

## Finite splitting at depth 16

The independent integer-power probe in [batch 761](verify-three-multiplier-two-probes-761.js), run as `node verify-three-multiplier-two-probes-761.js 16`, evaluates both probe residues at zero modulo 81 ([output](verify-three-multiplier-two-depth16-762.out)). A separate run with the same exact modular criterion corroborated them. Together with the earlier batches, all depths from 4 through **16** split. This finite result does not establish stability at depth 17 or beyond.
