# No diagonal two-omission single-fan case in the low connected P8 branch

Normalize the second original distance to one. At \(n=25,26\), consider a putative Erdős–Pach rarity failure with one original diameter tree of retained order eight, no actual cuts, exactly three original selected pivots, all with common-minimum displacement \(m\), and scale \(1/m\le9\). Assume exactly two original omitted leaves, both in the **same** actual fan. Retention only describes the path; every original site and pair is kept.

**Theorem.** The full selected fan angle \(\theta\) cannot equal the actual diagonal unit-mark angle \(c\), defined by \(F(c,c)=1\) below. This is only the same-fan diagonal case. Split omissions and non-diagonal angles are not claimed closed, nor any full P8 or unrestricted result.

Let \(e\) count original active unit pairs, \(J\) original two-support isolates, and \(i\) original pins. The true unit count [2946 §1][2946][2946] gives \(e+J\ge9+u+i\), where \(u=2\) is the number of omitted leaves. By [3218][3218] \(i\ge1\), while \(e\le7\) and \(J\le5\) (three actual selectors and two ordinary junctions). Thus equality holds throughout: \(i=1,J=5,e=7\). All five original switches and both ordinary wrap marks are actual units. Every switch reads its true atomic end angles, not a substituted angle on the retained path. Use the six genuine retained full turns and eight original positive atom angles as in [3276 §2][3276][3276].

## Uniform strict scale of the diagonal branch

The marked atom formula [3276 §2][3276] is F(a,b)^2=D²[1−8 sin(a/2)sin(b/2) cos((a+b)/2)]. The equal-pair square formula is F(c,c)=D(2cos c−1) on the physical root, so cos c=(1+1/D)/2 and ρ=√(1−1/D)=2 sin(c/2). The diagonal map on (0,π/3) is positive and strictly decreasing. At fixed a+b, the equal split maximizes the positive sin(a/2)sin(b/2) product and minimizes F; hence F(a,b)=1 forces a+b≥2c. Use the three disjoint marked true switches between runs 1–2, 3–4, 5–6. Their six atom roles are distinct (one genuine atom per run) and there are exactly 8 atoms, since 2 actual intermediate leaves are omitted from 6 full turns. Each leftover atom exceeds ρ²: its original diameter-circle mate chord is ≥m, so its angle is ≥m/D>(D−1)/D=ρ², since a real common-min near-selector has displacement m>D−1 by [2946 §2][2946]. Thus the total true angle exceeds 6c+2ρ².

If c≥1/3, then ρ²>11/100 by the cosine polynomial 2(1−cos(1/3))>2(1/18−1/1944)=107/972, and ρ>331/1000 by 2(sin(1/6))>2(1/6−1/1296). The angle sum exceeds 2.22. But the original exchanged-wrap angular bound from [2946 §2][2946] (also used in [3276 §1][3276]) says it is ≤π−2acos(1/D)≤22/7−2√2ρ<22/7−(707/250)(331/1000)<2.22. In the middle inequality use acos(1/D)=2 asin(ρ/√2)≥√2ρ. Hence c<1/3. Then D<9/8 by cos c>17/18, cos(c/2)>71/72 and sin(3c)<sin 1≤101/120. The ideal all-c ordinary wrap has length
    W(c)=D sin(3c)/cos(c/2) < (9/8)(101/120)(72/71)<1.
This is a comparison vector, not a claim that the ideal board exists.

## Monotone three-interval wrap lemma

Write a retained P0→P6 wrap using six alternating directed edges of magnitude D, whose strictly ordered corrected headings are φ_0,…,φ_5. Rotated by a right angle and scaled by D, its vector is the sum of the integrals of exp(it) over three ordered intervals [φ_0,φ_1], [φ_2,φ_3], [φ_4,φ_5]. Thus the interval lengths are full turns 1,3,5 and the gaps are 2,4; for P1→P7 the paired full turns are 2,4,6 and gaps 3,5, with the sign rotation harmless. These are the actual retained path chords, which remain the original wrap slots by [3276 §2][3276] / [3234 §2][3234]. There is no equality substitution on a hidden original switch.

If all three paired lengths of either wrap are ≤c and both separating turns are ≥c, its length is ≤W(c). Indeed reducing the two gaps to c while keeping the three interval lengths fixed shrinks pairwise midpoint direction differences. Differences are in (0,π) from the original wrap angle budget, so the cosine formula increases the sum's squared norm. It remains to see that all three interval lengths can be increased to c with gaps fixed. For either outer interval, translate the parameters to hold the other intervals fixed (this only globally rotates the vector). The newly added endpoint has angular differences at most 4.5c<π/2 to all interval midpoints. The derivative of the norm squared is twice its inner product with the vector sum, hence positive. For the middle interval keep the first interval and middle start fixed and extend the middle endpoint u to the right, translating the right interval by the same amount. Write A,B,C for the three integral vectors and V=A+B+C. Then V'=exp(iu)+iC. The angles from u to their midpoints are in absolute value at most (2.5c,0.5c,1.5c), respectively, and |C|≤c. Thus
    Re(conj(V) V') ≥ |A|(cos(2.5c)−|C|)+|B|(cos(0.5c)−|C|)+|C|cos(1.5c)>0.
All coefficients are positive using c<1/3 and cos x≥1−x²/2 at these positive bounds. This extension gives the all-c vector. Direct alternating geometric sum yields W(c)=2D sin(c/2) sin(3c)/sin c. Therefore no actual original unit wrap has the described sign configuration.

## Exact necessary sign filter and the two remaining shapes

The three selected full turns equal \(c\) in this branch. For each true marked switch joining consecutive runs, the signs of its two actual atom angles relative to \(c\) are opposite, by strict decrease and symmetry of \(F\) and \(F(c,c)=1\). In an untouched run its two switch-role signs, when both exist, equal its sole full turn sign. A selected untouched run has sign zero. At an affected run the full turn strictly exceeds every endpoint atom: if any constrained endpoint sign is nonnegative, its full sign is \(+\), so this is impossible for a selected run; if all constrained endpoints are negative, relax an unselected full sign to any of the three choices. Any consecutive full turns have sum at least \(2c\) by their true connecting mark, so a negative full sign requires a positive neighbor. Reject either actual wrap if its three paired signs are \(\le0\) and both interleaving signs \(\ge0\), by the interval lemma above. These are only necessary sign conditions.

The exact integer [roster check](wrap-sign-check.js) lists the possible patterns. In the one-affected-fan diagonal case the only survivors up to reflection are \(000++-\) (affected run 4) and \(0000++\) (affected run 5). Both occur among exclusively diagonal rosters in the preceding loose comparison. The additional split-fan counts in the same check are only relaxations, not realizable cases or theorem claims.

## Excluding \(000++-\)

The same-fan diagonal sign pattern \(000++-\) up to reflection has full turns \((c,c,c,x,y,z)\) with \(x>c,y>c,0<z<c\), and affected run 4. Its true first atom is \(c\) by the run-3 marked switch. Write its middle atom as \(b\): its true last atom is \(z\), since the run-4/5 and run-5/6 actual marks give \(F(\text{last},y)=F(z,y)=1\) and the unit involution is unique. Thus \(x=c+b+z\). An actual original consecutive mate chord of this middle atom is \(\ge m\) and \(\le Db\); consequently \(b\ge m/D>8/81\) (using \(D<9/8\) from \(c<1/3\)).

## Both real wraps fix the middle atom as a function of c

Use normalized actual signed edge directions \((-1)^j e^{i\phi_j}\) with \(\phi_0=0\) and the successive corrected gaps equal to the six actual full turns. Put
\[
 H=1-e^{iy}+e^{i(y+z)},\quad
 \Phi=3c+x+y+z,\quad \eta=\arg H.
\]
The actual marked run-5/6 switch gives \(|H|=k\). Because \(y>z>0\), \(y+z<\pi/3+1/3<\pi/2\) and
\(H=e^{i(y+z)/2}(2\cos((y+z)/2)-e^{i(y-z)/2})\), its real and imaginary coordinates in the unrotated frame are positive, and \(0<\eta<(y+z)/2\).

The normalized wrap from \(P_1\) to \(P_7\) is
\[
 W_2=-k e^{2ic}+e^{i(3c+x)}H.
\]
The initial equal three terms combine by \(-e^{ic}+e^{2ic}-e^{3ic}=-k e^{2ic}\); the last three terms are the displayed rotation of \(H\). Each summand has modulus \(k\), and the actual marked wrap has modulus \(k\). Their relative phase before subtraction, \(x+c+\eta\), is in \((0,\pi)\): \(x<\pi/3\), \(c<1/3\), \(\eta<(y+z)/2<(\pi/3+1/3)/2\). It therefore equals \(\pi/3\). In particular
\[
 x=\pi/3-c-\eta,\qquad W_2=k e^{i\psi},\quad \psi=2c+2\pi/3.
\]
The other actual wrap has normalized vector \(W_1=W_2+1-e^{i\Phi}\) because only the first and last edges differ. Its marked length \(|W_1|=k\) also holds. Expanding and dividing by \(4\sin(\Phi/2)>0\) gives
\(\sin(\Phi/2)=k\sin(\psi-\Phi/2)\), so
\[
 \Phi=2\arg(1+k e^{i\psi}),
\]
with the actual branch \(0<\Phi<\pi\) supplied by the original angular budget. The real part inside the argument is \(>1-k>0\).

The reversed true marked triple is
\(H'=1-e^{iz}+e^{i(y+z)}=e^{i(y+z)}\overline H\).
Its phase is \(\beta=y+z-\eta=\Phi-2c-\pi/3>0\), with the equality following from the solved \(x\). Define \(Z=1-k e^{i\beta}=e^{iz}(1-e^{iy})\) and \(\gamma=\arg Z\). The real part of \(Z\) is strictly positive, and the displayed chord gives \(\gamma=z+y/2-\pi/2\) on the true branch (both \(y,z\) in their above physical intervals). Thus
\[
 b=x-c-z=\beta-2\gamma-\psi.
\]
This expression uses both genuine wrap lengths, one genuine unit switch, and no inferential equality between an affected full turn and an atomic angle.

## Exact contradiction for the actual middle atom

First \(c>c_0=5/16\). Otherwise \(D\le 1/(1-c_0^2)=256/231\) by \(\cos c\ge1-c^2/2\), and the retained mate span of an actual selected turn is \(\ell=2D\sin(c/2)\le(256/231)c_0\). The near-selector identity in [3276 §1][3276], with its actual selected displacement \(m\), gives \(D^2=1+m^2+2m\sqrt{1-\ell^2/4}>1+1/81+(2/9)(98/100)\). The latter exceeds \((256/231)^2\); both comparisons are exact rational inequalities verified by [wrap-guards.py](wrap-guards.py).

Treat the solved phase formulas as functions of \(c\in[c_0,c_{\rm actual}]\), with \(\varphi=\arg(1+k e^{i\psi})\), \(\beta=2\varphi-2c-\pi/3\), and \(\gamma=\arg(1-k e^{i\beta})\). The angle \(\psi\) is in \((0,\pi)\), \(0<k<1\), and the two complex arguments lie in the right half-plane, so there is no branch issue. The exact rational endpoint test shows \(\cos\psi+k<0\) at \(c_0\), and each summand strictly decreases on the interval. With \(k'=-2\sin c<0\),
\[
 \varphi'=\{k'\sin\psi+2k(\cos\psi+k)\}/|1+k e^{i\psi}|^2<0.
\]
Hence \(\beta'<0\). The real actual \(\beta>0\), and all earlier \(\beta\) are greater and \(<2\pi/3\) since \(2\varphi<\pi\). Thus \(\sin\beta>0\) throughout. Direct differentiation gives
\[
 (\beta-2\gamma)'=\frac{(1-k^2)\beta'+2k'\sin\beta}{|1-k e^{i\beta}|^2}<0.
\]
So \(b(c)=\beta-2\gamma-\psi\) is strictly decreasing on this interval.

At \(c_0\) the exact rational complex interval check computes the phase
\[
 e^{i b}
 =e^{i\beta}\,\frac{\overline Z}{Z}\,e^{-i\psi},\qquad
 e^{i\beta}=\frac{1+k e^{i\psi}}{1+k e^{-i\psi}}\;e^{-i(2c+\pi/3)}.
\]
It certifies positive real part and imaginary part strictly between zero and \(9/100\), using alternating degree 12/13 and adjacent degree 10/11 rational Taylor bounds at \(c_0\) and \(2c_0\), and a rational bracket for \(\sqrt3\). These data give \(b(c_0)\in(0,\pi/2)\) without an argument-wrap ambiguity: \(0<\beta(c_0)<2\pi/3\), \(-\pi/2<\gamma(c_0)<0\), \(2\pi/3<\psi(c_0)<\pi\), so the literal expression \(b(c_0)\) is in \((-\pi,\pi)\). As \(\sin(8/81)\ge8/81-(8/81)^3/6>9/100\), it follows that \(b(c_0)<8/81\). The actual \(b\) is smaller still, contradicting its original chord lower bound. Therefore this same-fan diagonal profile is impossible.

## Excluding \(0000++\)

The actual full turns are \((c,c,c,c,x,y)\) with \(x,y>c\) and affected run 5. Its genuine first atom is \(c\) by the run 4–5 mark. The remaining two atom angles are each at least \(m/D>8/81\) by their original consecutive mate chords and \(D<9/8\). Thus \(x>5/16+16/81>1/2\), using the same \(c>5/16\) genuine minimum bound just proved.

For the true normalized odd wrap with six alternating diameter edges, group the first two paired intervals, each of length \(c\), as one vector of modulus \(K=4\sin(c/2)\cos c\). Its direction relative to the third vector, of modulus \(2\sin(x/2)\), differs by \((5c+x)/2\). For example the first group is \(-4i\sin(c/2)\cos c\, e^{3ic/2}\) in the frame of the first edge and the third vector is \(-2i\sin(x/2)e^{i(4c+x/2)}\). Consequently the square of the normalized modulus is
\[
 G(x)=K^2+4\sin^2(x/2)+4K\sin(x/2)\cos((5c+x)/2).
\]
For \(x\in[1/2,\pi/3]\),
\[
 G'(x)=2\sin x+2K\cos(5c/2+x)>2\sin(1/2)-K>0,
\]
because \(5c/2+x<2\pi/3\), \(K<2/3\), and \(\sin x\) is increasing there. The actual \(x<\pi/3\) since its extreme mates are distinct and cannot themselves be a diameter edge in the same original tree. At \(1/2\), use \(K>587/1000\), \(2\sin(1/4)>494/1000\), and \(\cos((5c+1/2)/2)\ge1-(13/12)^2/2=119/288\). These strict margins and \(k=2\cos c-1<905/1000\) follow from \(5/16<c<1/3\) and the exact rational guards in [wrap-guards.py](wrap-guards.py). They give \(G(1/2)>k^2\). Hence the actual odd wrap is longer than one before normalization, contradicting its genuine unit mark. This excludes the second profile and proves the stated theorem.

Reproduction: run \`node wrap-sign-check.js\`, \`node phase-000ppminus.js\` and \`python3 -IB wrap-guards.py\`. The three exact outputs appear in [replay.txt](replay.txt). The argument does not assume a particular count of lengths or exhaust the split-fan and non-diagonal branches.

[2946]: https://github.com/blakestone-x/math/blob/2a082ee200de011904d69098308e9e36b9e30ad5/Erdos-132-convex-lattice/all-order-connected-selected-minimum-transfer-2946/theorem.md
[3218]: https://github.com/blakestone-x/math/blob/f98711ebc03ea2d8f44dbcfc181c17bb4e34bdd3/Erdos-132-convex-lattice/connected-eight-common-minimum-pinfree-3218/theorem.md
[3234]: https://github.com/blakestone-x/math/blob/8ca5c9e9f34d488e61a8d90b7a77cbb62a7d6d18/Erdos-132-convex-lattice/connected-eight-common-minimum-hidden-six-3234/theorem.md
[3276]: https://github.com/blakestone-x/math/blob/b9e5f9dc27ca809b289223c26f199f36ad8eb0ef/Erdos-132-convex-lattice/connected-eight-hidden-five-selectors-low-scale-3276/theorem.md
