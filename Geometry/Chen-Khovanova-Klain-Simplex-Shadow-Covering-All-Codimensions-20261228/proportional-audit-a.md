# Independent cold audit — proportional fixed-simplex Bessel volume limit PASS

Exact manuscript 14492B proportional-bessel.md, complete read. Non-author cold review. PASS source and mathematics; priority provisional. No public edits.

The previous independent audit the frozen audit record establishes source Klain Thm1.3 equivalence (0905.3514 pp5–6), partition specialization and fixed-simplex only scope relative to CK 1109.1619 Q1. Classical exponential uniform-simplex representation, Poisson extremes and Bessel series all prior; no exact proportional-volume limit located in conventional searches, not comprehensive specialist certification.

## Independent compactness reconstruction

With m=n+1,d/m→δ∈(0,1), k=m−d, use actual symmetric supports a=a1, a_j, q_j=ja−a_j≥0, S=ma, B=m(S−1)≥0 for optimizer since volume≥1. At point minimizing coordinate i with x_i=−a, choose j−1 smallest other coords; their sum ≤(j−1)a/(m−1), so support a_j≥(m−j)a/(m−1). Partition sum ≥(k−1)S/(m−1), uniformly bounds S. Actual y_i=x_i+a≥0 sum S; all j-subset sums≥q_j.

Fix j. At most j−1 coords can be <h=q_j/j. For each specified r<j low coords, remaining≥h. Slice density normalized to simplex sum1 is (m−1)!/(m−r−1)! times remaining sum^(m−r−1), integrating r coordinates independently in [0,h] yields ≤(mh)^r[S−(m−r)h]_+^(m−r−1). Binomial choice ≤m^r/r!, z=m²h. Since S=1+B/m, bracket positive gives log-bound with exponent B−z+O_j(1), as B,z=O(m) and fixed r. Hence volume ratio ≤C_j(1+z^(j−1))exp(B−z).

Choose fixed integer J>1/(1−δ), l=floor(d/(J−1)), r=d−l(J−1)<J−1. Partition l J-blocks, r pair blocks, remaining singles possible because lJ+2r<m eventually. Its budget S−1≤l q_J+r q_2; q_2≤2a=O(1/m). Thus z_J≥[m/(Jl)](B−O(1))≥κ B−O(1), κ>1 by J condition. If B diverges, polynomial-exponential upper bound tends zero uniformly z_J above this threshold, contrary to optimizer ratio≥1. Therefore B bounded and same inequality at each fixed j bounds z_j, yielding diagonal compactness of B and all c_j=m²q_j. This uses actual supports and fixes proportions δ strictly inside (0,1); no false compactness at δ→1.

## Partition rounding and affine minorant

For any finitely supported p_j with mean μ=(1−δ)^−1, floor(k p_j) block multiplicities then bounded leftover singles produces k blocks total and m+o(m) coordinates. Adjust one unit in o(m) different blocks, possible for subtraction because a positive proportion of blocks have size≥2 by μ>1, and additions unrestricted. Max size stays uniformly bounded and eventually ≤d+1. Thus limit partition feasibility gives sum p_j c_j≥b=B/(1−δ). For j<μ<l, mean-μ two-point mixture yields (b−c_j)/(μ−j)≤(c_l−b)/(l−μ). Finite nonempty left set, nonempty right set and bound provide finite slope v; if μ integer then c_μ≥b from singleton probability. Therefore c_j≥v j−w with w=μv−b. Since c_1=0, w≥v; the j=1 slope also gives v≥b/(μ−1)≥0. Exact B=v−(1−δ)w. This is not assuming actual deficits affine; correct lower affine minorant from partition constraints.

## Upper limit

Uniform y=S E/sum E for iid Exp(1). First j smallest order stats m²y correspond to m-scaled Exp order stats times S/(sum E/m)→1. Independent exponential spacings rates m,m−1,… give limit successive unit-rate PPP arrivals T_i. For each finite L boundary of each sum condition has zero probability (joint continuous density), even c_j=0. Thus along subsequence ratio limsup ≤e^B P(sum first j T_i≥c_j, all j≤L). Replace c_j by minorant and L→infty decreasing events. Max of deficits vj−sum T_i over j≥0 equals sum_{T_i<v}(v−T_i), finite. v=0 forces w=0 by B≥0. Else conditioned on PPP count N=r in (0,v), deficits iid U[0,v]; probability their sum≤w is F_r(w/v) ≤(w/v)^r/r! by orthant simplex volume, exact w=v including r=0. Thus e^B times prob ≤e^{−(1−δ)w}sum w^r/(r!)², sharp scalar envelope. Uniform B bound ensures all subsequential limsups finite and controlled.

## Lower and scalar uniqueness

For fixed c≥0 take q=c/m²,S=1+dq. Budget a_j=j S/m−(j−1)q nonnegative for large m, partition sum S−dq=1, so shape with all subset y sums≥(j−1)q is exactly feasible. Ambient ratio S^(m−1)→e^{δc}. Finite first L constraints converge as above. Remaining j>L union bound using Beta(j,m−j) coordinate sums: each prob≤m^j ([(j−1)q/S]^j)/j!, binom(m,j)≤m^j/j!, j!≥(j/e)^j yields sum (e² c/j)^j over j>L, tends zero independently of m. No assumption d bounded; m−j≥1 since j≤d+1≤m−1. Therefore probability limit precisely P(sum_{T_i<c}(c−T_i)≤c)=e^−c sum c^r/(r!)² by conditional cube simplex volume. c=0 automatic. Matches upper envelope.

A(c)=sum c^r/(r!)², A'/A=E[1/(N+1)] under weights c^r/(r!)². Derivative c>0 equals negative covariance/c strictly negative. As c→∞, every finite count set mass→0 by comparison to next coefficient, so ratio→0. Unique maximum at derivative=1−δ, start 1, hence strictly positive finite cδ. Expansion A'/A=1−c/2+O(c²), cδ=2δ+O(δ²), log max δ²+O(δ³); consistent sublinear result but not uniform interchange. Complete mathematical PASS, strong all-proportional fixed-simplex result. No claim arbitrary-container, δ→1 joint asymptotic, or exact finite optimizer shape. 
