# Multivariate rank-one pinning of all odd-branching SDP certificates; coprime profile-distinct half rigidity

Generalizes the prior subcubic pinning argument to trees with arbitrary odd branching degrees and arbitrary unary subdivisions. Relies on the complete odd-branching SDP formulation and normalized branching-degree rigidity. All assertions below passed fresh independent internal audit.

Set D to be the finite list of odd branching degrees >=3 under consideration. For every proper rooted descendant type i of an odd-branching tree rooted at a leaf or degree2 center, let w_i=|V(i)| and u_(i,d) number of vertices whose child count is d−1. Its rooted degree profile is (w_i,(u_(i,d))_(d in D)). The child-count identity gives leaf count 1+sum(d−2)u_(i,d) and unary count w_i−1−sum(d−1)u_(i,d). If H dominates J, their normalized branch counts agree rho_d=n_d(H)/E=n_d(J)/m by prior exact rank-one order, and J also odd-branching. Assume the roots are chosen so the local +1 tangent has ordinary degree at most2 or odd degrees only above2 (always possible by leaf rooting; for paired center source root degree2, any target root degree is 1,2 or odd, also valid). Then its global nonnegative dual polynomial is quadratic-plus-affine, by elimination of highest odd homogeneous terms until degree<=2, as in the independently proposed full odd-branch SDP theorem.

## Lemma: arbitrary higher odd moments at fixed mean and second moment

For any fixed mu>1, and any prescribed real finite vector (M_d)_(d in D), there is a bounded real-valued random variable g on a finite probability space with E g=1, E g²=mu, and E g^d=M_d simultaneously for all listed odd d.

Choose 0<delta<mu−1. Let k=|D|, choose k+1 distinct positive magnitudes a_j for which the generalized Vandermonde matrix of rows 1 and d in D and columns a_j has full rank (independence of distinct monomial functions allows generic choices). Choose positive constants c_j with sum c_j a_j²=delta. Give each rare magnitude R a_j mass c_j/R², total rare mass P_R=O(R^-2), second moment exactly delta. At each rare magnitude choose conditional sign expectation eta_j in (−1,1), to be determined. The bulk probability 1−P_R is assigned to two values of equal conditional probabilities with mean 1/(1−P_R) and second moment (mu−delta)/(1−P_R). This is feasible for all sufficiently large R because mu−delta>1 and the limiting conditional variance positive. These bulk values stay bounded. Thus bulk contributes exactly mean1 and second moment mu−delta, and its higher odd moments are uniformly bounded.

Choose rare signs so rare mean zero and rare d-moment M_d minus bulk d-moment. The linear equations are
sum_j c_j a_j eta_j=0,
sum_j c_j a_j^d eta_j=R^(2−d)(M_d−bulk_d) for d in D.
(The first row came from multiplying the rare mean by R.) The fixed coefficient matrix is nonsingular by generalized Vandermonde and c_j>0. All right sides tend to0; hence all eta_j→0, and for large R lie strictly inside (−1,1). The corresponding positive/negative rare sign probabilities are valid. All required moments exact. QED.

## Theorem A. Multivariate pinning

For any valid odd-branching comparison, every affine square factor l=(l0,l_i) in the local tangent SDP certificate P=(1,z)^T A(1,z) must satisfy
sum_{i: profile(i)=(w,u_vector)} l_i=0
unless every u_d−rho_d w=0.
For each PSD edge-pairing square factor b=(b_i) of the multiplier M, the corresponding group sum must vanish unless every u_d−rho_d(w−1/2)=0. Equivalently A and M annihilate the relevant group indicator vectors. These are exact additional linear kernel constraints in the SDP, valid for any such certificate.

Proof. Choose independently arbitrary eta_d>0 and prescribe M_d=mu^(d−1) eta_d by the lemma, with M1=1,M2=mu>1 fixed. Scale rank-one PSD kernel g⊗g by c=t(J,g⊗g)^(−1/m), positive. Tree degree identity gives t(J,g⊗g)=mu^(m−1) product eta_d^(n_d(J)), since the degree2 coefficient plus sum(d−1)n_d=m−1. Thus c=mu^(−(m−1)/m) product eta_d^(−rho_d). The normalized target density is1 and source density mu^(E/m−1), because normalized branching ratios equal. The +1 tangent gap is mu^(E/m−1)−1, independent of every eta_d.

On this scaled rank-one host the branch output is z_i=g s_i with
s_i=mu^(w_i/m−1) product_d eta_d^(u_(i,d)−rho_d w_i).
This follows by integrating the rooted branch rank-one product: each rooted vertex contributes the moment of degree one plus child count (including its parent edge), and all w_i edges contribute c^(w_i); after multiplying powers of mu, the exponent collapses to w_i/m−1.

In the exact SDP identity, integrate; every affine square expectation and (PSD domain) every edge-pairing square term is nonnegative and bounded by the fixed tangent gap. For an affine square, E(l0+g S)^2=(l0+S)^2+(mu−1)S² where S=sum l_i s_i. Thus S bounded for all independent positive eta_d. A finite multivariate generalized Laurent sum bounded over the whole positive orthant cannot have any nonzero exponent vector with nonzero aggregated coefficient: if one survived, choose a generic linear direction in log eta with distinct exponent inner products and maximum positive (choose sign toward some nonzero exponent), and let its parameter tend to infinity; the leading nonzero term diverges. Equivalently restrict one coordinate at a time. Therefore for every fixed mu>1 and every nonzero defect vector (u_(i,d)−rho_d w_i) the corresponding sum of l_i mu^(w_i/m−1) vanishes. Vary mu over (1,infty) and use independence of distinct powers to separate weights, then the branch counts, giving profile groups as claimed.

For edge-pairing square b, T=c g⊗g and z_i=c g <g,F_i>=g s_i, so <sum b_i F_i,T sum b_i F_i>=c^(−1)(sum b_i s_i)². Boundedness gives multivariate exponent vectors shifted by rho_d/2 in each coordinate. Same argument yields exceptional profiles only if all u_d−rho_d(w−1/2)=0. Matrix factorization makes vanishing of all factors on group indicator equivalent to matrix annihilation. QED.

## Theorem B. Complete outgoing classification for coprime profile-distinct paired halves

Let H be an odd-branching tree positive with even edge count, so its unique paired centroid necessarily has degree2 and two identical rooted halves A. Write w=|V(A)|, u_d the branch counts in A. Assume gcd(w, all u_d)=1 and all distinct rooted descendant types of A (including A) have distinct full degree profiles. Then its entire outgoing class in both signed and PSD order, among arbitrary connected trees, is H and J0=A with one new parent leaf.

Proof. E=2w, branch counts 2u_d. Exact normalized branching ratios, divisor gate, and same-size antichain force any strict target m=w with n_d(J)=u_d. If every u_d=0, coprimality gives w=1, path P2 already done. Otherwise rho_d=u_d/w. Jensen on the identical source outputs proves H dominates J0.

Suppose H dominates strict J. By arbitrary-target orientation obstruction, root H at centroid and choose a root of J whose proper descendant types are contained in H's. The variable list is thus exactly source list, all weights<=w and only A has weight w. Root monomials have degrees allowed for the quadratic SDP (source degree2, target 1/2/odd). Apply Theorem A. Profile distinctness makes each group's coefficient sum individual. An active affine-square variable must satisfy w u_(i,d)=u_d w_i for every d. By gcd(w,all u_d)=1, simultaneous divisibility forces w|w_i (Bezout). Since w_i<=w, only A can occur. Thus P nonconstant monomials only z_A² and z_A, representing H and J0.

For PSD trace active types, simultaneous equation 2w u_(i,d)=u_d(2w_i−1) and coprimality force w | (2w_i−1); range 1..2w−1 gives w_i=(w+1)/2, u_(i,d)=u_d/2. If impossible M=0. All active pair gluings therefore have w edges and their unique centroid edge splits into these rooted halves. The exact same free-tree class conservation argument as in the subcubic profile-distinct theorem applies: signed tangent target coefficient −2 cannot disappear except if J=J0. In PSD if J≠J0, canceling its class requires positive trace correction from distinct equal-size halves C,D with M_CD<0, forcing both diagonal M_CC,M_DD>0; one of their distinct symmetric glued classes differs from J and J0 and has impossible negative coefficient without any other contributing pair. Identical halves cannot cancel negative target coefficient since M_CC>=0. Thus J=J0. QED.

This includes arbitrary heterogeneous odd branching arities, unary stretches and rooted heights, under explicit coprimality and profile distinctness gates. The multivariate pinning theorem holds without these gates and supplies exact additional linear constraints on the general odd-branching SDP. No claim profile distinctness necessary. Independent cold reconstruction passed moment realization, multivariate pinning and centroid class argument. External review outstanding.
