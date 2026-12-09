# Five-deficit diameter seven-cycles use all eight distances

**Proposition.** A planar set with at most eight distinct positive distances, containing a simple diameter seven-cycle with exactly five distinct turn deficits, has the following restrictions:

* The seven cycle vertices by themselves determine all eight distances.
* The largest turn deficit is used at most twice.

* If the lower of the two novel chord lengths is \(X\), then \(X\) is larger than the second-smallest old side length.

The proof is a finite interval certificate on the 4,941 necessary ranked placements of the [five-deficit ledger](../c7-five-deficit-ranked-ledger/README.md). Neither the proposition nor the retained placements assert existence of a compatible seven-cycle or a 17-point set.

Normalize the diameter to one, enumerate the five positive distinct deficits in increasing order \(a_0,\ldots,a_4\), and put \(B=\pi/3\), \(A=\pi/5\). All deficits are strictly below \(B\). A canonical star word \(w\) has seven entries and \(\sum_{i=0}^4 m_i a_i=\pi\), where \(m_i\) is the number of occurrences of rank \(i\). There are five known nonunit squared distances \(S_t=2-2\cos t\) with \(t=a_i\). The three-edge chords in star order have squared distances
\[
 F(a,b)=3-2\cos a-2\cos b+2\cos(a+b)
       =1-8\sin(a/2)\sin(b/2)\cos((a+b)/2)
\]
for successive pairs of deficits. Each distance in \([0,1]\) has a *virtual angle* \(t=2\arcsin(\sqrt{\mathrm{distance}^2}/2)\in[0,B]\), so a chord label \(t\) satisfies \(F(a,b)=S_t\). The mandatory extra label \(H\) exceeds all old labels. A possible second label \(X\) is in any of the six gaps among the old labels, below \(H\); when it does not occur we do not distinguish the gaps. Here and in the checker \(H,X\) also denote the corresponding virtual angles.

## A strict lower bound on the maximum deficit

One must have \(a_4>A\). Indeed \(F(A,A)=S_A\), as \(2\cos A-1=2\sin(A/2)\). If all deficits are at most \(A\), strict coordinate monotonicity of \(F\) implies that all adjacency types between **distinct** deficits use one of the at most two novel levels. Draw the undirected simple graph on the five rank types using the distinct-type adjacencies, colored by their novel labels. This graph is connected; each color occurs at most once at each vertex by coordinate injectivity of \(F\). Hence the graph has maximum degree two and has no odd cycle. On five vertices it must be the four-edge path. A closed cyclic word on a path crosses each of the four edges at least twice, requiring at least eight steps. Same-rank adjacencies, including a possible \((A,A)\) old label, do not affect the argument.

## Branch certificate

The checker regenerates the exact ranked placements from the prior lemma (dihedral words, rank and contraction tests, half-integral angular hull and every optional-label gap). Each explored domain is a closed box for the seven normalized virtual angles \(a_0/\pi,\ldots,a_4/\pi,X/\pi,H/\pi\) on the integer grid of denominator \(D=15\cdot 2^{24}\). It starts at \([0,1/3]^7\); rank bounds and the exact multiplicity sum are propagated with outward rounding. If \(F(a_i,a_i)=S_{a_i}\), strict monotonicity fixes \(a_i=A\). In particular the endpoints \(1/3,1/5\) are exact.

A three-edge chord equation bounds \(F(a,b)\) by the two simultaneous corners because \(F\) decreases in each argument; \(S_t\) increases. The checker rejects disjoint ranges or tightens one endpoint when the equation is rigorously impossible beyond it. Approximate inverse trigonometric calls only select trial grid cuts. **Every** actual cut is authorized by exact integer interval evaluation; choosing a different trial cannot cause a false rejection. Bounds on trigonometric values use Machin's identity and alternating arctangent sums for \(\pi\), integer outward Taylor rounding at scale \(2^{52}\), and a Taylor remainder \(4^{42}/42!<2^{-52}\) for \(\sin,\cos\) on \([0,\pi]\).

Finally, with \(s_j\) the first \(j\) consecutive deficits and \(s_0=0\), actual star closure requires
\[
 \sum_{j=0}^{6}(-1)^j e^{-is_j}=0.
\]
The verifier forms intervals for each prefix, using both that prefix and its complement to the known full sum. The cosine is decreasing on \([0,\pi]\). The sine range follows from the two endpoints and the possible interior maximum at \(\pi/2\). Reject if either real or imaginary part excludes zero, using all seven starting positions. Boxes split at an exact grid midpoint and retain both closed halves. An inconclusive row is recorded, never rejected merely on reaching the depth or work limit.

## Three exceptional certificates

Here \(w\) is a rank word; labels in the suffix list are on lexicographically sorted pair types. A gap index 5 puts \(X\) above the five old labels; \(\mathrm{none}\) means no \(X\).

**Word \(\texttt{0123444}\), labels \(\texttt{5:HXX432}\).** Put \(M=a_4>A\), \(e=M-A\). The equalities include \(f(M,M)=a_2\) and \(f(a_3,M)=a_3\), where \(f\) is the virtual angle of \(F\). The preceding ledger gives strict contraction in each coordinate, so \(a_2>A-2e\). Also \(f(A,M)>A-e\); if \(a_3\le A-e<A\), monotonicity gives \(a_3=f(a_3,M)>f(A,M)>A-e\), a contradiction. Hence \(a_2+a_3+3M>5A=\pi\), impossible. This row is removed outright.

**Word \(\texttt{0312444}\), labels \(\texttt{5:HXHX43}\).** If \(p=B-a_4<1/40\) radians, compare its deficit word with the collapsed tuple \((0,0,0,0,B)\). The total four small deficits is \(3p\); every cumulative perturbation from the collapsed word has absolute value at most \(3p\). The collapsed tuple closes. In the seven-vector closure sum the real linearized term is \(\sqrt3\,p/2\): the only nonzero real coefficient on a rank is \(-\sqrt3/2\) on rank 4. This is obtained by summing \(\operatorname{Im}((-1)^j e^{-is^0_j})\) over the prefixes containing that rank, counting each occurrence. Each exponential remainder has absolute value at most half the squared prefix perturbation, so the total remainder is at most \(27p^2\). Since \(\sqrt3/2>27/40\), the real component cannot vanish. The checker applies this only when the certified box has \(p/\pi\le1/200\), which implies \(p<1/40\).

**Word \(\texttt{0231134}\), labels \(\texttt{none:H4H432}\).** Write the ranked deficits as \(a,b,c,B-p,B-q\) with \(0<q<p\). If \(p<1/500\) radians, compare to \((0,0,0,B,B)\) exactly as above. The cumulative perturbations are at most \(3p\) since \(a+2b+c=2p+q\). The first-order real and imaginary components are \(\sqrt3(p-b)/2\) and \(a+3(b-p)/2\), respectively, obtained using \(-i(-1)^j e^{-is^0_j}\) for each occurrence in the \(j\)-th prefix. The collapsed word closes, so the same remainder bound gives \(|p-b|<32p^2\) and \(a<75p^2\). The row has \(F(a,B-q)=S_{B-q}\), hence \(a>q\) by strict monotonicity and \(F(a,B)=S_{B-a}\). It also has \(F(b,B-p)=S_{B-q}\), giving
\[
 2\cos(B-q)-1=8\sin(b/2)\sin((B-p)/2)\cos((b+B-p)/2)>\tfrac25 b.
\]
Indeed \(\sin(b/2)\ge b/\pi\), \(\sin((B-p)/2)>1/3\), and \(\cos((b+B-p)/2)>1/2\) for \(p<1/500\), \(0<b\le3p/2\); use \(\pi<10/3\). The left side is less than \(2q\), so \(b<5q<375p^2\). Thus \(p<407p^2\), a contradiction. The checker applies this only when \(p/\pi\le1/2000\), implying the claimed radian bound.

## Baseline receipt

Exact scoped replay with the branch rules above closes all 115 no-\(X\) profiles and all 17 profiles with three occurrences of rank 4 (the two scopes are disjoint). The per-profile limits are 100 boxes and depth 18. This proves both claimed restrictions.

## Generic exact triangle boundary blow-up

This refinement acts only on a fixed ranked placement, and only within an explicit neighborhood of a collapsed equilateral triangle. It never presumes that a row's first unresolved box contains all possible solutions.

Let \(B=\pi/3\), and suppose a rank cutoff \(k\in\{1,2,3,4\}\) has exactly three occurrences at or above it. Give the five ordered old virtual angles base values \(0\) below the cutoff and \(B\) above it. Each chord base is now \(B\), unless both of its input bases are \(B\), when it is zero. Give any used novel label its consequent base value, requiring consistency with its other occurrences. Skip this cone reduction if the base chord labels disagree, or the base closure sum is nonzero. The exact interval tests still apply.

Let \(\delta_i\) denote deviation from each virtual base, and put \(p=\max_{0\le i<5}|\delta_i|>0\). The angle sum gives \(\sum m_i\delta_i=0\). Since there are only three large-base angles with nonpositive deviations, the overall sum of all nonnegative deviations, and the magnitude of any partial sum of deviations, are each at most \(3p\). By the preceding coordinate contraction, extended to the closed angular square by continuity, the deviations of the used novel virtual angles have magnitude at most \(2p\).

At the chosen base word put \(e_j=(-1)^j\exp(-i s^0_j)\). The real and imaginary parts of the first-order closure term, divided by \(\sqrt3/2\) and \(1/2\), respectively, have integer coefficient rows. For each rank their coefficients are the sums of \(\operatorname{Im}(e_j)/(\sqrt3/2)\) and \(-2\operatorname{Re}(e_j)\) over the relevant prefix occurrences. Their errors at a physical solution have magnitude at most \(54p^2\), from \(27p^2\) before these rescalings.

For a chord equation \(F(a,b)-S_t=0\), the first derivative along the deviation vector, divided by \(\sqrt3\), contributes integer coefficients
\[
 (\epsilon_a-\max(\epsilon_a,\epsilon_b))\,\delta_a+
 (\epsilon_b-\max(\epsilon_a,\epsilon_b))\,\delta_b-\epsilon_t\,\delta_t,
\]
where each \(\epsilon\) is zero or one. In absolute value the second derivative along this segment is at most
\[
 2\big(\delta_a^2+\delta_b^2+(\delta_a+\delta_b)^2+\delta_t^2\big)
 \le20p^2.
\]
Thus the normalized linear row has magnitude at most \(10p^2/\sqrt3<54p^2\) at a physical solution.

Include the exact weighted angle-sum row, the two closure rows, and all nonzero chord rows. If both unit coordinate vectors \(e_{k-1}\) and \(e_k\) belong to the rational row span, express them as linear combinations of these source rows, and let \(C\) bound the two sums of the absolute values of the multipliers. The standard-library checker computes rational elimination and verifies the two combinations by direct multiplication. Ordering gives \(p=\max(\delta_{k-1},-\delta_k)\), so a physical solution would satisfy \(p\le54Cp^2\). Consequently a box is rejected if its ordinary coordinates give \(p<1/(54C)\), tested using \(\pi<22/7\). If the rational row-span test fails, the proof claims no cone rejection.

## Piecewise-linear contraction supplement

The triangle-cone replay leaves 167 profiles. Five of them can also be excluded without evaluating any trigonometric interval. Let \(f(a,b)\) be the virtual angle of \(F(a,b)\). From the strict coordinate contraction in the ranked ledger and continuity on the closed square, for every two chord equations with virtual angles \(t=f(a,b)\) and \(u=f(c,d)\),
\[
 t-u \le (c-a)_++(d-b)_+ .
\]
Compare both pairs with \((\max(a,c),\max(b,d))\): its value is at most \(u\), and the drop from \(t\) to that value is bounded by the two coordinate changes. The inequality applies also to three fixed chord triples, \((0,0,B),(A,A,A),(B,B,0)\). Physical positive deficits and their chord equation also imply
\[
 a+t>B,\quad b+t>B,\quad a+b+t<2B.
\]
The lower bounds follow by evaluating \(F(a,B)=S_{B-a}\), and the upper bound follows by the strictly contracting change from \((B,b)\) to \((a,b)\), with \(f(B,b)=B-b\).

Scale angles by \(15/\pi\), making \(A=3\) and \(B=5\). The seven variable virtual angles are already fully ordered in each profile. Split into eight charts by the position of the constant \(A\) among them, allowing equality on adjacent charts. Every positive part above is then an affine expression of fixed sign. Add the weighted angle-sum equality and encode every strict constraint with a common positive slack \(\varepsilon\); a physical solution gives some \(\varepsilon>0\) because there are only finitely many constraints. For each of five profiles and eight charts, the exact validator checks a nonnegative rational combination of inequalities that proves either \(\varepsilon\le0\) or a constant contradiction. Thus there are only 162 remaining necessary profiles. The supplied certificates can be checked using the Python standard library alone; no numerical solver is called by the validator.

## Replay

Run `python verify.py` using Python and Node.js, and compare stdout to `replay.txt`. Running with `--profiles` adds one final line, which is the checked `profiles.json` list. Then run `python verify-duals.py` and compare stdout to `dual-replay.txt`. The interval stage uses at most 150 visited boxes and depth 23 per profile; reaching a limit always preserves the row. The updated interval pass excludes 4,774 of the 4,941 ranked profiles, leaving 167 on 78 words before the 40 exact dual checks remove five more. The resulting 162 profiles are necessary, not examples: the existence of a physical eight-distance seven-cycle with five distinct turn deficits, or of a 17-point set containing it, is not established.
