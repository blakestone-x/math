# C9 multiplicities (4,2,2,1): finite nonpalindromic phases

**Proposition.** Let nine planar points form a cycle of diameter edges and have at most eight distances among them. Suppose their four distinct turn deficits have multiplicities $(4,2,2,1)$. Cut the cyclic turn word at its unique singleton deficit. If the remaining eight-letter word is not palindromic, the supports lie in a finite set up to similarity, with algebraic normalized coordinates. This is a finite reduction, not an exclusion. Six palindromic word types are treated in the [companion packet](../c9-four-deficit-four-two-two-palindromic-finite/README.md).

Normalize diameter one and use the usual [odd-trunk angle reduction](../diameter-odd-trunk-two-deficits.md). Denote the fourfold deficit by $A$, the two doubled deficits by $B,C$, and their steps by $u,v,w=-e^{-iA},-e^{-iB},-e^{-iC}$, respectively. The sum of all nine deficits is $\pi$; the singleton step is $1/(u^4v^2w^2)$. In particular $0<A<\pi/4$, $0<B,C<\pi/3$, and $4A+2B+2C<\pi$. Each step is strictly above the real axis with argument in $(2\pi/3,\pi)$.

## Geometry and algebraic closure

Rotate so the first direction after the singleton is 1. For the eight-letter internal word $x$, write $P$ for the sum of the nine prefix monomials, including the empty prefix. Unit polygon closure requires $P=0$. Its torus-conjugate equation, after multiplying by $u^4v^2w^2$, is $Q=0$ where $Q$ is the same prefix sum for the reversed word. Swapping $B,C$ and reversing the word give 114 canonical words. The structure checker verifies six palindromes:
$$
\mathrm{AABCCBAA},\quad \mathrm{ABACCABA},\quad \mathrm{ABCAACBA},
\quad \mathrm{BAACCAAB},\quad \mathrm{BACAACAB},\quad \mathrm{BCAAAACB}.
$$
For the 108 other words $P,Q$ are coprime and their resultant in $w$ is nonzero. The polynomial $P$ has degree at most two in $w$. It is never identically zero in $w$ upon specializing to any physical $u,v,w$: its three groups of prefix monomials of respective $w$-degree 0, 1, and 2 correspond to three nonempty contiguous blocks of edges, whose lengths sum to nine. A block with at most three edges has nonzero sum. A two-edge cancellation would use opposite directions, and a three-edge cancellation would be an equilateral triple requiring a consecutive turn outside the strict physical arc. Thus at least one coefficient of $P$ is nonzero at the physical phases.

## Removing all axes and proportional branches

The exact resultant factor ledger has 125 vertical occurrences, 76 horizontal occurrences, and 146 mixed occurrences, counting across words. Every horizontal factor is $v$, $v+1$ or $\Phi_3(v)$; none is physical. Every vertical factor is $u$, $u+1$, $\Phi_3(u)$, $\Phi_4(u)$ or $\Phi_5(u)$; only $\Phi_5$ can be physical with the strict $A$ aperture, then $\arg u=4\pi/5$. The verifier checks the following exact identities for $P$, reduced modulo that factor:

| Word | Formula on $\Phi_5(u)=0$ |
| --- | --- |
| AAAABCBC | $u^4v(1+w)(1+vw)$ |
| AAABCBCA | $u^3(1+vw)[v+(1+u)vw-u]$ |
| AABCBCAA | $u^2(1+vw)[v+cvw+\overline c]$, $c=1+u+u^2$ |

The last uses $c+\overline c=1$ on the physical root. Neither $w=-1$ nor $vw=-1$ is allowed, since $C>0$ and $vw=e^{-i(B+C)}$ with $B+C<\pi/2$. The second identity and unit magnitudes then require $|1+(1+u)w|=1$, so $\Re((1+u)w)=-\Re(1+u)$. The third requires $|1+cw|=|c|$, so $\Re(cw)=-1/2=-\Re c$. For nonzero $a$, the equation $\Re(aw)=-\Re a$ with $|w|=1$ factors as $(w+1)(aw+\overline a)=0$. The alternatives are $w=-1$ or argument $\arg w=\pi-2\arg a$ modulo $2\pi$. Here $\arg(1+u)=2\pi/5$ and $\arg c=-\pi/5$ (use $c=-u^3(1+u)$). The other arguments $\pi/5$ and $7\pi/5$ are not physical.

For a mixed irreducible factor $H(u,v)$, write $P=\sum_{j=0}^2p_jw^j$, $Q=\sum_{j=0}^2q_jw^j$. Let $D=q_2p_1-p_2q_1$ and $N=p_2q_0-q_2p_0$, using the original integer polynomials. Then $P=Q=0$ requires $Dw=N$. The ledger finds 15 proportional occurrences with $D=N=0$ identically on $H$ and 131 where $D$ is not identically zero.

- Twelve proportional occurrences have $H$ equal to $u-v$, $uv+1$, $u^2v+1$ or $\Phi_3(uv)$. The first would repeat a deficit. Since $A+B<\pi/2$ and $2A+B<\pi/2$, the other phases cannot hold: $uv=e^{-i(A+B)}$, and $u^2v=-e^{-i(2A+B)}$.
- The remaining three factors have the exact remainder $P-H$ equal to $u^3v^2(1+w)(1+uw)$ (words ABBAACAC and BAABACAC) or $u^4v^2(1+w+w^2)$ (word BAAABACC). The former would have $w=-1$ or $w=-1/u=e^{iA}$; the latter gives a primitive cube root. All are outside the open star arc for $w$.

## Finiteness on the 131 rational-phase factors

Off the denominator zero locus, $w=N/D$. The exceptional projected points with $H=D=0$ are finite: $H$ is mixed irreducible, $D$ is not divisible by it, and the resultant in $v$ is nonzero. There are finitely many $u$, each with finitely many $v$ because the primitive polynomial $H$ cannot specialize identically to zero at an algebraic first phase. Every such base point has at most two possible $w$ for a physical support, by the nonzero short coefficient block proved above. The same argument treats the zero locus of any nonidentically zero phase denominator.

On each open rational chart we can compare squared distances as rational functions in $\mathbb Q(u)[v]/(H)$ using the normalized prefix sums and their Laurent conjugates. For 12 occurrences the exact generic identity is directly incompatible with a physical support: five have a repeated step, six have a step equal to $1$ or $-1$, and one has an extra unit noncycle chord. Such a chord makes an even simple diameter cycle, impossible by the diameter crossing rule. The verified identities hold throughout the open chart, not just for generic numerical samples: clear the original denominators and use the primitive irreducibility of $H$.

For each of the other 119 factors the checker finds an exact finite-field point $(u_0,v_0)$ of $H$ with $u_0,v_0,N(u_0,v_0),D(u_0,v_0)$ all nonzero. Evaluating the formal prefix sums at $w_0=N(u_0,v_0)/D(u_0,v_0)$ gives at least nine distinct metric values in the field. This certifies nine formally distinct distances in the characteristic-zero curve field: an identity between two formal values would, on clearing the original integer denominators, be divisibility by the primitive integer polynomial $H$ over $\mathbb Z[u,v]$ by Gauss's lemma. It would then hold at the chosen finite-field point, contradicting their distinct values there. This reasoning does not require any point to lift, or the modular sample to be geometrically physical.

For a true support with at most eight distances, one pair among any nine formal representatives must agree. Its equality numerator is not divisible by $H$, giving finitely many $(u,v)$ on $H$ by the same resultant argument. Together with the finite denominator exception, this proves the proposition. Algebraicity follows from the resultants, the specialized quadratic in $w$, and the normalized prefix formula for the points. No palindromic word is addressed.

## Replay

Both standalone scripts use SymPy 1.14. Run the structure script without arguments. Run the formal-label script in four half-open canonical word ranges, respectively 0 28, 28 57, 57 85, and 85 114, whose concatenated stdout is the second receipt. The latter gives all 119 good modular certificates and the twelve exact generic obstructions. There is no floating-point phase search.
