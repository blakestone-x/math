# Only eighteen contact quotient types remain at the six-mark optimum

In the notation of [4025](../six-mark-contact-index-32-4025/theorem.md) and [4032](../six-mark-forced-contact-20-types-4032/theorem.md) write the original projected coordinate vector as (x_1,x_2,x_3,x_4), weight vector v=(0,s,t,1), and lift add coordinates -v·x of weight 1 and -(1-v)·x of weight 0. Thus six-coordinate sum and weighted sum vanish. The six-coordinate gauge is half the l1 norm. The projection drops exactly one physical position of weight 0 and one of weight 1, including when s or t is an endpoint.

Two canonical index-four groups in 4032's uncropped orbit census:
A = {(0,0,0,0),(0,0,2,2),(0,2,1,1),(0,2,3,3)}.
B = {(0,0,0,0),(0,0,2,2),(0,2,0,2),(0,2,2,0)}.
For A, independent nearest signs in (0,0,2,2) cover pair 2,3, and independently reversing position 1 in (0,2,1,1) covers pairs 1,2 and 1,3. For B each pair appears alone with coefficients ±2 independently. All have nearest l1 norm exactly 4, so the last three columns are pairwise support-disjoint by the forced equality argument. Each uses at least two positions by zero-sum and nonzero conditions; there are six positions, so each is an oriented root (+1,-1) on its pair. The pair has constant weight by weighted zero-sum.

For c_0 let T_i be its sum on root pair i, and B_i its oriented difference. The two dropped projection positions have distinct weights 0 and 1, hence lie in different pairs. In the original projected 4×4 basis matrix C, each of those two roots now has a single entry ±1 in its surviving physical position. Expand determinant across these columns, leaving the full pair's 2×2 minor with c_0 entries (a,b) and root entries ±(1,-1). Consequently d=|det C|=|a+b|=|T_*| on the full pair. Its weight r∈[0,1]. The other pair sums are -(1-r)T_* on weight 0 and -r T_* on weight 1, so ∑|T_i|=2d, with each cap ≤d≤1 (also directly bounded by unit positive/negative masses of c_0).

For each q in A or B, choose roots' coefficients q_i/4 + independent integers and c_0 coefficient 1. This is a lattice vector since q_0=0 in each residue and c_0 lies in the lattice; it is nonzero by independent columns. Choose integers so the raw pair differences become absolute distances from B_i+q_i/2 to 2Z. The gauge equals half the sum of the three maxima of absolute pair sum |T_i| and this distance. Each coordinate's residue phase multiset pairs antipodally modulo 2 (swapping q_i with q_i+2). For any antipodal offsets the distances are u and 1-u. For cap a∈[0,1], max(a,u)+max(a,1-u)≤1+a (if both capped, 2a≤1+a). Hence averaging four gauges gives ≤3/4+d/2. Admissibility forces this ≥1, hence d≥1/2 and detΛ=d/4≥1/8. Since [4002](../six-mark-contact-shear-balanced-upper-bound-4002/theorem.md)'s certified competitor is .11970392274012533<1/8, neither type can contain an optimum. Counts 1,3,2,5,2,3,1,0,1,0 =18 potential types. No claim as to whether all survivors can occur.

## A uniform lower bound of \(1/6\) in the excluded types

For an antipodal phase pair let \(h_w(x)=(1+x)/2\) bound the average capped distance at cap \(0\le x\le1\). For a uniformly spaced four-phase coordinate the analogous bound is
\[
h_s(x)=\begin{cases}1/2+x/4&x\le1/2,\\1/4+3x/4&x\ge1/2.\end{cases}
\]
Indeed by phase rotation and reflection it suffices to take an offset in \([0,1/4]\) in the raw period-two circle. Distances are affine there, so the capped sum is convex in the offset. At the endpoints the distance lists are \(0,1/2,1/2,1\) and \(1/4,1/4,3/4,3/4\); the first gives an upper bound on both for each cap. Both \(h_w,h_s\) are convex.

For B fix the phase in the coordinate with cap \(d\) to make its raw distance at most \(1/2\). There are two residues with this fixed phase, and the other coordinates in those two residues shift by antipodes. Averaging their raw capped sums gives the bound \(\max(d,1/2)+1+d/2<2\) for \(d<2/3\), a short lattice vector.

For A the first root coordinate has the weak phase set \(\{0,1\}\), and the other two have four equally spaced phases. Write \(x\) for the first cap. Fixing the favorable first phase leaves two residues whose other coordinates are antipodal, so the raw average is at most
\[
\max(x,1/2)+1+(2d-x)/2.
\]
This is below two if \(d<2/3\) and either \(x\ge1/2\) or \(x>2d-1\). The earlier bound already handles \(d<1/2\). In the remaining range \(1/2\le d<2/3,\ 0\le x\le2d-1<d\), the strong caps are \(d,d-x\) because the cap multiset is \(d,rd,(1-r)d\). Now average all four residues. The upper bound \(h_w(x)+h_s(d)+h_s(d-x)\) is convex in \(x\). At each of \(0,2d-1\) it equals \(1+3d/2<2\); hence it is strictly below two throughout. This too gives a short vector. Thus either type requires \(d\ge2/3\), or covolume at least \(1/6\). No claim that this refined bound is attained by a maximal-volume contact tuple.

Independent cold audit reproduced both surviving canonical keys in the earlier census, their sign and phase multiplicities, the determinant calculation including endpoint weights, and the elimination via \(1/8\). The refined bound follows from the displayed conditional and convex averaging. Run node check.cjs for finite sign, phase and determinant replays. This does not determine the six-mark optimum or prove that the remaining types are realizable. [Shin's iterated-sumset work](https://arxiv.org/abs/2609.01690) and the earlier contact reductions are background; no priority claim.
