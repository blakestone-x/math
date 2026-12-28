# Adversarial audit of the finite planar commutator estimate

## Verdict and scope

I found no substantive gap for a set of **distinct** planar points. The proposed conclusion is that for every such set of cardinality \(n\), the diagonal coordinate matrices \(X_1,X_2\) admit a real skew-symmetric matrix \(K\) and a real 1-Lipschitz function \(f\) with
\[
 \max_{\ell=1,2}\|[X_\ell,K]\|\le 1,\qquad \|[D_f,K]\|\ge c\log n
\]
in operator norm, with an absolute \(c>0\). Replacing \(n\) by the length of a list counting repetitions makes the claim false. If every point coincides, every scalar commutator vanishes. The argument supplies no size-independent bound on \(\|K\|\).

I checked the path manuscript (equations (1)–(16)), the balanced binary manuscript and the proposed connecting argument. I also give an elementary proof of the required finite skeleton below. This is an internal mathematical review. It addresses neither priority nor any stronger assertion about simultaneous choices across different spectra or scales. No formal proof is claimed.

## Initial attempts to break the estimate

A projection onto an axis can leave a Lipschitz graph even after passing to a large subset. Bounded scalar slopes on such a graph alone give inadequate operator control of the other coordinate. A separate obstruction arises in a very deep tree when one bounds each local coordinate error by a small constant and then sums over levels. In particular an angle bound independent of the depth would be insufficient. I checked three configurations with these issues in mind.

* Along a single path with many nearly collinear groups, the slope error needs to compensate for the harmonic row sum. The factor \(1/\log(ek)\) in (4) does exactly this. Its numerator \(s_B\) is also essential for the later correction.
* A nested sequence of paths can have successively smaller but nonzero spreads. The factors \(1/s_R\) in (16) are always paired with an output of size \(s_B\le s_R\). The sums in (14) and (15) are square sums with geometric weights.
* In a balanced tree an adversarially varying split direction could make a scalar sign strategy accumulate unbounded error. The two-column construction preserves its invariant even for freely chosen successive angles. The final choice of a single column occurs only after constructing both.

## From the point set to a binary hierarchy

Here is a direct finite construction. For \(n\ge2\) use consecutive dyadic scales \(r\) from one at least the diameter down to one smaller than the minimum separation. Independently at each scale take a uniform random ordering of the original points and an independent fair radius \(R\in\{5r/8,7r/8\}\). Label each point by the first center in that ordering at distance at most \(R\).

With closed balls in the original set, a sufficient event for all points in \(B(x,r/8)\) to have the same label is that the earliest center in \(B(x,R+r/8)\) belong to \(B(x,R-r/8)\). The triangle inequality gives the assertion including boundary ties. Put \(N_t=|B(x,t)|\). At each scale the probability of the event is
\[
 \frac12\left(\frac{N_{r/2}}{N_{3r/4}}+\frac{N_{3r/4}}{N_r}\right)
       \ge \sqrt{N_{r/2}/N_r}.
\]
The product telescopes, giving probability at least \(n^{-1/2}\) for each point to pass all scales. Some realization keeps \(m\ge\sqrt n\) points. Form a tree of common label histories of these points from coarse to fine, suppressing unary steps. At their first different label \(r\), two retained points are farther apart than \(r/8\), and are within \(4r\) by their common center at scale \(2r\) or the top diameter bound. At the finest scale all labels are distinct.

Use \(D=4r\), so the separation factor is \(1/32\). Representatives of distinct children have disjoint balls of radius \(r/16\) within a ball of radius \(4r+r/16\). Hence there are at most \(65^2\) children. A balanced binary refinement of each split requires at most 13 levels, using the same \(D\) throughout that split. In particular
\[
 D_w\le 2^{-\lfloor d/13\rfloor}D_v
 \quad\text{at descendant distance }d .
\]
Deleting leaves and suppressing unary steps preserve the separation and decay inequalities. Each surviving split still has diameter at least \(D_v/32\) and at most \(D_v\).

## The path construction

Write \(\nu\) for uniform probability on the \(m\) points, \(m_B=\nu(B)\), and \(L=\sum_v\min(\nu(v+),\nu(v-))\) over the original binary splits. The path contribution seeks a constant-vector score at least \(c\log m-C(1+L)\) with both coordinate norms and the scalar Lipschitz constant bounded by absolute constants.

### Recursive accounting and cuts

At a recursive set \(T\), the removed lighter children \(S_i\) along the path and the final singleton partition \(T\). Each further recursive set is contained in one cut of one \(S_i\). For a fixed original split \(v\), two recursive sets using \(v\) must be disjoint. Indeed, after a use of \(v\) every smaller recursive set lies on just one side of \(v\) or misses it. On disjoint restrictions the sum of minima is at most the minimum of the two sums. Charging all noninitial recursive sets to the removed masses thus costs at most \(L\), even when cuts produce disconnected subsets. The resulting total weight of actual bands is at most \(1+L\). Repeated terminal singletons in the filtration have no charge or operator.

Let \(H_T\) be the entropy of the path partition with conditional masses \(p_i\). For the label consisting of its dyadic size class \(h\) or the separate terminal symbol, compare with probabilities proportional to \(2^{-h/2}\) and \(1\) for the symbol. Relative entropy gives
\[
 H(\text{label})\le \log Z+\frac12\sum_i p_i h_i\log 2
        \le \log Z+H_T/2.
\]
A class with \(k\) groups has conditional entropy at most \(\log k\). The extra entropy of at most \(C(1+\log k)^C\) cuts per group is at most \(C'+C'\log(1+\log k)\). This is bounded by \(C'(1+\log k)\) after changing the constant. Summing the chain rule through terminal singletons proves (1), including the cost of a fixed large cutoff.

For a large band the first and last halves \(A_B,F_B\) have masses comparable to \(m_B\) since individual group masses lie between \(m_B/(2k)\) and \(2m_B/k\). In the spread definition the minimizing line exists by finiteness and compactness. At half the minimizing positive thickness, every candidate line misses at least half the mass of \(A_B\). Thus, for the rounded thickness \(s_B\) and any scalar \(c\) and vector \(u\),
\[
 E_B\bigl[1_{A_B}|c+u\cdot(a-o)|/d(a)\bigr]\gtrsim s_B |u|.
\]
This holds also at \(u=0\). It bounds the support function of the moment image of the coefficient box in every direction, including the constant coordinate. Convex separation puts both targets \((0,e_j)\) in that image. A vertex of each feasible polytope has at most three free coordinates, by the dimension of the moment map. The two sets of exceptional points and endpoint signs produce only a bounded number of cuts within each group since \(d(a)=D_i\) there. This verifies (2) without an assumption on the condition number.

For a thin minimizing strip, its intercept satisfies \(|b|\le2D_{i_*}\) using the last indicated group. Excluding a fixed number of groups ending at \(i_*\) costs \(O(m_B/k)\) and makes \(|b|\le\delta D_i/10\) on the earlier groups. Together with \(|a-o|\ge\delta D_i\) this yields (3). A thick strip permits the two coordinate frames with \(b=0\). At zero spread the selected points lie exactly on a line, possibly offset from \(o\).

A common frame, sign, slope interval and residue class fixes at most one active piece per group. A fixed residue spacing makes \(D_j\) arbitrarily small compared with \(D_i\) for earlier \(i\) and later \(j\) in one family. With \(R_B=\log(ek)\), a bin representative \(\gamma\) gives \(|Y-b-\gamma X|\le s_B D_i/R_B\), so subtracting two such formulas and using \(|X-X'|\gtrsim D_i\) gives (4). At most \(O(R_B)\) families occur. The two discard rules cost \(O(R_B/k+R_B/\sqrt k)m_B\) in total. The retained conditional weights satisfy \(k^{-2}\le p_i\le2/\sqrt k\), giving entropy at least \(\tfrac12\log k-\log 2\).

For (5), the same bin estimate bounds the anisotropic part of the diameter of any initial piece by 2. The Euclidean part is at most 2. The maximum of all inherited norms multiplied by \(2^j\) for age \(j\), including the current norm, is itself a norm on the plane. Inductively the current piece has bounded diameter \(C\) for this norm. A maximal \(C/4\)-separated subset has at most \(9^2\) points by comparing translated balls of radius \(C/8\) with a ball of radius \(C+C/8\). Assigning points to the covering balls of radius \(C/4\) halves all required diameters at once. This bound is independent of the number and eccentricity of the norms. Every descendant band is inside one final cut of each ancestor. This verifies the assumed cut count and the oscillation bounds used later.

### Local kernels and the scalar score

Independent signs on the original splits give the function \(f=\sum_v D_v\varepsilon_v1_{v^0}\). The first differing split and the two geometric tails bound its Lipschitz constant. Reuse of a split sign across distinct recursive restrictions introduces dependence between scores but does not affect the expectation of their sum.

For (6), compress the real Hilbert kernel \(1/(t-s)\) with \(s\) the row variable, against normalized indicators of consecutive intervals of lengths \(p_i\). The principal value on the line has norm \(\pi\) by its Fourier multiplier. The skew compression has zero diagonal. For a prefix of length \(a\) and the next interval of length \(b\), the integral between them is \(\phi(a+b)-\phi(a)-\phi(b)\), where \(\phi(t)=t\log t\), \(\phi(0)=0\). Telescoping gives the entropy exactly. Integrating against both exterior sides gives the weighted absolute row bound \(2+2\log(1/p_i)\) after dividing by the row interval length.

Write \(q_i=\sqrt{p_i}\) and \(Y_*=[\operatorname{diag}d,H]/2\). The centering matrix \(I+qq^t-2\operatorname{diag}p\) is at least \(I/2\). Its equation gives \(\|v\|_2\le2\pi\|\xi\|_\infty\) and \(|v_i|\lesssim R_B\|\xi\|_\infty q_i\) by isolating \((1-2p_i)v_i\). The stated \(Z\) has zero diagonal and \(Zq=0\). The trace norm of the correction is at most \(4\|v\|_2\), and the same estimates on \(v_i\) prove (7).

The first coordinate in the chosen frame acts by \(Z\) on normalized indicators and kills constants. The transverse remainder has absolute row and column integrals \(O(s_B)\) by (4) and (7). This proves (8). On a descendant \(h\) generations later the numerator of the error quotient varies by \(O(2^{-h}s_BD_i/R_B)\) in the moving variable and the denominator varies by \(O(2^{-h}D_i)\). Both denominators have the earlier scale as a lower bound up to a constant. For either ordering, the variation is \(O(2^{-h}s_B/R_B)\). Averaging over the descendant preserves the bound against the same cell weights because its memberships are fixed. Applying (7) to both absolute integrals proves (9). At zero spread the error quotient vanishes.

The six equations (10) are linear in the shared group coefficients. Their row space is fixed before drawing signs. A given path uses distinct original splits, hence the expected squared norm of the projected sign vector is its projection rank, at most 6. Truncation keeps every coefficient bounded by \(1+M\). No independence between the truncation event and the score is needed.

For (11) write \(Q_{ij}\) for the average scalar quotient on the cell product, with zero diagonal. It is uniformly bounded. For \(i<j\) the expected contribution of \(d_i\) times the quotient before projection is \(D_i/|X-X'|\) pointwise, with the prescribed signs, while the magnitude for \(d_j\) is at most \(D_j/|X-X'|\). The residue spacing leaves a fixed positive difference. Both ordered entries together cancel the factor \(1/2\) in \(Y_*\). The uncentered expected score for family mass \(m_*\) is therefore at least \(c m_*\log k\). The respective uniform upper bounds for the three losses are
\[
 C m_* R_B/M^2,\qquad C m_*R_B M k^{-1/4},\qquad C m_*(1+M).
\]
They follow respectively from the deterministic absolute row bound and Markov's inequality, from \(\sum p_i|\eta_i|\le\sqrt{\max p_i}\|\eta\|_2\) using only one piece per group in the family, and from trace duality with \((q_iq_jQ_{ij})\), whose Hilbert–Schmidt norm is bounded. Choosing \(M\) first and then the cutoff \(k_0\) preserves a fixed positive proportion. All geometric cuts are independent of those signs.

### Nested sums, stopping and connectors

Use the filtration of band partitions, with final generation \(D\) consisting of singletons. For a family in (12), \(E_d u_B=0\) at its generation \(d\), and \(\|Q_{d+a}u_B\|_2\lesssim2^{-a}\sqrt{m_B}\) by oscillation, using boundedness at \(a=0\). At fixed \(a\), different \(d\)'s give orthogonal differences and bands of the same generation have disjoint supports. Summing the geometric norm bounds and dualizing proves (12). In particular \(r_B^j/s_B\) satisfies it, using the zero function when \(s_B=0\).

The decomposition (13) follows from \(P_BY_B^\ell P_B=0\) and symmetry. The centered block sum \(Z_d^\ell\) annihilates \(E_d\) on both sides. Centering preserves the tail estimate (9) since \(E_{d+h}\) fixes \(P_B\) for \(h\ge1\). For each \(a,b\ge0\), the pieces \(Q_{d+a}Z_d^\ell Q_{d+b}\) have orthogonal initial spaces as \(d\) varies and orthogonal ranges. Their sum has norm at most \(C2^{-\max(a,b)}\) by taking the better of the two one-sided estimates. The double sum converges since there are \(2t+1\) pairs with maximum \(t\).

For (14)–(15) fix a positive dyadic threshold \(s\). A trial in a band of spread at least \(s\) succeeds when the sampled leaf lies in \(F_B\). The trial is known at generation \(d\), the outcome at \(d+1\), and the conditional success probability is bounded below by \(c_0>0\). Membership in the list of exact-spread-\(s\) descendants assigned to \(R\) is known before their respective trials. Only one such trial can succeed per branch since a success supersedes \(R\). Thus their total mass is at most \(m_R/c_0\). The sum over \(s\le s_R\) with factors \((s/s_R)^2\) costs a factor at most \(4/3\), proving (14).

Write \(M_d=E_d g\). The last previous successful generation \(d_-\) is known at \(d\). Therefore the expected sum of \(|M_d-M_{d_-}|^2\) over eligible trials is at most \(1/c_0\) times the corresponding sum over successes, taking the previous value to be zero initially. For exact spread \(s\), the previous value is precisely \(E_{R(B)}g\), or zero if unassigned. The success generations \(d_j\) themselves need not be stopping times. Use \(T_j=d_j+1\), capped at \(D\) for missing successes. With a deterministic list of \(D\) times, the increments starting with \(M_{T_1}\) and continuing with \(M_{T_j}-M_{T_{j-1}}\) are pairwise orthogonal by conditional expectation and telescope to \(M_D\). This works for arbitrary mean of \(g\). The actual one-step discrepancies \(M_{T_j}-M_{d_j}\) have total expected squared sum at most \(\|g\|_2^2\) since they select distinct ordinary differences. Splitting a success-to-success difference into the stopped difference and up to two one-step discrepancies costs at most \(9\|g\|_2^2\) in expected squared sum. The weighted dyadic sum \(\sum_{s\le1}s^2=4/3\) proves (15).

For an assigned \(B\), the two rectangles of **one** connector are disjoint. Rectangles from different connectors can overlap when nested bands are assigned to the same ancestor. The proof needs only linearity across connectors. The separate means of \(\beta_{R,j}\) and \(r_B^j\) vanish, so integrating the two scalar terms \(f(x)\) and \(f(a)\) gives zero total score for every connector.

With \(d_R^+\) the last scale of \(A_R\), the earlier scales there dominate \(d_R^+\) up to constants, while all scales in \(F_R\) are at most \(C d_R^+\). The functions \(g_{R,j}^0=s_Rd_R^+\beta_{R,j}\) and
\[
 g_{R,j}^\ell=s_R((a_\ell-o_{R,\ell})\beta_{R,j}-1_{\ell=j})
\]
are bounded, have zero means on \(R\) by (2), and satisfy descendant oscillation by the coefficient cuts and the Euclidean part of (5). Crucially the second function is defined on **all** \(R\), with value \(-s_R1_{\ell=j}\) on \(F_R\). On \(B\) the factor \((x_\ell-o_{R,\ell})/d_R^+\) is bounded and has oscillation \(O(2^{-h})\) on descendants at distance \(h\), again from (5) inherited from \(R\). Multiplying \(r_B^j/s_B\) by this factor preserves the zero mean precisely because of the first moments in (10). This verifies every use of (12) in the last step.

Expanding \(x_\ell-a_\ell\) about \(o_{R,\ell}\) gives (16) with the minus sign on \(r_B^\ell E_Rg\). That term combines with (13) to leave coefficients \(s_B(E_Bg-E_{R(B)}g)\) against \(r_B^\ell/s_B\), bounded in the weighted square sum by (15). Each remaining term has coefficients \((s_B/s_R)E_R(g_{R,j}^{\bullet}g)\). Their weighted square sum is bounded by (14) and the dual inequality in (12). Applying the synthesis inequality in (12) and adding the adjoints controls both coordinate commutators. These bounds hold for every choice of signs. Consequently summing (11), using (1) and choosing a realization proves the claimed path contribution.

## Balanced contribution and transfer

### Two pruning rounds

At each original split \(v\) write \(p_v\le1/2\) for the conditional mass of its lighter child. Independently keep both children with probability \(2p_v\) and otherwise only the heavier child. Walk fairly at retained splits, deterministically at unary steps. Averaged over the pruning, this walk reaches each original node with probability \(\nu(v)\), since the lighter transition probability is \(2p_v/2=p_v\). Its expected number of retained splits is \(2L\). Fix a realization whose fair expected depth after suppressing unary steps is at least \(2L\).

With \(h=325\) for the explicit hierarchy above, some depth residue modulo \(h\) in this first pruned tree accounts for at least \(2L/h\) in expected split count. Keep both children on that residue. At every other split independently keep a fair single child. The same averaging argument preserves visit probabilities, so one realization has fair expected retained depth at least \(2L/h\). Any successive retained splits are separated by at least \(h\) original edges. Their diameter ratio is at most \(32\,2^{-\lfloor h/13\rfloor}\le10^{-6}\). Singleton children have diameter zero. This proof also works with any fixed geometric decay by taking a sufficiently large fixed \(h\).

### Binary invariant and operator norm

For conditional centroids, write \(d_vu_v=c_{v+}-c_{v-}\). A diameter pair crosses the split, so \(d_v\ge(1-2\cdot10^{-6})\operatorname{diam}(v)\) and cross-pair errors have length at most \(3\cdot10^{-6}d_v\). Thus \(\delta=10^{-3}\) bounds successive ratios of \(d\)'s. For the two skew kernels \(2k_v^{\mathsf T}/(\mu(v)d_v)\) on \(v+\times v-\), integrating against the sibling of the child with sign \(\epsilon\) gives \(\epsilon(x-c_{\rm sibling})k_v^{\mathsf T}/d_v\). This reproduces the stated affine evolution
\[
 D_w=D+u(k_v+\epsilon e_v)^{\mathsf T},\qquad
 e_w=(d_w/d_v)(e_v+\epsilon k_v/2)
\]
at internal children. The affine constant starts from the identity. With \(a=D^tu,\ b=D^tu^\perp,\ A\perp b,\ |A|=1,\ A\cdot a\le0\), one has \(k_v=A-a\) and \(|k_v|\ge1\).

I checked the invariant with \(B=|b|^2,\ \ell=b\cdot e_v,\ p=b\cdot a,\ E=20\ell^2+200\delta^2p^2\). Assuming \(|B-1|+E\le1/2,\ |a|\le2,\ |e_v|\le2\delta\), the next error has length at most \(\delta(2\delta+3/2)<2\delta\). The new rows \(a'=A+\epsilon e_v,b\) have combined squared length at most \((1+2\delta)^2+3/2<4\). Rotating by cosine \(\gamma\) and sine \(s\) gives
\[
 |B_w-1|\le\gamma^2|B-1|+5\delta s^2+2|\gamma s\ell|,\quad
 |p_w|\le|\ell|+|s|,\quad
 |\ell_w|\le\delta(|\ell|+|p|/2+2|s|).
\]
Here \(b\cdot k_v=-p\) and \(a'\cdot b=\epsilon\ell\). Squaring gives \(E_w\le460\delta^2\ell^2+15\delta^2 p^2+640\delta^2s^2\le E/4+640\delta^2s^2\). Since \(2|\gamma s\ell|\le8\gamma^2\ell^2+s^2/8\) and \(5\delta+640\delta^2+1/8<1/4\), the next sum is at most \(\gamma^2(1/2-3E/5)+s^2/4+E/4\le1/2\). The bound closes for all angles and both signs. At leaves the affine variation disappears, so each scalar coordinate commutator \(T\) has \(g=T1\) bounded pointwise.

The ancestor contribution on any internal node \(v\) is bounded by the affine estimate since \(\operatorname{diam}(v)\le2d_v\). Thus \(T1_v\) is bounded on \(v\). For normalized Haar \(h_v\), the difference \(Th_v-h_vT1_v\) there uses only the two cross blocks, each of size \(O(1/\mu(v))\) in the kernel. This bounds all Haar diagonal entries. For disjoint nodes the kernel on their product is a sum of separate one-variable functions, so both zero means force the Haar entry to vanish.

For \(w\) at distance \(j\ge1\) below \(v\), \(h_v-h_v(w)1\) vanishes on the child containing \(w\). Integrating over sibling sets from \(v\) upwards gives an affine function on \(w\) with slope at most \(C\mu(v)^{-1/2}\sum_{u\supseteq v}d_u^{-1}\lesssim \mu(v)^{-1/2}/d_v\). Hence the error from replacing \(\langle h_w,Th_v\rangle\) by \(h_v(w)\langle h_w,g\rangle\) is at most \(C\delta^j\sqrt{\mu(w)/\mu(v)}\). At fixed \(j\) column supports are disjoint and descendant masses sum to at most the ancestor mass, giving a summable operator norm bound. The remaining lower triangle including the constant column is the paraproduct with coefficients \(\langle h_w,g\rangle\). Bessel on each subtree bounds their square sum by \(\mu(v)\|g\|_\infty^2\). Disjoint maximal nodes and the \(L^2\) martingale maximal inequality then bound its norm by \(2\|g\|_\infty\). Adding the transpose proves the required operator bound.

One column satisfies \(\sum_v\mu(v)|k_{v,j}|\ge\tfrac12\sum_v\mu(v)\). The proposed scalar increments give signed cross differences \(d_v\operatorname{sgn}(k_{v,j})\) up to error \(\delta d_v/(1-\delta)\). Division by two gives Lipschitz constant at most one. Integrating both ordered rectangles of total mass \(\mu(v)^2/2\) gives the stated positive score, hence a lower bound \(cL\) after the pruning rounds.

## Combining the tests

A skew kernel on finite \(L^2(\mu)\) has ordinary matrix entries \(\sqrt{\mu(x)\mu(y)}K(x,y)\) in the normalized point basis. This orthonormal identification preserves diagonal multiplication and commutator norms. Pad the matrix with zeros and extend the normalized real Lipschitz data by the McShane formula. After scaling the tests by absolute constants, the optimal score \(W\) is at least \(c_1L\) and at least \(c_2\log m-C(1+L)\). Also \(W\ge1\) for any two distinct points, using a skew entry equal to the inverse separation and a scalar distance function. Thus
\[
 c_2\log m\le W+C(1+L)\le (1+C+C/c_1)W.
\]
As \(m\ge\sqrt n\), this proves the asserted logarithmic lower bound. The singleton case is immediate. The three tests may use different functions and matrices. Taking the best of them is enough for this finite existential statement.
