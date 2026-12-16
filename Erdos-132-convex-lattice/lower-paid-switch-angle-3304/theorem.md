# The strict lower-middle mark ledger reduces to adjacent paid switches

**Theorem.** Assume the original weak-minimum strict lower-middle hypotheses of 3293 at \(n=25,26\): three largest distances \(D>1>d\), \(p=D^2-1,\delta=1-d^2,\sigma=D-1\), \(2p/3<\delta<p-2\sigma^2\), original minimum at least \(\sqrt{D^2-1/4}-\sqrt3/2\), original diameter forest with at least four nontrivial components and a retained path of order at least eight, and no pins or hidden leaves. Then two original distances are rare (each on at most \(n\) unordered pairs), except possibly the following necessary original configuration, which this theorem does not assert to be realizable:

* \(n=26\); no cuts; an original \(P_8\) and three bare edges; one real ordinary double at each jump.
* The only two missing active marks are the adjacent switch chords \(v_1v_4,v_2v_5\), or their reversal along \(v_0,\ldots,v_7\), and **both actually have length \(d\)**.
* All three damaged interior centers \(v_2,v_3,v_4\) (or their reversal) each have exactly one actual single paying both true flank slots. The outer two actual central projective gaps agree and are strictly larger than the middle gap.

This treats all actual-cut scopes already handled by 3293, the full order-25 strict lower mark/arm scope, and every order-26 scope with at most one missing switch. It does not resolve the displayed adjacent row or the full Erdős conjecture.

## Local terminal credits and the correct residual count

Use the reduction of 3293: the only residual budget before this proof is no cut, \(h=4,B=3,R=8,b=2,f=0\) at 25 or 26, so the original active population is \(a=14\), all four vacancies have one actual ordinary double, and \(e=n-18\) actual singles. Work entirely in the original polygons. Their exact scale and split of outside contacts are those in 3293: separate actual missing-mark \(d\)-pairs, two true normal flank slots for actual singles/doubles, and a genuine leaf fallback incompatible with singles or an assigned double. The inside-\(F\) upper bound is \(s=n-a\) (the diameter bound). In particular \(D<26/25,p<51/625\).

The six special bare credits of 3303 apply unchanged even when a switch elsewhere is omitted: their true mates and neighbors only use the actual two jump geometry, and the original wedge/slot classification with missing switches is already verified in 3293. At a damaged nonstar terminal pivot, the same proof gives the special credit if a missing mark is on its inward flank. Indeed the actual common reference mate is still the terminal mate; its exact unit witnesses, when present, are the original inward switch and the actual outward crossed leg. The angular prohibition of a double in 3303 uses only this real common mate, one actual missing mate-to-flank witness, and the unchanged original two slots. It applies here, and no fallback is owned by a pivot. For singles, if both witnesses fail the two shorter angular comparisons of 3303 prevent both flank ties. If only the inward witness fails, its other, marked, flank is ordinary at an actual vacancy. The same narrow-marked-flank obstruction of 3303 applies at this pivot: the marked span would be less than \(6p/5\), its jump must be fully marked by its actual opposed diameters and Ptolemy, and that full jump forces span \(>p\) and the strict lower-band gain too small. A damaged pivot with only its outward flag absent may conservatively lose one credit. An intact pivot has its old credit.

An interior center has no double, cut exit or active leaf fallback; only its own actual single contacts can charge its two true flank slots. Its original \(e_U\) credit can fail only if it has exactly one actual single that ties both actual neighbors at \(d\): for zero singles it is empty; for two or more it can pay at most \(2\le e_U\). If both of its true local switches are marked, the intact 3293/3292 four-step interior comparison already forbids such a single. Thus only the two middle sites of an actual missing three-edge switch can be damaged interiors.

Let \(j_d\le2\) count missing marks that are actual \(d\)-pairs, and \(L\) the number of lost pivot/interior credits in the foregoing count. There are eight special and four strictly interior credits before these losses. The original outside and inside counts therefore give
\[
                   \mu(d)-n \le e-12+j_d+L.
\]
A failure at 25 needs \(j_d+L\ge6\), at 26 it needs \(j_d+L\ge5\). No credit here uses a virtual point as an exterior pair.

## A directly paid switch cannot make both of its interior centers lose credit when the other switches are marked

Consider an original interior center \(U=v_i\) of the actual \(P_8\), with real neighboring same-row polygon vertices \(P=v_{i-2}\), \(Q=v_{i+2}\). Use the original increasing corrected projective directions of the four consecutive actual diameter vectors on \(v_{i-2},\ldots,v_{i+2}\), and call their three positive **half** gaps \(l,c,r\), all \(<\pi/6\). The two same-row chords based at \(U\) have lengths \(2D\sin l,2D\sin r\). The angle of the true inner wedge \(PUQ\) is \(\pi-l-2c-r\): each same-row chord is the difference of its two equal-length corrected diameter vectors, so its forward direction is their mean angle plus the same quarter-turn; one direction is reversed at \(U\). The true inside-slot ray of a single that ties both at \(d\) therefore obeys
\[
 F(l)+F(r)=2c,\qquad
 F(x)=\arcsin\!\left(D\sin x+\frac{\delta}{4D\sin x}\right)-x .
\]
The arcsines exist under the assumption of a real single; this uses actual \(d\)-flank distances.

For the original three-edge switch on each side define \(P_L=8D^2\sin l\sin c\cos(l+c)\), \(P_R=8D^2\sin r\sin c\cos(r+c)\) (the deficits from \(D^2\) of the actual switch chord squares, by the alternating corrected vector identity in 3285). Suppose one is a true marked switch so its deficit is \(p\), and the other is a directly paid missing switch so its deficit is \(p+\delta\). Relabel so the missing side is \(r\). We prove that the center cannot pay both when \(c\le r\).

The half-gap identity is strictly increasing in either gap under the physical bounds below \(\pi/6\) (differentiate \(\sin r\cos(r+c)\), obtaining \(\cos(2r+c)>0\)). Thus
\[
 8D^2\sin^2c\cos(2c)\le p+\delta<102/625 .
\]
Since initially \(\cos(2c)>1/2\), this gives \(\sin^2c<51/1250\) and \(\cos(2c)>574/625\); putting that back gives \(\sin c<3/20,\ \cos c>79/80\). Also \(\cos(l+c),\cos(r+c)>3/4\): use \(\cos l,\cos r>6/7\), \(\cos c>79/80\) and the bounds for both sines. Therefore for \(x=l,r\) with \(P_x=8D^2\sin x\sin c\cos(x+c)\),
\[
 \frac{\cos(x+c)}{\cos x}=\cos c-\tan x\sin c>\cos c-\frac7{36}P_x .
\]
By monotonicity of the arcsine derivative above \(\sin x\), \(F(x)\ge\delta/(4D\sin x\cos x)\). Thus the claimed paid-both equality would imply
\[
 \frac{c}{D\sin c}
 =\frac{F(l)+F(r)}{2D\sin c}
 > \frac{79}{80}\left(\frac{\delta}{p}+\frac{\delta}{p+\delta}\right)-\frac7{18}\delta
 >\frac{79}{80}\frac{16}{15}-\frac7{18}\frac{51}{625}
 >\frac{80}{79}.
\]
Yet \(c/(\,D\sin c\,)\le1/\cos c<80/79\) (integrate the derivative of arcsine up to \(\sin c\)). Contradiction. In particular, if a directly paid missing switch has two interior middle sites and the other switch of each is truly marked, the middle site with the smaller actual central gap cannot lose its interior rebate (either if the gaps coincide). This uses direct realization at \(d\), not merely absence of the mark.

## Finish by original positions

If no switch is absent, 3303 already closes the case. With one missing switch and one missing vacant leg, at most two original interiors lose credit, and at most one terminal pivot loses credit through its outward flag. If the switch is not actually \(d\) then \(j_d\le1\), giving \(j_d+L\le4\). If it is \(d\) and its two middle sites are interior, the preceding lemma saves at least one of the two interior credits, again \(j_d+L\le4\). If an end switch has a pivot as one middle site, already at most one interior credit is lost. Thus both orders close.

With two missing switches there is no vacant leg missing, so there is no lost terminal pivot credit. Number a switch by the index \(j\) of its chord \(v_jv_{j+3}\), \(0\le j\le4\). Its possibly damaged interior set is respectively \(\{2\},\{2,3\},\{3,4\},\{4,5\},\{5\}\). Adjacent missing switches have union of size at most three. Nonadjacent missing switches with both middle sites interior on each directly paid switch allow the smaller-gap saving on each such switch (neither neighboring switch is the other missing mark). If the union has size four, the pair must be \(1,3\); with \(j_d=2\) there are two savings, and with \(j_d=1\) the paid switch gives one saving. If the union has size three with nonadjacent switches and \(j_d=2\), at least one missing switch is interior and directly paid, saving at least one. The other budgets have \(j_d+L\le4\) already. This closes both orders except adjacent switches with union size three, both paid directly at \(d\), and all three damaged interiors losing credit at 26. These are \(1,2\) and their reversal \(2,3\).

For this last row, the two equal original deficits \(p+\delta\) share the middle central half gap; strict monotonicity of the switch expression forces the two outer central half gaps equal. At either outer interior center its other switch is marked. If its central gap is no larger than the middle one, the preceding local lemma saves that outer credit, contradicting the only remaining budget. Thus both equal outer gaps are strictly larger than the middle gap. No further exclusion is claimed.

[Immutable antecedents](antecedents.tsv). The optional [rational and position check](verify.js) reproduces [replay.txt](replay.txt).
