# Sharp 3/4 coefficient for crossing-attachment K3,3 cores with short exterior

**Theorem.** Let G be any finite connected simple graph containing a K3,3 subdivision H chosen to minimize its largest branch count K. Write J,r,q for second, third, fourth largest branch counts (with repetitions), v=|V(H)|, f=n−v. If K≥3J+4 and f+1<K−J, then G admits a positive integral witness Q_w(G)≅Z with max edge length ≤ceil(3n/4)+12. There is no restriction on where outside paths attach: they may cross branch networks arbitrarily. This is a new sufficient regime for the general witness bound, not the unrestricted theorem.

Primary Zhao et al arXiv:2612.31203v1 §4.2–4.3, Lemmas5.1,5.3,5.4 and Thm3.1. Important modifications: choose one-long metric b≈(K+J)/4 to balance the two distinct high-distance root geometries; choose shortcut length using its own root distance+parity, not global R. Full proof below. Independent internal cold proof audits passed.

## 1. Core metric and short attachment geometry

First apply the primary cut metric and BFS completion bound K+r+s(f), s(f)=min(f,2 floor(f/3)+1) (primary Main Theorem proof lines300–304; K≥3J+4>r+1). If it is ≤B=ceil(3n/4)+12, done. Otherwise n≥K+J+r+q+2+f and s(f)≤2f/3+1 imply
\[
(K+r-3J-3q)/4-f/12>12+1/2.
\]
In particular J+q<(K+r)/3, r+q≤J+q<4K/9 (r≤J<K/3), and K+r>50 hence K>37.5.

Label primary one-long K3,3 metric with a0=AB longest, second longest perimeter (primary labeling available), b2 avoiding three longest. Set
b=floor((K+J)/4), c least integer ≥q of parity opposite K,
x=ceil(K/2)+1, y=floor(K/2)+b, z=K+2−2b,
and branch lengths a=(K,x,y,z,y,x), b=(b,b,c).
Since K≥3J+4, b≥J+1, b≤K/3, c≤q+1≤b, x,y,z≥J. Thus all primary guards hold (K≥11), all prescribed lengths cover branch counts, and primary §4 gives exact cyclic quotient, shortest nonzero-winding circle length m>ρ=ℓ(D)/2=2K+2, and faces of length ≤ρ generating kerβ and retracting. Also β(z)≡Σ_e w_e z_e mod2 for all integral flows by primary Lemma5.1 and the following paragraph, so tied H shortest returns have equal winding by the primary diameter bound <ρ.

Assign a0 all unit segments; assign all other branches j segments of unit length except possibly one central segment. Every internal subdivision vertex can reach its nearest corner with cost ≤floor(j/2) (place the nonunit segment centrally). All segment weights ≤U=ceil(3(K+J+r+q)/4)+3: non-a0 max length ≤max(x+b,z+b) and a0 unit.

We claim every H-path (external, with no H internal vertex or edge) of edge count h<K−J has endpoints at core distance ≤max(U,h). Primary Lemma5.4 yields the following cases:
- Both ends on AB, its unit distance ≤h by maximal-branch minimality.
- Both off interior of AB. If on same branch, distance ≤that branch length≤U. Otherwise replace each endpoint by nearby corner with total added cost ≤(J+r)/2. The only corner pair whose distance might exceed L=max(x+b,z+b) is A,B, and primary Lemma5.4(3) excludes this situation for short H-paths (unless endpoints themselves A,B, already impossible by part1). Thus distance ≤L+(J+r)/2. Explicitly x+b≤3K/4+J/4+3/2, z+b≤3K/4−J/4+3, so this bound ≤3K/4+3J/4+r/2+3≤U.
- One endpoint internal on AB, other off AB. By primary Lemma5.4(2) latter is a corner C adjacent to one of A,B, say A; and former is at distance along AB ≤J from B. The other two neighbors of A are 3 and5 in primary labeling; from B=1 one reaches 3 by edges b1,a3 of total b+z, or 5 via a1,b2 of total x+c. Hence distance ≤J+max(z+b,x+c). First term z+b+J≤3K/4+3J/4+3. Second x+c+J≤K/2+J+q+5/2≤3(K+J+r+q)/4+3 since J+q≤K+3r. Symmetric case identical. This proves all short-path distance claims. This is the improved choice of b: offset the extra J from internal-AB endpoints by lowering z+b, while increasing x+b only within the existing (J+r)/2 budget.

Because f+1<K−J, every exterior H-path is short.

## 2. One local shortcut suffices within the 3/4 target

Attach unit simultaneous BFS forest F rooted at H (f edges), forming Y=H+F. Let the root of x be πx and its depth h_x. For unassigned edge xy with distinct roots, its Y-distance is t+d_H(πx,πy) where t=h_x+h_y, and the two forest portions plus xy give an H-path of count h=t+1. With equal roots, Y-distance t is the tree path length, splitting at lowest ancestor into two disjoint upward portions whose sizes differ at most one. In all cases the Y-distance is at most t+max(U,t+1).

Let T=U+ceil(3f/4)+4. Call an edge long if its Y-distance>T. Any long edge has either t+U>T or 2t+1>T, giving t>3f/4+3/2 (since U≥3K/4≥3f/4). Thus each of its two disjoint upward forest portions has >f/3 edges. Exactly as in primary Lemma5.3, any two long-edge pairs must match bijectively via nonempty intersections; otherwise three disjoint >f/3 portions lie inside F. The sum of corresponding lower-endpoint forest path lengths ≤2f−t_g−t_xy for any selected long g and another long xy.

If no long edge, assign all unassigned lengths their Y-distances; all shortest ties in Y project to shortest ties in H and differ by zero winding, so Thm3.1 applies.

Otherwise select one long edge g=ab. Let d=d_H(πa,πb), and choose its length w_g in {d+1,d+2} with w_g≡d+h_a+h_b (mod2). Then w_g≤max(U+2,t_g+3), and w_g≤T (since U≥3f/4 and t_g≤f). Set Z=Y+g. Every remaining long edge xy now admits a return of length ≤w_g+2f−t_g−t_xy. If w_g≤U+2, this is <U+2+f/2−3≤T. Otherwise w_g≤t_g+3, and route length <5f/4+3/2≤T (U≥f/2). Other distances only decrease. Therefore every remaining edge has Z-distance ≤T.

## 3. Local shortcut preserves the cyclic quotient and tied returns

Map Y to H collapsing each forest tree; map g at constant speed along any shortest H path between roots. Since w_g>d, this yields a nonexpansive retraction p:Z→H. Put β'=β∘p_*. The new fundamental circle C_g formed by g and a shortest Y return retracts by primary edge-coordinate test; its winding is zero, because the Y return projects onto a shortest H path between the same roots and old tied paths have equal winding. All core face retractions extend via p. Their classes together with C_g generate kerβ' by subtracting the g-coordinate and identifying H1(Y)=H1(H). Every retract circle C of nonzero winding must have ℓ(C)≥m (its projected flow has at least one nonzero-winding core circle and no greater norm). Such C cannot lie in Y: all simple circles there lie in H, restriction of any retraction would give one on H. Therefore C contains g, and its return off g in Y is strictly longer than shortest Y return (otherwise winding zero). Hence ℓ(C)>ℓ(C_g). Any calibration of C thus annihilates C_g and every core face, whose lengths ≤ρ<m, by primary Lemma2.1 and integrality. It is a nonzero integer multiple of β', but evaluating on core boundary D gives ℓ(C)≤ℓ(D)/2=ρ, contradiction. Thus R(Z)=kerβ' and Q(Z)≅Z.

Parity is preserved on all integral flows of Z: old cycles in Y have parity β; on fundamental C_g, total length parity is w_g+h_a+h_b+d=0 (even), as is β'(C_g). Adding these generators gives parity on full cycle lattice. Also ρ|β'(u)|≤N(u) for all integral flows u in Z, using nonexpansive p and core period/norm inequality (decomposition into directed simple cycles). For any tied shortest returns of length ≤T<ρ, their difference has even winding and norm ≤2T, so winding zero. Hence we may assign all remaining edge lengths their Z-distances and use primary Thm3.1 to preserve quotient, since all tied differences belong kerβ'=R(Z).

Finally check T<ρ. From the cut failure inequalities above K>37.5, r+q<4K/9; using f≤K−J−2,
T≤3(K+J+r+q+f)/4+9<11K/6+15/2<2K+2=ρ.
And T≤3(n−2)/4+9≤B. All core, forest and shortcut lengths fit. QED.

Scope: full crossing attachments permitted under K≥3J+4, f+1<K−J. No assertion for medium K/J or sufficiently long exterior; the latter is now the precise missing regime for extending this approach to all W(n). 

## 4. Remove the K≥3J+4 assumption entirely

**Strengthened theorem.** For any min-largest-branch K3,3 subdivision H, if f+1<K−J, then G admits exact witness Q_w(G)≅Z with max edge length ≤ceil(3n/4)+20. No further restriction on K/J or branch labeling. The proof is §§2–3 unchanged, with the following improved core length selection and larger guard.

Set B=ceil(3n/4)+20. If the primary cut metric using baseline r and two largest cut edges gives bound K+r+s(f)≤B (or max{K,r+1}+r+s(f) in tiny regime), done. Otherwise using n≥K+J+r+q+2+f yields K+r−3J−3q >82+f/3 (the tiny K=1 case trivially below B; K≥2 implies max{K,r+1} can exceed K only when r=K; then bound is K+r+1 and 1-unit correction, still impossible due J≥r and the same inequality with >78 in place of >82). In fact r=K gives bound 2K+1+2f/3 ≤3(K+J+r+q+f+2)/4+20 since J=r=K, so cut failure implies r<K and exact inequality >82. Thus K>2J+3q+82, K+r>82 and r<K/2 give K>54.6. Also r+q≤J+q<(K+r)/3<K/2.

**Labeling.** Fix longest core edge AB=a0. We want second longest branch J to map to one of a1,a2,a4,a5 (long perimeter slots excluding z=a3), and third longest r to map away from a3 and b2. The four edges incident to A or B other than AB map to slots a1,a5,b0,b1; all are automatically away from a3,b2. The four edges disjoint from AB form a K2,2 and map to a2,a3,a4,b2, where a2,a4 are opposite in this quadrilateral, as are a3,b2. If J,r both incident to A/B, choose their other-end labels placing J on perimeter; r may be arbitrary. If J incident, r disjoint, place J on perimeter and use the remaining free swap on the other side of K2,2 to place r on either a2 or a4 (each row/column contains one). If J disjoint and r incident, map J to a2, r automatically avoids short slots. If both disjoint and opposite, map them to a2,a4. The sole remaining case is both disjoint and adjacent. In that case the three longest edges fit into one primary two-corner cut: choose as centers their common endpoint and the endpoint of AB on opposite shore. Both adjacent edges cross this cut, as does AB. Use primary cut metric with baseline q (fourth greatest count), d=max(0,K−q−1), yielding bound max(K,q+1)+q+s(f). If this meets B done; if not, since q≤r<K, we get K+q−3J−3r>82+f/3 and therefore K≥3J+4. Apply original theorem of §§1–3 (its smaller additive +12 bound already suffices). Hence for remainder assume desired labeling exists.

**Improved one-long choice, without old 3b≤K guard.** Set
\[
b=\max\{r,\lfloor(K+J-3r)/4\rfloor\},\quad
c=\text{least integer }\ge q\text{ of parity opposite }K.
\]
Then b≥r≥1, c≤q+1≤b+1, b≤(K−q)/2: first candidate r since K>2r+3q; second candidate since J−3r+2q≤J−r≤K. Consequently 2b+c≤K+1, and z=K+2−2b≥q+2. Other branch totals x=ceil(K/2)+1,y=floor(K/2)+b are >J; b≥r and c≥q, so prescribed counts accommodated in chosen labeling. All lengths positive and ≤K (x≤K from K>54, z≤K from b≥1, y≤K from b≤K/2).

Primary one-long core proof remains valid for these broader parameter ranges, even though 3b≤K and c≤b may fail. Direct substitution into Table1 of primary §4.2 shows all nonface circle lengths ≥2K+3: using x+y=K+b+1, z+2b=K+2, the 4-cycle entries respectively 2K+1+2b, K+2x+c, 2K+3, and 2K+2+c−(K mod2), all ≥2K+3 by b≥1 and parity of c. The 6-cycle entries respectively 4K+4, 3K+3+c, 2K+4b+c−(K mod2), 2K+4b+2, 2K+4+c+(K mod2), likewise ≥2K+3. Faces T0=2K+2 and T1=T2=K+2b+1+c≤2K+2, all even. Thus every face is unique shortest circle using its own private perimeter edge and retracts; nonzero-winding circles longer than ρ=ℓ(D)/2=2K+2, giving Q=Z by primary Lemma4.1. The U cycle length 2K+2b+1 odd, so parity identity holds on all integral flows, exactly as in primary. Any pair of points lies on a common four-cycle of K3,3 (for points on disjoint edges use four endpoints; adjacent edges extend to four-cycle); all edge lengths≤K, so diameter≤2K<ρ, giving zero-winding tied H shortest paths by Lemma5.1.

**Short attachment estimates.** Same U=ceil(3(K+J+r+q)/4)+3, same central segment assignment. The direct bound L=max(x+b,x+c,z+b) on all corner pairs other than A,B follows by explicit routes (the x+c term matters if c=b+1). All vertex-pair distances used below are bounded by this L plus the indicated nearby-corner costs; no separate assertion L≤K is needed here. In fact b cannot be1 in this regime (r=1 and K+J−3r<8 would imply K<11), so z+b≤K; and x+c can exceed K only if b extremely close to K/2, excluded by K>2J+82 and b≤max(r,(K+J)/4)≤K/2−20. The only changed estimates are
\[
(K+J-3r-3q)/4-1\le b,\qquad
(K-J-r-3q)/4-1\le b\le(K+J+r+3q)/4.
\]
For the lower bounds use the floor candidate, and J≥r; upper for candidate r follows 3r≤K+J (since K>2J), and floor candidate immediate. Therefore
x+b+(J+r)/2≤3(K+J+r+q)/4+3/2,
x+c+(J+r)/2≤3(K+J+r+q)/4+5/2 (since c≤b+1),
z+b+(J+r)/2≤3(K+J+r+q)/4+3,
and z+b+J≤3(K+J+r+q)/4+3. Also x+c+J≤3(K+J+r+q)/4+3 as before. These are exactly all distance cases in §1, and all nonlong segment lengths ≤U (x,y,z bounded by x+b,z+b up to at most 1/2 due ceil/floor; in fact y≤x+b and z≤z+b). No change to Lemma5.4 assumptions since K>2J. All H-paths short by f+1<K−J.

Thus apply §2 local shortcut and §3 preservation exactly. Final bound T≤3(S0+f)/4+9≤3(n−2)/4+9<B, and T≤3(2K+r+q−2)/4+9<15K/8+15/2<2K+2=ρ using K>54.6. This proves the strengthened full short-exterior regime.

## 5. Extension to a longer-exterior regime and improved parity preservation

The same proof extends past f=K−J. Write S0=K+J+r+q. A sufficient exterior condition, in addition to the short regime already proved, is
\[
K-J-1\le f\le \min\{9S_0/7,\ 3(K-J)/2-4,\ (7(K-J)+r+3q)/5\}.
\]
Then max witness length ≤ceil(3n/4)+20 as above. In particular arbitrary crossing paths are permitted outside some diameter-controlled short regime, up to about 1.3–1.4 times the largest branch when other branches are small. This is a further partial theorem, not a general improvement of the universal W(n) bound.

Use §4 core length choice with same cutoff B=ceil(3n/4)+20. If bad labeling and failed q-cut, K≥3J+4 and use original b=floor((K+J)/4), whose short attachment estimates and broad core bounds hold independently of f. In all cases that still require completion cut failure gives
K+r−3J−3q>82+f/3, K>2J+82, r+q<K/2, K>54.6.
Set U=ceil(3S0/4)+3, T=U+ceil(3f/4)+4 as before. Now the short attachment distance bound only applies to h<K−J. All core vertex distances are at most
R=max{U, K+(J+r)/2+2}.
Indeed for two vertices off interior AB, nearest corners with total cost ≤(J+r)/2 and any corner distance ≤K (or ≤L unless AB). Same branch ≤K. For one vertex on AB and another near a corner C, average routes via A and B and primary explicit d(A,C)+d(B,C)≤K+c+3 give distance ≤K+(J+c+3)/2≤K+(J+r)/2+2. Core bound L≤K already checked.

For a long remaining edge, still denote t total forest portion count. If roots distinct and its exterior H-path has h=t+1≥K−J, then t≥K−J−1. Otherwise the improved short attachment lemma applies: when both roots lie on AB, they have H-distance ≤h and hence 2t+1>T; otherwise H-distance ≤U and t+U>T. Same-root long edge has t>T. Thus all long edges satisfy at least one of
t≥ K−J−1, t>(T−1)/2, t>T−U,
and the middle possibility is needed only for short AB–AB attachments. Under the displayed exterior constraints each of these bounds strictly exceeds 2f/3+1: the first by f≤3(K−J)/2−4; middle by T≥3(S0+f)/4+7 and f≤9S0/7; last by T−U≥3f/4+4. Consequently same matching-overlap proof for all long edge pairs as in §2.

If any short AB–AB long edge exists choose it as g, with parity-corrected local length w_g∈{d+1,d+2}, where d root H-distance≤t_g+1. Then every other long return via g is ≤2f−t_xy+3<4f/3+2≤T, using f≤9S0/7 and T≥3(S0+f)/4+7.

Otherwise all long t≥min(3f/4+4,K−J−1). Choose any such g, same parity local length w_g≤R+2. If 3f/4+4 is the smaller, via-g return ≤R+2+2f−2(3f/4+4)=R+f/2−6≤T, since R−U≤(K−J)/4+2≤f/4+9/4. If K−J−1 is smaller, route ≤R+2+2f−2(K−J−1). If R=U this fits T using f≤3(K−J)/2−4. Otherwise substitute R=K+(J+r)/2+2: upper bound =−K+5J/2+r/2+2f+6. Subtract T≥3(S0+f)/4+7; difference ≤−7(K−J)/4−r/4−3q/4+5f/4−1≤0 by f≤(7(K−J)+r+3q)/5. This covers all long returns. Also w_g≤T: if R=U trivially; otherwise R−U≤f/4+9/4<T−U−2 for f≥1, with small f excluded by K−J−1≥1. Hence all weights fit T≤3(n−2)/4+9<B.

**Improved parity handling when T≥ρ.** The proof in §3 that R(Z)=kerβ' for a single shortcut g is unchanged and did not use T<ρ. For final ties we can use either T<ρ as previously, or the following sharper projection argument. Suppose T≥ρ=2K+2. Since T≤3(S0+f)/4+9, we have S0+f≥(8K−28)/3. Cut failure also gives S0+f<4K+4r−8J−8q−246≤4K−4J−8q−246, hence J+2q<K/3−59. In particular R≤max(U,K+(J+r)/2+2)≤max(5K/4+4,4K/3−57), which yields 3R<4K+4=2ρ as K>54.6.

Any shortest return in Z using g cannot visit H both before and after g: otherwise the portion from last H vertex before g to first after is up through a rooted forest, crosses g and descends through a rooted forest, of length h_a+w_g+h_b>d_H(πa,πb), and can be strictly shortened. Thus its projection to H consists of the chosen shortest path for g, plus at most one H subpath, itself shortest (else shorten original return). A return not using g projects to at most one shortest H subpath. Also two shortest paths from same source to target using g must traverse g in same direction, because on any shortest path the distance from given source increases strictly by each edge length. Their projected g terms therefore cancel in the difference. So differences between two tied shortest returns project to flows of norm ≤2R if both use g or neither does, and ≤3R if exactly one does. Since 3R<2ρ, the norm-period inequality bounds absolute β' difference <2. Parity gives it even, hence zero. Thus no tied return relation changes quotient and primary Thm3.1 completes. This argument uses only one shortcut and does not assume the total return length below ρ.

This completes the extended parameter regime.
