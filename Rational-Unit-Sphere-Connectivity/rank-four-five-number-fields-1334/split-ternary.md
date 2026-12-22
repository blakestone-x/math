> Private review queue, December 22, 2026. Independent internal audit passed for the scoped theorem. Chronological candidate/awaiting-audit wording below predates the final review; external acceptance and priority are not asserted. The files in this packet are not yet published to main.

# Split ternary unit-quadric graphs connected over every infinite field, uniform diameter at most five

Theorem. Let K be an infinite field, char K≠2, Q nondegenerate of rank3 representing1, with W=e⊥ isotropic. Then for every c∈K graph X={x:Q(x)=1}, adjacency B(x,y)=c for distinct vertices, is connected. If c=1 its diameter exactly3; if c=−1 exactly2; if c²≠1 diameter at most5, and every pair except antipodes has distance≤4. For c=0 diameter≤4 and ≥3; for c≠0, c²≠1, antipode has distance3 iff 2c−1 is a square (zero allowed), otherwise distance 4 or5. No exact generic diameter claim. Complements rank≥4 isotropic-complement exact theorem 1315.

## Matrix and ordered-pair model

Since W rank2 is isotropic, Q≅<1>⊥H, realized on traceless 2×2 matrices by Q(X)=−det(X)=x²+yz for X=[[x,y],[z,−x]]. Every unit has X²=I, so has distinct eigenspaces of eigenvalues +1 and −1, giving bijection between X and ordered pairs of distinct lines in P¹(K). PGL2(K) acts transitively by conjugation. Fix e=diag(1,−1), stabilizer T diagonal invertible matrices modulo scalars. Polar B(e,X)=X11. For g=[[a,b],[d_0,d]] (use lower-left d_0 to avoid conflict with threshold c), unit g e g^-1 has first entry (ad+bd_0)/(ad−bd_0). Thus c²≠1 implies g entries all nonzero for any neighbor, and choosing g=[[1,1],[1,r]], r=(c+1)/(c−1)∉{0,1} produces a neighbor.

The edge-supported group action: x=h e h^-1, vertices h t g e (h t g)^-1 for t∈T are neighbors because t fixes e. Thus a product of ℓ factors g, interspersed with arbitrary diagonal factors, gives an ℓ-step path from e to its conjugate. Diagonal factors alone cost zero, and multiplying any product on the right by T does not change endpoint. We use only positive g powers, though g^-1 also costs one step because adjacency symmetric.

## Upper and lower unipotents each cost at most three steps

Write g=[[a,b],[d_0,d]] with all entries nonzero and Δ=ad−bd_0≠0; define R=ad/(bd_0). For s∈K× put h=g diag(s,1)g, explicitly
 h11=a²s+bd_0, h12=b(as+d), h21=d_0(as+d), h22=bd_0s+d².
For all but finitely many s, h entries nonzero, and
 R_h = h11 h22/(h12 h21)=1+Δ²s/[bd_0(as+d)²].
This rational function nonconstant (s numerator degree1, denominator degree2 with a,d≠0), so choose s avoiding R_h=R as well. Then in h diag(z,1)g, choose z=−h22 d_0/(h21 a)≠0 to cancel lower-left entry. Upper-right would vanish iff R_h=R, excluded; determinant nonzero. Thus obtain nontrivial upper triangular matrix as product of three g factors and diagonals. Multiplying by diagonals normalizes it to upper unipotent U(x)=[[1,x],[0,1]] with x≠0. Conjugation by diagonal scales x by every nonzero K value, so all U(x) cost≤3 (x=0 costs0). Likewise cancel upper-right using z=−h12 d/(h11 b), then lower-left nonzero iff R_h≠R; obtain all lower unipotents L(x). This already proves generation PGL2 by T,g and finite path bound; sharpened below.

## Four steps to any nonantipodal vertex

If target matrix M=[[A,B],[C,D]] has bottom row entries C,D both nonzero, then some matrix U(x)g is in its diagonal double coset. Indeed R_{U(x)g}=(a+xd_0)d/[(b+xd)d_0] is a fractional linear bijection of P¹(K) since determinant proportional Δ≠0. The value at x=∞ is 1, corresponding to singular matrix, impossible for target M. Thus any allowed ratio R_M=AD/(BC) in P¹(K)\{1}, including 0 or infinity if A=0 or B=0, is attained at finite x. With both bottom entries nonzero, equality of extended ratio and zero pattern implies diagonal-double-coset equivalence: scale columns to make bottom row same, then scale top row to match its nonzero entry, and ratio matches remaining entry if nonzero. Left and right diagonal factors cost zero, so M endpoint reached in at most 3+1=4 edges. Similarly if top row A,B both nonzero, use L(x)g (ratio as fractional-linear in x, value at infinity1) to obtain four-step path. If neither row has both entries nonzero, invertible M is diagonal or anti-diagonal: diagonal fixes e, anti-diagonal gives antipode −e. Any neighbor of −e has generic scalar −c relative e, hence both rows nonzero entries (since c²≠1). It is reached from e in at most4, then final edge gives antipode≤5. This proves connected and stated bound.

## Endpoint values and additional exact facts

For c=1, equality (ad+bd_0)/(ad−bd_0)=1 forces bd_0=0, i.e. g upper or lower triangular, so its conjugate shares the + or − eigenline in the SAME position with e. By conjugation transitivity, two distinct ordered pairs (p,q),(r,s) are adjacent exactly when p=r or q=s. They have a two-edge path via (p,s) if p≠s or via (r,q) if r≠q, ignoring trivial cases if already adjacent. If pairs swapped (r=q,s=p), neither possible, and any common neighbor would have to share a same-position coordinate with both, impossible (would repeat line). Pick fresh line u≠p,q, path (p,q)→(p,u)→(q,u)→(q,p) gives length3. Thus exact diameter3.

For c=−1, equality forces ad=0, i.e. one crossed eigenline coincides. Thus adjacency exactly p=s or q=r. If not adjacent, q≠r so middle (q,r) gives two-step (p,q)→(q,r)→(r,s). Nonadjacent pair exists over infinite field (four distinct projective lines), hence exact diameter2.

For c=0 antipodes have common neighbor (unit in W), so global diameter≤4. An independent null t=1 target y=e+u, u∈W nonzero isotropic, has no common neighbor of e: such z must lie in W and B(u,z)=0, forcing z in null line Ku as W rank2; cannot have norm1. Not adjacent (t=1≠0), so diameter≥3.

For c≠0,c²≠1, antipodes cannot have common neighbor or be adjacent. Three steps equivalent to scalar edge c→−c. The first neighbor's w_c has normρ=1−c²; its perpendicular in W=H is one-dimensional norm form <-ρ> (up to square scaling). The required residual norm from projection is F(c,−c)/ρ=(1+c)(1−2c)/(1−c) as in 1315. This is represented iff ratio by −ρ, namely (2c−1)/(1−c)², is a square or zero. Hence antipode exactly3 iff 2c−1 square, otherwise 4 or5. Determining exact diameter 3/4/5 for all fields would require controlling simultaneous square equations for short paths, not claimed.

Scope: split ternary (isotropic W, equivalently Q≅<1>⊥H), not general isotropic ternary whose W may anisotropic, not standard Euclidean rank3. K infinite char≠2; no finite field claim. Prior gate Dec22 targeted “split ternary quadratic form unit quadric fixed distance graph PGL2 connectivity”, YLD arXiv2612.34316 rational standard sphere different positive definite case; no matching theorem found. Classical PGL2 ordered eigenline action and matrix elimination credited. Independent cold audit requested.

