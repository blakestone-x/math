# A sharp congruence comparison for three-anchor profile energy

## Statement

Let $X$ be any set of $v\ge1$ distinct points of the Euclidean plane, called pins. Let $\mathcal T$ be any list of $u\ge1$ **distinct ordered noncollinear triples** of planar sites. Each triple has three different sites. Different triples may share sites or even be permutations of the same three sites. There is no condition on their orientation, and the pins need not be disjoint from the anchors.

For $T=(a_1,a_2,a_3)$ put
\[
     F_T(x)=(|x-a_1|^2,|x-a_2|^2,|x-a_3|^2),\qquad P_T=F_T(X).
\]
Define the total and congruent profile energies
\[
 E=\sum_{T,U}|P_T\cap P_U|,\qquad
 E_{\rm c}=\sum_{T\cong U}|P_T\cap P_U|.
\]
Both sums count ordered pairs, including the diagonal. Congruence respects the indicated vertex correspondence; reflections are allowed. Each profile occurs at most once per triple by noncollinearity.

**Theorem.**
\[
 \begin{aligned}
 E&\le4E_{\rm c}+8u^{3/2}v+14u^2\sqrt v ;                         \tag{1}\\
 E&\le2E_{\rm c}+8u^{3/2}v+10u^2\sqrt v
       &&\text{if every line has at most }2\sqrt v\text{ pins}.   \tag{2}
 \end{aligned}
\]
Each leading multiplier, $4$ or $2$ respectively, is best possible even if arbitrary fixed constants are allowed in front of the two error terms.

The three-anchor comparison starts with the shared-profile reduction in [Davis, §1](https://itsdavis.com/solved-conjectures/results/fishburn-polygon-rigidity/proof/). See also the chain version in [1989, §2](../weighted-frames-fifteen-sixteenths-1989/theorem.md). For a related use of residual polynomials in the separate two-anchor method see [1997, conic bundles §§3–5](../two-anchors-eleven-twelfths-1997/bundles.md); there a determinant bounds the possible strains. The proof of (1)–(2) here is self-contained. Instead of individually excluding conics using a distinct-distance bound, it counts their incidence across congruence classes; no bound on the number of distinct distances is assumed. A separate application below describes what the comparison gives for the cyclic frames used in the two-rare-distance problem.

## 1. A conic determines the target class

For $T=(a_i)$, $U=(b_i)$, equate their profiles at $x,y$. Subtracting the first equation from the other two gives $y=Kx+t$, with $K$ invertible by the two noncollinearities. The three polynomials
\[
              |x-a_i|^2-|Kx+t-b_i|^2
\]
are identical by those subtractions. Call their common value $Q_{T,U}(x)$. Thus equality of profiles is exactly this affine correspondence restricted to its zero locus. In the reverse direction the map is inverse and the residual polynomial is the negative of the original one composed with the inverse map. For congruent triples the residual vanishes identically; conversely an identically zero residual gives $K^{\mathsf T}K=I$ and $Ka_i+t=b_i$ by evaluation at $a_i$.

Fix $T$. Replacing $U$ by a congruent triple does not change the residual polynomial: the affine map is postcomposed with that congruence. We need a converse even up to scaling.

**Lemma.** For fixed $T$, all triples $U$ with $Q_{T,U}$ a nonzero multiple of a prescribed nonconstant polynomial $Q$ belong to one ordered congruence class, if any exist.

Write $Q(x)=x^{\mathsf T}Hx-2c\cdot x+d$ with $H$ symmetric, and $Q_{T,U}=\lambda Q$, $\lambda\ne0$. Comparing coefficients gives, for every corresponding pair $a,b$,
\[
      K^{\mathsf T}K=M=I-\lambda H,\quad
      K^{\mathsf T}(b-t)=a-\lambda c,\quad
      |b-t|^2=|a|^2-\lambda d .
\]
Since $a-\lambda c=Ma+\lambda(Ha-c)$, expanding the middle equation's implied norm
$(a-\lambda c)^{\mathsf T}M^{-1}(a-\lambda c)=|a|^2-\lambda d$
and dividing by $\lambda$ gives
\[
               Q(a)+\lambda(Ha-c)^{\mathsf T}M^{-1}(Ha-c)=0.       \tag{3}
\]
For at least one of the three $a$ we have $Ha-c\ne0$, else this affine function would vanish identically. On the interval of real $\lambda$ for which $M$ is positive definite the derivative of the left side of (3) is $(Ha-c)^{\mathsf T}M^{-2}(Ha-c)>0$. Hence $\lambda$ is unique. The target squared side lengths are then uniquely specified by
$(a_i-a_j)^{\mathsf T}M^{-1}(a_i-a_j)$. This proves the lemma.

## 2. Nonscalar quadratics with no real line

Consider only ordered pairs whose polynomial has nonscalar quadratic matrix and whose zero set contains no real line. This category is symmetric in the two triples: the reverse affine correspondence has linear part $K^{-1}$, a similarity exactly when $K$ is, and sends lines to lines.

Two nonproportional polynomials in this category have at most four common zeros. Otherwise take five; no three are collinear, since the restrictions have degree at most two and neither zero set contains a line. Evaluation of quadratic polynomials at these five points has rank five: for each point use a product of two lines pairing the remaining four. The kernel has dimension one, a contradiction.

Another elementary fact is that a fixed such polynomial $Q$ has at most eight isometries $g$ for which $Q\circ g$ is proportional to $Q$. The orthogonal part must preserve the unordered pair of eigendirections of the nonscalar quadratic matrix, giving at most eight possibilities. Two choices with the same orthogonal part would yield a nonzero translation with this property. The multiplier for a translation is one by the top terms, and invariance under all integer iterates would make the polynomial constant on every line in that direction. For polynomials with at least one real zero this contradicts the no-line condition. We use this fact only for loci having a real zero; empty loci have zero cost.

Let $M_0=2\sqrt u$. First fix a source $T$ and consider target classes of sizes $t_j\le M_0$ in this category with nonempty loci. Each class has a single polynomial, and distinct classes have nonproportional polynomials by the lemma. Let $A_j$ be the set of source pins on its locus, and $W=\sum_j t_j |A_j|$. We need only an upper bound because a corresponding image pin need not belong to $X$. By Cauchy–Schwarz on $X$,
\[
 \frac{W^2}{v}\le\sum_{j,k} t_jt_k|A_j\cap A_k|
        \le M_0 W+4u^2,\qquad W\le M_0v+2u\sqrt v .
\]
Over all sources this bounds the pairs with small target class. Doubling covers all pairs with **either** class small.

Now fix a source congruence class of size $t>M_0$ and a target class of size $t'>M_0$. Choose source and target templates. The source isometries mapping its $t$ different ordered triples to the source template are distinct. The residuals for this class pair are obtained by precomposing the template residual with those isometries; target isometries do not change it. Thus each proportionality class occurs at most eight times by the preceding symmetry argument. The same second-moment estimate, now across the $t$ source indices with maximum weight eight, bounds the sum of their locus populations by $8v+2t\sqrt v$. Multiplying by $t'$ bounds the class-pair cost. There are at most $u/M_0$ large source classes and $\sum t'\le u$. Combining the two regimes, the cost in this section is at most
\[
        2u(M_0v+2u\sqrt v)+8u^2v/M_0+2u^2\sqrt v
                       =8u^{3/2}v+6u^2\sqrt v .                   \tag{4}
\]

## 3. The classes visible at a single profile

Only noncongruent pairs remain to consider in addition to $E_{\rm c}$. A nonzero constant polynomial costs nothing. A nonzero polynomial with a real line component has its zeros on at most two real lines (factor out the line equation). Otherwise, outside §2, the quadratic matrix is scalar and the real zero set is empty, a point or a circle. We call this last category circular, allowing a singleton.

**Circular alternatives.** In the circular category $K^{\mathsf T}K$ is scalar, so the two anchor triples are similar: $K^{\mathsf T}(b_i-b_j)=a_i-a_j$. Fix any one profile and an ordered similarity shape. There are at most two ordered congruence classes of that shape that can have this profile. Indeed write the anchors as $o+rR e_i$ with fixed unit vectors $e_i$ determining the shape, $o$ the circumcenter, $R$ orthogonal and $r>0$. For a pin $x$ put $z=rR^{\mathsf T}(x-o)$. The profile has entries
\[
                         |z|^2/r^2+r^2-2z\cdot e_i .
\]
Their differences determine $z$. Their common constant term then determines a quadratic equation in $r^2$ with leading coefficient one. In particular any one triple at this profile has at most **one other** congruence class of circular partners.

**A counting rule.** Fix the profile and take as vertices the triples carrying it, with $m_i$ the size of vertex $i$'s congruence class among these vertices. Suppose symmetric edges join vertices in different classes, with the neighbors of any vertex in at most $c$ other classes. Then the number of **ordered** edges is at most $c\sum_i m_i$. Indeed on each unordered edge $ij$ use $2\le m_i/m_j+m_j/m_i$; each neighboring class contributes at most $m_i$ at vertex $i$. Summing $\sum_i m_i$ over profiles gives exactly $E_{\rm c}$.

Under the line hypothesis in (2), line-component pairs cost at most $4u^2\sqrt v$ in total. Use the counting rule with $c=1$ for the circular pairs. Together with (4) and the original congruent pairs this proves (2).

## 4. Arbitrary pins: the reflected alternatives

Call a line heavy if it contains at least $2\sqrt v$ pins. Let $b$ be the number of these lines and $I$ their total pin incidences. They are finite in number since each would contain at least two pins. Their intersections have size at most one, so
\[
       I^2/v\le I+b(b-1)\le I+I^2/(4v),\qquad
       I\le4v/3,\qquad b\le2\sqrt v/3.
\]
This includes $b=0$ and small $v$.

For each ordered pair with line components, retain only shared profiles for which the source pin lies on exactly one heavy line in the whole arrangement and that line is a component of the source locus. Impose the same condition at the target pin for the reverse locus. On either side the number rejected is at most $4\sqrt v$: each of at most two line components either carries fewer than $2\sqrt v$ pins or has at most $b-1$ points on other heavy lines. Thus the two-sided rejection costs at most $8\sqrt v$ per pair. For a circular pair instead retain only profiles on which neither pin is on **any** heavy line. This costs at most $4b$ per pair since circles meet lines at most twice on each side. The combined rejection cost over these disjoint categories is at most $8u^2\sqrt v$.

For a retained line pair, write $L_0$ for the source pin's unique heavy line. The affine map $x\mapsto Kx+t$ is an isometry **on that line**: along a unit parametrization $x=x_0+s e$ of $L_0$, the squared anchor equations hold for every real $s$ and comparing quadratic terms gives $|Ke|=1$. This works on a component separately, also when there are two line components. Extend that line isometry to any isometry of the plane and pull the target anchors back by the extension. Each pulled-back anchor has the same distance as the corresponding source anchor from every point of $L_0$. It therefore is the source anchor or its reflection in $L_0$, by comparing its projection and its unsigned height. This reasoning needs only the source component, not a claim that the two distinguished heavy lines at the pins correspond.

Consequently at a fixed profile a vertex whose pin lies on a unique heavy line has neighbors in at most three other congruence classes: there are at most $2^3$ sign choices, complementary choices are congruent by global reflection, and the original class is one of the resulting at most four. A vertex with pin on no heavy line has only the circular alternatives, at most one other class. A vertex with pin on several heavy lines has no retained edges in these categories. Use the counting rule with $c=3$ on the union of the retained edges. Adding the congruent count, (4), and the rejected cost proves (1).

## 5. Sharpness of both multipliers

For (1) take $v=N$ pins $(j,0)$, $0\le j<N$. For each $0\le k<N$ use the four triples
\[
       (k,1),\qquad(k+1,\pm2),\qquad(k+3,\pm7)
\]
with independent signs. All are noncollinear (the signed double area is odd). These $u=4N$ triples form four congruence classes, since the distances from the first anchor to each of the other two distinguish its sign. The profile depends only on $j-k$ and distinguishes this parameter by subtracting the first entry from the second. Thus
\[
                 E=4E_{\rm c},\qquad
 E_{\rm c}=4\sum_{k,l=0}^{N-1}(N-|k-l|)=4(2N^3+N)/3 .
\]
Both errors are $O(N^{5/2})=o(E_{\rm c})$.

For (2), take $q\ge2$ concentric regular $M$-gons, $M=q^2$, with common angular positions and distinct positive radii. Let every vertex be a pin and also the first site of its ordered triple of consecutive vertices, all triples read counterclockwise. Thus $u=v=qM$ and every line has at most $2q\le 2\sqrt v$ pins. There are $q$ congruence classes of size $M$; within each, rotations between starts preserve the entire pin set, so $E_{\rm c}=qM^2(qM)=q^2 M^3$. Between different classes of radii $r,s$, pinning on radius $s$ for a triple of radius $r$ gives $M$ shared profiles with the other triple: rotate the angular positions to the new start and swap the radii, preserving all three distances by the cosine law. In fact these are all: subtracting the first squared equation from the other two determines the scaled pin vector as in §3. For different radii $r,s$ the two positive roots $r^2,s^2$ in §3 have product $|z|^2$, forcing the source pin radius $|z|/r=s$. Hence
\[
                     E/E_{\rm c}=1+\frac{q(q-1)M^3}{q^2M^3}=2-1/q.
\]
Each error divided by $E_{\rm c}$ is $O(\sqrt{q/M})=o(1)$.

## 6. An explicit inverse for the two-rare-distance problem

Here a rare length is a positive distance attained on at most $n$ unordered pairs of an $n$-site planar set $S$. Suppose $n\ge10^8$ and at most one length is rare. Normalize the second largest length to one and let $D>1$ be the diameter. Let $A$ be all diameter endpoints, $B$ the other sites with a unit neighbor, and $V=A\cup B$. Then at least one of the following holds:

1. A circle contains at least $n/1000$ sites.
2. In **one** of the two classes $A,B$, taken counterclockwise around its own convex hull, more than $n/1000$ different starts of cyclically consecutive triples have exactly the same ordered triangle up to direct isometry. Its common positive exterior turn is at most $2000\pi/n$, and each of its two consecutive side lengths is at most $1000\pi D/n$. There is a single reference triple in $A$ or $B$ such that the rotations taking it to these triples have pairwise different, nonzero angles modulo $2\pi$ and each sends at least $n/1000$ sites of $V$ back into $V$.

This is a structural restriction, not an exclusion of the second case. The angles of the **motions** need not be small; the bound on the turn is at the middle vertex of the copied triangle.

To prove the inverse, suppose the first case fails. Write $H<n/1000$ for the maximum circle population and $L$ for the number of positive lengths. By [1995 §§1–2](../all-cyclic-frames-two-rare-cutoff-1995/theorem.md), $L\le n/2$, $|V|>2n/3$, and each class is strictly convex. Use those two sections' cyclic construction with **no** heavy-center deletion: discard only a class with fewer than three sites, leaving $h> .666 n$ sites used as both the pins and the starts of the $h$ cyclic triples. Original witnesses are retained for use in the construction. Every witness has at most $2H$ assignments (two possible radii), so the usability count in those sections discards at most $24Hh+32n<.04h^2$ incidences. Neither that count nor the two-side comparison needs the numerical threshold of 1995. Each pin's surviving triples have total rank span at most $8L$.

For completeness, weight a retained profile of rank span $s$ by $(1-s/T)_+$ with $T=16L/(.96h)$. Here all retained entries have positive distances; ranks are in increasing order of the $L$ squared lengths. The total weight is at least $.96 h^2/2$. The sum of squared weights over distinct retained profiles is at most $LT^2/6$, since for each span there are at most $2L(s-1)$ choices of a strictly monotone profile and
$\sum_{s\ge2}(s-1)(1-s/T)_+^2\le\int_0^T x(1-x/T)^2\,dx$.
Applying Cauchy–Schwarz to profile multiplicities gives for the full energy
\[
          E/h^3\ge \frac{3(.96)^4}{512}(h/L)^3 .
\]
No line contains more than four pins, so (2) with $u=v=h$ gives
\[
       E_{\rm c}/h^3
       \ge\frac12\left(\frac{3(.96)^4}{512}(2\cdot .666)^3
                          -\frac{18}{\sqrt{.666 n}}\right)>.0047 .
\]

Some reference triple therefore contributes more than $.0047h^2$ in congruent intersections. Targets contributing less than $n/1000$ each cost at most $hn/1000$ altogether, while each remaining target costs at most $h$. Hence more than $.0047h-n/1000$ targets meet the stated threshold. At least half are in one anchor class. The direct maps to them have distinct angles: equality would translate all three sites of one triple to the other, impossible by the translation bound for a strictly convex set in [1989 §2](../weighted-frames-fifteen-sixteenths-1989/theorem.md). Removing the possible zero-angle map leaves more than $(.0047\cdot.666-.001)n/2-1>n/1000$ rotations. The intersections count actual pins rotated back into the pin set, since the three noncollinear distances uniquely determine a point. The angle at each middle site contributes to the same convex polygon's total turn $2\pi$, and each of the two fixed side positions uses distinct edges of that polygon. Its perimeter is at most $\pi D$ by integrating its projection widths over a half turn. This proves all claims.

If two adjacent starts are among the selected copies, their overlapping edge forces the two consecutive lengths to agree. A run of adjacent starts then traces a fixed circle by the common turn. The argument above forces many starts, **not** long consecutive runs, nor a common center for separated copies.

Run **python3 -IB verify.py** for the finite diagnostics and compare **replay.txt**. They supplement, rather than replace, the proof.
