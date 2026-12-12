# Tracking strict ascents makes the A202062 generating function nonalgebraic

Let \(G(z,q)\) count 201-avoiding ascent sequences by length (marked by \(z\)) and the number of **strict** ascents (marked by \(q\)), including the empty word. **Then \(G(z,q)\) is not algebraic over \(\mathbb C(z,q)\)**, hence also not over \(\mathbb Q(z,q)\). In contrast \(G(z,1)\) is the previously proved algebraic length enumerator. The [pinned ascent-refined kernel result](https://github.com/blakestone-x/math/blob/d4587c97f0716ea496369bbc2fc8681fcd847ed1/201-avoiding-ascent-sequences/ascent-refined-a202062-infinite-kernel-group.md) shows that a kernel group becomes infinite; the argument here is independent of that group's order. It does not determine D-finiteness or the algebraicity of any fixed numerical specialization \(q\ne1\). No novelty, Lean, or external acceptance claim is made.

## 1. Compress consecutive equal letters

A primitive word has no equal consecutive letters. Compress each maximal run of equal letters into its single letter. The sequence of strict ascents does not change, and the number of ascents preceding the first occurrence in each run does not change. Thus the ascent-sequence condition is preserved. Conversely, repeating any letter consecutively any positive number of times preserves the condition: for a repeated letter the earlier ascent count is at least the one before its first copy. A strict 201 pattern uses three distinct values and therefore three distinct runs, so avoidance is preserved in both directions.

Write \(P_k(x)\) for the length enumerator of primitive words with \(k\) strict ascents (temporarily a formal series). Since replacing one letter by a positive run contributes \(z+z^2+\cdots=z/(1-z)\), the \(q\)-slices are
\[
        G(z,q)=\sum_{k\ge0}P_k\!\left(\frac{z}{1-z}\right)q^k.
\]
Only the empty word and \(0\) are primitive with no ascents, so \(P_0=1+x\).

## 2. For \(k\ge1\), the primitive maximum length is \(3k\)

Recall the [proved counting tree](https://github.com/blakestone-x/math/blob/6054e2ed4039ce4bc1376d655ef3b24a0730081c/201-avoiding-ascent-sequences/README.md). For a nonempty prefix let \(M\) be its maximum, \(a\) the number of allowed letters strictly below \(M\), and \(s=\mathrm{asc}+1-M\). A state is high if its last letter equals \(M\), low otherwise. In a low state its last letter is the greatest allowed letter below \(M\): any larger letter below \(M\) would complete a 201 with an earlier maximum and the last letter. The tree says that choosing the \(i\)-th allowed letter below \(M\) (in increasing order) changes \(a\) to \(i\) and makes a low state, without changing \(s\). Appending \(M\) from low gives a strict ascent, keeps \(a\), and increments \(s\). Appending \(M+j\) for \(1\le j\le s\) gives a strict ascent, increases \(a\) by \(j\), and changes \(s\) to \(s+1-j\). Appending \(M\) from high repeats it and is unavailable to primitive words.

Every primitive transition is thus an ascent to high, a high-to-low descent, or a low-to-low descent. The initial \(0\) cannot descend, and every high-to-low descent leaves a high state reached by a distinct ascent, so there are at most \(k\) high-to-low descents. Every low-to-low descent decreases \(a\) by at least one, while high-to-low can only decrease or preserve it. Starting from zero, the total increase of \(a\) is exactly the sum of the jumps in \(M\), the final \(M\). A record value is at most the number of past ascents plus one by the ascent-sequence condition, and its recording step is itself an ascent, so \(M\le k\). After the first ascent \(a\ge1\) permanently. Therefore there are at most \(k-1\) low-to-low descents. The primitive length is at most \(1+k+k+(k-1)=3k\).

To attain \(3k\), the final maximum must be \(k\), the final \(a\) must be 1, exactly one high-to-low descent must follow every ascent, each such descent must preserve \(a\), and every low-to-low descent must decrease \(a\) by exactly one. These follow by equality in the count of moves and in the bookkeeping of total decreases of \(a\); conversely these conditions give equality in the length bound. They can be attained by using \(j=1\) at each ascent, taking the greatest allowed lower letter after it, and taking all \(k-1\) unit decreases of \(a\) after the final ascent and its high-to-low step.

## 3. The top coefficient is a Catalan determinant

An equality word splits into \(k\) blocks, each one ascent with maximum jump \(j\ge0\), one high-to-low descent preserving \(a\), and \(d\ge0\) unit low-to-low descents before the next ascent or end. Except for the initial high state, \(j=0\) means the return to the old maximum from low. The initial block is forced \((j,d)=(1,0)\), leaving \(a=s=1\). Each subsequent \((j,d)\) uniquely determines the choices of appended letters given the current word: the ascent value is \(M+j\), the high-to-low step chooses the greatest allowed lower letter, and a unit low descent chooses the next smaller allowed letter.

For the remaining \(n=k-1\) blocks use \(A=a-1\), \(S=s-1\). We start at \((0,0)\) and finish there because the final \(a=1\) and \(s=k+1-M=1\). Each block changes
\[
 (A,S)\longmapsto(A+j-d,S+1-j),\qquad 0\le j\le S+1,\quad 0\le d\le A+j.
\]
If \(J_i=\sum_{r=1}^{i}j_r\) and \(D_i=\sum_{r=1}^{i}d_r\), the states after block \(i\) are \(A_i=J_i-D_i\) and \(S_i=i-J_i\). Thus the allowed paths are exactly pairs of nondecreasing integer sequences
\[
     0\le D_i\le J_i\le i\quad (1\le i\le n),\qquad D_n=J_n=n .
\]
For \(n=0\) there is one empty pair. For general \(n\) encode either cumulative sequence by taking its \(i\)-th up-step and then enough down-steps to reach the designated cumulative down count, before the next up-step. This is a Dyck path of \(2n\) steps, and every Dyck path is uniquely encoded. The \(i\)-th up-step for the \(D\)-path occurs at position \(i+D_{i-1}\), no later than \(i+J_{i-1}\) on the \(J\)-path, so the \(D\)-path is weakly above the \(J\)-path at every time. The same argument conversely recovers \(D_i\le J_i\) from pointwise order.

For a self-contained count, shift the upper path up by two. The result is a pair of vertex-disjoint walks with steps \((1,\pm1)\) in the nonnegative half-plane, connecting heights \(0,2\) to \(0,2\) in \(2n\) steps, respectively. Conversely their height difference always has even parity; a vertex-disjoint pair in that endpoint order must have difference at least two throughout, so shifting the upper back down gives the required pair. Let \(N_{ab}\) count unrestricted-in-the-half-plane walks of \(2n\) steps from height \(a\) to height \(b\). The required nonintersecting count is
\[
   N_{00}N_{22}-N_{02}N_{20}.
\]
Indeed, pairs sharing a vertex cancel between the two endpoint orders by switching tails at the first shared vertex. No disjoint pair in the swapped endpoint order is possible, since its height difference would have to change sign without a zero and changes by at most two per step.

Reflection of the initial segment through the first hit of height \(-1\) gives
\[
 N_{ab}=\binom{2n}{n+(b-a)/2}-\binom{2n}{n+(a+b+2)/2}.
\]
Adopt the convention that an out-of-range binomial is zero. With \(C_n=\binom{2n}{n}/(n+1)\), the entries are
\[
 N_{00}=C_n,\qquad N_{02}=N_{20}=C_n\frac{3n}{n+2},\qquad
 N_{22}=C_n\left((n+1)-\frac{n(n-1)(n-2)}{(n+2)(n+3)}\right).
\]
After subtraction the determinant is
\[
 C_n^2\frac{24n+12}{(n+2)^2(n+3)}
     = C_n C_{n+2}-C_{n+1}^2=:a_n
\]
using \(C_{n+1}/C_n=4-6/(n+2)\). Thus \([x^{3k}]P_k(x)=a_{k-1}\). The first values are \(1,1,3,14,84,594,4719,40898,379236,3711916\).

## 4. Extract the top diagonal under the assumption of algebraicity

Every \(P_k\) is now known to be a polynomial, so the \(q\)-slices \(P_k(z/(1-z))\) lie in \(\mathbb Q(z)\) and are regular at zero. Define the rational-coefficient series \(\widetilde G\in\mathbb C(z)[[q]]\) with these slices. Via the injective Laurent expansion \(\mathbb C(z)\hookrightarrow\mathbb C((z))\) it agrees with \(G\). Thus a nonzero polynomial relation over \(\mathbb C[z,q]\) for \(G\) also holds for \(\widetilde G\), coefficientwise by injectivity.

Map this into \(\mathbb C(u)[[t]]\) by \(z=(1+u)^{-1}\), \(q=t u^3\). This is a well-defined coefficientwise map: the coefficient base fields are identified rationally and \(u^3\) is a unit there. We are **not** substituting a series with \(z\)-constant term 1 into the original length expansion. The transformed \(G\) minus \(1+u^{-1}\) is
\[
 H(u,t)=\sum_{k\ge1}u^{3k}P_k(1/u)t^k\in\mathbb Q[u][[t]],\qquad
 H(0,t)=t\sum_{n\ge0}a_n t^n .
\]
The field substitution is rationally invertible, and the subtraction is a translation of the dependent variable. Hence a nonzero algebraic relation for \(G\) would give a nonzero polynomial relation for \(H\) over \(\mathbb C(u,t)\). Clear denominators to put its coefficients in \(\mathbb C[u,t]\), and remove the highest common power of \(u\) from all nonzero coefficients. The resulting relation still holds and at least one coefficient remains nonzero at \(u=0\). Evaluating coefficientwise in \(t\) now shows \(H(0,t)\), and hence \(B(t)=\sum_{n\ge0}a_n t^n\), would be algebraic.

## 5. The extracted series is not algebraic

Stirling's formula gives \(C_n\sim4^n/(\sqrt{\pi}n^{3/2})\), and the exact determinant expression yields
\[
                       a_n\sim \frac{24}{\pi}\frac{16^n}{n^5}.
\]
Therefore \(B\) has radius \(1/16\). For real \(0<t<1/16\), the function \(t^4B^{(4)}(t)\) has coefficients \((n)_4 a_n\), and \((n)_4a_n16^{-n}\sim(24/\pi)/n\). With \(x=16t\), comparison of the tail coefficients with \((24/\pi\pm\epsilon)/n\), keeping the bounded finite prefix separate, and \(\sum_{n\ge1}x^n/n=-\log(1-x)\) give
\[
                  t^4B^{(4)}(t)\sim (24/\pi)\log\frac1{1-16t}.
\]
In characteristic zero the derivative of an algebraic series remains algebraic, by differentiating its separable minimal polynomial. Were \(B\) algebraic, this unbounded positive function would also be algebraic, with a polynomial relation valid on the real interval of convergence. But an algebraic relation cannot have an unbounded branch growing more slowly than every negative power: let \(s=1-16t\), write a nonzero relation as \(\sum_i p_i(s)f(s)^i=0\), take the least order \(r\) at zero of its nonzero polynomials \(p_i\), and take the greatest index \(m\) attaining that order. Divide by \(s^r f^m\). Terms of order \(r\) and smaller index vanish as \(f\to+\infty\); terms of higher order vanish because \(s^\eta f\to0\) for every \(\eta>0\); the term indexed by \(m\) tends to a nonzero constant. This is a contradiction. Thus \(B\), and by the extraction \(G\), is not algebraic.

As an immediate coefficient consequence, for fixed \(k\ge1\), the number of length-\(N\) avoiders with exactly \(k\) ascents is
\[
   \sum_{\ell=1}^{3k}[x^\ell]P_k(x)\binom{N-1}{\ell-1}
   \sim \frac{a_{k-1}}{(3k-1)!}\,N^{3k-1}.
\]
The composition counts choose the positive lengths of the \(\ell\) runs.

## Exact finite sanity checks

Run \(\texttt{node verify_ascent_refined_a202062_top_diagonal.js}\) (only Node standard library). The checker independently enumerates literal primitive words for \(k=1,\ldots,5\), compares literal uncompressed counts with the run-composition formula through length eight and \(k\le4\), verifies longest lengths and their multiplicities by the generating tree up to \(k=28\), and evaluates the cumulative Dyck-pair counts independently for \(n\le16\). It checks the reflected-walk and Catalan determinants against each other through \(n=27\). These checks are finite sanity tests, not the all-index proof above.

## Independent replay and attribution

The literal enumeration was independently reproduced through five ascents. A separate run of the supplied checker reproduced all finite comparisons. The deployed checker SHA-256 is `525655137a5c9fe701fa18b5939bb636b191fdab2b19cb8c596f84750343d2d8`. The same Catalan determinant for noncrossing Dyck pairs appears in [Elizalde, Dyck paths and pattern-avoiding matchings](https://arxiv.org/abs/math/0503327); the determinant evaluation above makes the proof self-contained.
