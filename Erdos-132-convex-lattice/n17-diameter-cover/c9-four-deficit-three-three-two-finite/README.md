# Finite phases for diameter C9 turn multiplicities (3,3,2,1)

**Proposition.** Nine planar points which form a cycle of Euclidean diameter edges and determine at most eight distances, with four distinct diameter-star turn deficits of multiplicities $(3,3,2,1)$, have only finitely many possible supports up to similarity. Their normalized coordinates are algebraic. This is a finite reduction, not an exclusion, and it needs no hypothesis on any ambient configuration.

## Prefix closure and exact projection structure

Normalize diameter one. Let $A,B$ be the tripled deficits and $C$ the doubled one. Their star turn steps are $u=-e^{-iA}$, $v=-e^{-iB}$, $w=-e^{-iC}$, with each deficit in $(0,\pi/3)$ and $3A+3B+2C<\pi$. The singleton step is $(u^3v^3w^2)^{-1}$, since the nine successive unit turn factors multiply to 1. Cut the nine-turn cycle at the singleton and normalize the first direction to 1. The eight-letter internal word then gives the nine directed edges as prefix monomials; their sum $P(u,v,w)$ is zero. Multiplying the torus conjugate of $P$ by $u^3v^3w^2$ gives the prefix sum $Q$ for the reversed word, also zero.

Identify reversal and swapping the two equally frequent letters $A,B$. This yields exactly 148 words, none palindromic because two symbol counts are odd. The only nonconstant common factor between $P$ and $Q$ is $G=(uvw)^2+uvw+1$ for ABCABCAB. On $G=0$ the singleton step equals $w/(uvw)^3=w$, contradicting distinctness, so this factor alone supplies no physical support. Divide this common factor before projecting the corresponding chart; all 148 remaining pairs of equations are coprime.

The resultant in $w$ gives 146 vertical factor occurrences, 134 horizontal occurrences and 196 mixed occurrences across the canonical words. The vertical factors are $u$, $u+1$, $u^2+1$ and $u^2+u+1$; the horizontal factors are $v$, $v+1$ and $v^2+v+1$. All violate the open star arcs. A physical base $(u,v)$ never has the original $P$ identically zero as a polynomial in $w$: the three coefficients correspond to the three nonempty consecutive blocks on cutting at the two $C$ turns. The blocks total nine edges, so one has at most three. Its displacement cannot vanish; a pair cancellation needs an antipodal pair, and a triple cancellation needs consecutive equilateral directions, both excluded by the strict star arcs and strict cumulative-deficit range.

On a remaining mixed irreducible factor $H(u,v)$, let $p_i,q_i$ be the coefficients of $w^i$ in the two coprime prefix equations. Put
$$
D=q_2p_1-p_2q_1,\qquad N=p_2q_0-q_2p_0.
$$
Physical closure implies $Dw=N$. The structure checker finds exactly 150 projected factors with $D$ not identically zero modulo $H$ (rational phases), and 46 factors where both $D$ and $N$ vanish identically. These counts are occurrences per canonical word.

## Proportional projected factors

Thirty-nine of the 46 proportional occurrences have one of the following elementary obstructions:

- $u-v=0$ repeats a deficit. The factors $uv\pm1$, $u^2v+1$ and $uv^2+1$ are incompatible with the positive deficits and $3(A+B)<\pi$. In particular $uv=e^{-i(A+B)}$ has principal argument strictly between $-\pi/3$ and 0, which also excludes the roots of $(uv)^2\pm uv+1$.
- $uv+v+1=0$ would give $|1+u|=1$, whereas $|1+u|=2\sin(A/2)<1$.
- Divide $u^2v+uv^2+2uv+u+v$ by $uv$. The result on the unit torus is $2-2\cos A-2\cos B<0$.
- Multiply $2uv+u+v+2$ by $e^{i(A+B)/2}$. The result is $4\cos((A+B)/2)-2\cos((A-B)/2)>0$ because $A+B<\pi/3$.

For each of the seven remaining proportional factors, the checker gives a point $(u_0,v_0)$ of the primitive integer curve $H\bmod p$ over a prime field with $u_0v_0\ne0$. At each point the original specialized $P$ is a quadratic in $w$ with nonzero leading and constant coefficients, and it splits. **Every** root (both distinct roots or the one double root) gives at least nine metric labels by exact modular calculation.

This proves that no generic algebraic root $w$ of $P$ on $H$ can have at most eight labels. Indeed let $R$ be the integral domain $\mathbb Z[u,v]/(H)$ localized at the chosen residue point. The leading coefficient is a unit, so any generic algebraic root of $P$ is integral over $R$. Lying-over extends the chosen residue place to this root. An equality of two distances can be written as the vanishing of an integer polynomial by clearing the common monomial denominator, so every generic equality still holds after reduction. The specialized number of labels could not increase and would be at most eight, contradicting the exhaustive good-fiber test. This proof uses neither existence of a lift of the modular point nor preservation of any strict inequality under reduction.

For each proposed partition of the 36 pairs into at most eight distance classes, the polynomial $P$ and all equality numerators of that partition have no common root over an algebraic closure of the characteristic-zero fraction field of $H$. A Bezout relation over that fraction field, with denominators cleared, yields a nonzero element of the curve which must vanish for such a partition. Its zero set on the mixed curve is finite, by a resultant and primitivity. There are finitely many partitions. At each remaining base point there are at most two physical $w$ by the nonzero short-block coefficient.

## Rational projected factors

For the 150 rational phase factors the chart has $w=N/D$. The locus $D=0$ is exceptional but finite on $H$ because $D$ is not divisible by the irreducible $H$, and primitivity prevents the specialization of $H$ becoming identically zero in the second coordinate. The same applies to $N=0$ unless $N$ is identically zero, in which case there is no nonzero phase off $D=0$. Every such exceptional base point still yields at most two physical $w$ by the short-block argument.

Off the exceptional locus, 12 generic phase obstructions are verified exactly: nine repeated steps, two boundary steps and one zero step. For all other factors the checker certifies at least nine formally distinct distances. In 136 occurrences this follows from a modular point of the primitive integer $H$ with $u_0v_0N(u_0,v_0)D(u_0,v_0)\ne0$: substitute $w_0=N/D$ and evaluate the metric palette. A formal equality would make the original integer numerator difference divisible by $H$ by Gauss's lemma, so it would also vanish at that point, a contradiction. The remaining two occurrences are checked directly by polynomial reduction in $\mathbb Q(u)[v]/(H)$ after homogenizing the coordinates by original denominator powers; comparisons have one common denominator. This modular distinctness certificate for rational phases does not require a point to lift, in contrast to the integral argument for proportional phases.

At most eight labels now forces a collision between two of nine formal representatives. The nonzero equality numerator on $H$ gives finitely many projected pairs by the nonzero resultant in $v$, with no identically zero specialization of primitive $H$ at an algebraic first phase. This concludes finiteness on every rational chart, and all coordinates are algebraic by the same equations and normalized prefix reconstruction. In particular both isolated denominator fibers and all proportional branches are accounted for; no continuum survives.

## Replay

Both scripts are standalone and use SymPy 1.14. Run the structure script with no arguments, and the rational formal-witness script on the four disjoint half-open ranges 0 37, 37 74, 74 111 and 111 148. The second receipt is their concatenated output. Exactly 7 good quadratic fibers, 136 modular rational witnesses, 2 direct rational witnesses and 12 rational phase obstructions are replayed. No numerical root isolation or actual support exclusion is claimed.
