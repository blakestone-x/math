# Rotation deletion cutoff with a competing residue pair

December 18, 2026. An exact extension of [3794](https://github.com/blakestone-x/math/blob/dd2d889a30201e09409c2e39b623ae02cf6040cc/A374411/exact-isolated-convergent-window-3794/theorem.md). This theorem permits nonmultiples of the main denominator in the angular separation test and excludes them using the deletion budget itself.

## Statement

Let \(p,q,Q\) be three successive continued-fraction denominators of an irrational slope \(\theta\), with \(2\le q\le k<Q\). Use \(R_\theta(k)\) for the eventual translation-rigidity cutoff in 3794: starting from this size, any two equal circular numeric-rank patterns after exactly \(k\) deletions are translates. Put
\[
 L=\|q\theta\|,\quad \ell=\|Q\theta\|,\quad
 \delta=\|p\theta\|=\min_{1\le t<q}\|t\theta\|,\quad
 \eta=\max\{\ell,L-\ell\},\quad \alpha=\ell/L.
\]
Take the usual strict consecutive denominators with their nearest-integer convergent errors (so any repeated initial denominator 1 is omitted). Put \(r=\min(p,q-p)\), \(A=\lfloor(k-p)/q\rfloor\), and \(\sigma=\delta-A L\). If
\[
 \boxed{\quad (k-r+2)\eta\le\sigma\quad}
\]
then the exact threshold is still
\[
 R_\theta(k)=M=\max_{1\le j<m}(J_{m-j}-J_{-j}),
 \qquad m=k-q+2,\qquad J_h=hQ+\lceil h\alpha\rceil q\quad(h\ne0).
\]
Thus the fractional-record correction is exactly as in 3794, now in a wider regime. This is not a formula for arbitrary nonisolated windows.

## Why one pair of competing residues cannot actually occur

Reflect the circle coordinates if needed so the signed errors at \(p,q,Q\) are \(-\delta,L,-\ell\). Let \(a\) be the coefficient with \(Q=aq+p\); then \(\delta=aL+\ell\), \(A\le a-1\), and \(\sigma>L\). The displayed hypothesis implies \(a\ge2\): otherwise \(A=0\) and \((k-r+2)\eta/L\le1+\alpha\), whereas \((1+\alpha)/\max(\alpha,1-\alpha)\le3\) with equality only at \(\alpha=1/2\), impossible for irrational \(\alpha\). But \(k-r+2\ge q-r+2\ge3\). Hence \(Q>2q\).

The exact lattice lower bound of 3794 applies without its isolation condition: at size \(M-1\), choose a maximizing \(j\) and swap \(x=-J_{-j}\) with \(x+q\). The open clockwise short arc includes exactly \(m-2\) labels, by the unimodular short-arc lattice identity there. None is numerically between \(x\) and \(x+q\) because \(\delta>L\). Deleting those \(m-2\) points, the \(q-1\) numeric middle points, and one swapped endpoint in each opposite set gives equal patterns and a nontranslation collision. The last claim follows by comparing sums, differing by \(q<n-k\).

Now let \(n\ge M\), so \(n\ge 2Q+q\). The ambient mesh is at most \(\eta\): from \(z\le Q\) the clockwise neighbor at step \(Q+q\) has distance \(L-\ell\); from \(z>Q\) the step \(-Q\) has distance \(\ell\). Thus retained gaps are at most \(D=(k+1)\eta\). Here \(D<2\sigma\) since \(r\le q/2\le k/2\) and \(2(k-r+2)>k+1\). Also \(D<1/2\): if \(q\ge4\), use \(\sigma\le\delta<1/q\); if \(q=2,3\) then \(r=1\) and \(D\le\sigma\le\delta<1/q\).

Compare equal circular patterns by numeric ranks and let \(d_i=v_i-u_i\) be the paired label displacement. The range of \(d_i\) is at most \(k\): each of \(u_i-i\) and \(v_i-i\) is nondecreasing in \([0,k]\), so their increments differ by at most \(k\). Around the common circular pattern the signed difference of two adjacent gaps is congruent modulo one to \((d_j-d_i)\theta\), and has absolute value \(<D\) (gaps are positive). For a positive candidate label difference \(0<d\le k\), expand the pair consisting of \(d\) and its nearest integer to \(d\theta\) in the unimodular convergent basis at \(p,q\). Write \(d=cp+bq\). Its signed error is \(-c\delta+bL\). If \(c\ge2\), then \(b\le A\), so the error is at most \(-2\delta+A L\le-2\sigma\). If \(c\le-2\), we have \(b\ge1\), so the error is larger than \(2\sigma\). Neither can give an allowable gap change. If \(c=0\), the change is a multiple of \(q\). For \(c=1\), its residue modulo \(q\) is \(p\), and its signed error is at most \(-\sigma\); for \(c=-1\), the residue is \(-p\) and the signed error is at least \(+\sigma\). Negative candidates follow by reversing signs. In particular the sign and magnitude of each possible nonmultiple angular change are determined, up to the exact magnitude, by its residue pair.

Each such edge requires one of the two subsets to have a larger gap of length \(>\sigma\). A generic open subarc of length \(\sigma\) strictly inside that gap contains at least \(h=\lfloor\sigma/\eta\rfloor\) ambient labels, all deleted. Indeed, if it contains \(N\) points, its length is strictly less than \((N+1)\eta\) since its endpoints lie strictly within ambient gaps. By hypothesis \(h\ge k-r+2>k/2\). Each subset can therefore supply at most one larger gap of this kind, since gaps in that subset have disjoint interiors. For \(q=2\), \(D\le\sigma\) already precludes any nonmultiple. For \(q\ge3\), the sum of displacement changes around the circle is zero modulo \(q\); if any nonmultiple changes occur there must be exactly two, one in each residue \(p,-p\), because at most two occur, \(\gcd(p,q)=1\), and \(q\nmid2p\). Their angular signs are opposite, so each subset has a gap longer than \(\sigma\). The displacement residues consist of exactly two values at cyclic separation \(p\): between the two exceptional edges they are constant, and the two remaining jumps connect the constants.

In numerical rank order, some adjacent ranks have different residues, and their displacements differ in absolute value by at least \(r\). One subset consequently deletes a consecutive numeric run of at least \(r\) labels between those ranks. This subset also supplies a gap longer than \(\sigma\). Designate \(r\) consecutive deletions in the run. At most one can lie in the chosen strict subarc of length \(\sigma\), since their pairwise numeric differences are less than \(q\), hence their circular distances at least \(\delta\ge\sigma\). The subarc deletions and designated run deletions therefore cost at least \(h+r-1\ge k+1\), impossible. This eliminates the competing pair completely.

## Completion of the exact threshold

Now all rank displacements are congruent modulo \(q\). The upper-bound endpoint argument of 3794 applies because \(Q>2q\), \(D<1/2\), and \(\lfloor k/q\rfloor L\le aL<1/2\). Here are its details for completeness.

If displacements are nonconstant, a numerically adjacent rank pair has displacement difference at least \(q\), so a subset \(U\) deletes a consecutive numeric run of at least \(q\) labels. Any length-\(L\) subarc inside a retained gap of \(U\) has at most \(k-q+1=m-1\) ambient labels. This follows by designating \(q\) run labels, at most one of which fits by the short-distance separation below \(q\). Some retained gap of \(U\) exceeds its match because the total length of all gaps is one, and by irrationality nonconstant displacements make some gap different. This larger gap has clockwise endpoints \(z,y\) and is longer than \(L\); its difference from the match is \(sL\) for a positive integer \(s\), since changed label differences are multiples of \(q\) of magnitude at most \(k\), and phases are unambiguous below \(1/2\).

If \(z+q\) is in range then a generic clockwise length-\(L\) arc starting immediately after \(z\) contains at least \(m\) ambient labels. Indeed, from \(z\) the strict short arc contains the available negative and positive steps \(J_j\); if there were only \(b+c\le m-2\) of them, with \(b\) negative and \(c\) positive, then for \(j=b+1\) both \(z+J_{-j}\le0\) and \(z+J_{m-j}>n\), so \(n<J_{m-j}-J_{-j}\le M\), contradiction. The simultaneous entry \(z+q\) gives the additional label. Reflecting labels \(i\mapsto n+1-i\) gives the backward version from \(y\). Thus \(z>n-q\) and \(y\le q\). The \(m-1\) labels \(z+J_{-j}\), \(1\le j\le m-1\), are in range in the larger gap and are numerically between its endpoints. Indeed
\[
 z+J_{-(m-1)}
 \ge M-q+1-(m-1)Q-\lfloor(m-1)\alpha\rfloor q\ge Q-q+1>q
\]
by \(M\ge mQ+(\lceil m\alpha\rceil-1)q\), while \(z+J_{-1}\le z-Q<z\).
They are all deleted, so the numeric rank span is at most \(z-y-(m-1)\). The matching pair therefore has numeric label span at most \(z-y-(m-1)+k=z-y+q-1\). But the angular shortening by \(sL\) forces label difference \(y-z-sq\) by irrationality, whose span is at least \(z-y+q\). This contradiction proves eventual rigidity from \(M\).

## Beyond prior isolation and exact replays

For example take consecutive Fibonacci denominators \(p,q\to\infty\), set \(k=q\), append \(a=\lfloor q/2\rfloor\) and then an all-ones tail. Thus \(\alpha=(\sqrt5-1)/2\), \(r/q\to1-\alpha\), and \(\sigma/L=a+\alpha\sim q/2\). The new condition holds because its left side divided by \(qL\) tends to \(\alpha^2<1/2\); the earlier isolation and even 3787's single-budget condition fail because \((q+1)\eta/(qL)\to\alpha>1/2\). The exact answer is \(2Q+q\) nevertheless. This is a macroscopic extension, not a different rounding of the earlier gate.

The companion exact checker constructs all three last-size witnesses and verifies their gate arithmetic in \(\mathbb Q(\sqrt5)\): \((p,q,Q,k)=(5,8,37,8),(8,13,86,13),(8,13,177,23)\) give \(M=82,185,2228\). It checks the permitted nonmultiple steps, respectively \(5\); \(5,8\); and \(5,8,21\). It tests the exact witness and spectral gate, not an exhaustive enumeration of all deletion sets. Prior work on ambient rotation orders includes [Sós Permutations](https://arxiv.org/abs/2007.01132). No novelty priority, external peer review, or unrestricted threshold claim.

## Arc-count extension of the one-competing-residue cutoff

Use the notation of the one-competing-residue theorem. Assume \(Q>2q\). At ambient size \(M\), let \(H_M(\sigma)\) be the minimum number of ambient labels in a clockwise length-\(\sigma\) arc with endpoints off the orbit. The exact cutoff remains \(R_\theta(k)=M\) if
\[
 H_M(\sigma)\ge k-r+2.
\]
This condition is implied by the mesh gate from the main theorem (which also implies \(Q>2q\)). A new explicit sufficient condition is
\[
 Q>2q,\qquad M\sigma\ge k-r+2A+3.
\]

Indeed the lower bound and the all-multiples completion of the previous proof are unchanged once the competing residues have been excluded. For the exclusion, the lower bound \(h=H_M(\sigma)\) persists at all larger ambient sizes because adding points cannot lower the generic minimum count. More explicitly, if an arc is generic at size n≥M it is generic at size M, and each size-n retained gap contains generic subarcs whenever the gap has strictly greater length.

Since \(h\ge k-r+2>k/2\), no retained gap at either subset can have length \(>2\sigma\): it would fit two disjoint generic length-\(\sigma\) subarcs, costing \(>k\) points. For \(q\ge4\), this bounds all retained gaps by \(2\sigma\le2\delta<1/2\). If \(q=2,3\) then \(r=1\) and \(h\ge k+1\), so no retained gap can be longer than \(\sigma\le\delta<1/2\). Thus signed matched-gap differences are the unique signed errors and have absolute value \(<2\sigma\). The lattice decomposition by \(p,q\) from the main theorem excludes coefficients \(|c|\ge2\) with this bound, and the signs and lower magnitudes of the \(c=\pm1\) competing difference remain unchanged. Per-subset count of at most one such gap, modulo-\(q\) cancellation, and the numeric-run deletion contradiction use only the lower bound \(h\), giving the same rigidity proof.

For the explicit sufficient condition, recall [3778](https://github.com/blakestone-x/math/blob/ae46191d307994d4eb6c29da5a78e31c50c2beac/A374411/cutoff-irrationality-exponent-3778/theorem.md): any half-open arc of length equal to a convergent norm has discrepancy strictly below two. Write any generic length-\(\sigma\) arc as the difference between a length-\(\delta\) half-open arc and an adjacent arc of length \(AL\). Split the latter into A length-\(L\) half-open arcs. The discrepancy is strictly below \(2(A+1)\), including \(A=0\). At size \(M\) the ambient count is therefore strictly greater than \(M\sigma-2(A+1)\), proving the stated numerical gate by integrality.

For consecutive Fibonacci \(p,q\) and \(k=q\) append \(a=\lfloor c q\rfloor\), followed by all ones, so \(\alpha=(\sqrt5-1)/2\). As \(q\to\infty\), \(M=2Q+q\) gives \(M\sigma/q\to2c\) while \((k-r+2A+3)/q\to\alpha\). This explicit sufficient gate thus works for every fixed \(c>\alpha/2\), for example \(c=1/3\), even where the mesh gate fails (it needs \(c\ge\alpha^2\) at leading order).

An exact additional fixture uses \(p=13,q=21,Q=181,k=21\) with the all-ones tail after the quotient \(a=8\). Here the mesh gate fails, the explicit discrepancy guard passes, and a sweep in exact quadratic arithmetic gives \(H_{383}(\sigma)=17\ge15\). The companion checks the witness at size 382. To compute the exact sweep, sort the orbit and duplicate the list one turn later. At each left-exit event count angular successors at distance at most \(\sigma\), including simultaneous entries (right limit). Between exits there are no decreases of the count, proving that the finite sweep gives \(H_M(\sigma)\).

## Sharp transition from the main-window swap to an earlier convergent

Keep the notation of the companion one-residue-pair and arc-count theorems. For every \(Q>2q\) in that notation, their endpoint argument gives the explicit bound
\[
 M\le R_\theta(k)\le
 \max\left\{M,\left\lceil\frac{k-r+2A+3}{\sigma}\right\rceil\right\}.
\]
Indeed, at any ambient size \(n\) not smaller than the right side the number of generic \(\sigma\)-arc points is strictly greater than \(n\sigma-2(A+1)\ge k-r+1\) by the convergent discrepancy of [3778](https://github.com/blakestone-x/math/blob/ae46191d307994d4eb6c29da5a78e31c50c2beac/A374411/cutoff-irrationality-exponent-3778/theorem.md). Repeat the arc-count proof using this point-count lower bound at the current \(n\), rather than assuming its validity already at \(M\). The proof of the lower bound \(M\) is unchanged.

A second lower bound comes from the earlier convergent denominator \(r=\min(p,q-p)\). If \(p<q/2\) then \(r=p\) with norm \(w=\delta\). If \(p>q/2\), the coefficient taking \(p\) to \(q\) is one, so \(r=q-p\) is the previous denominator before \(p\), with norm \(w=\delta+L\). In the latter assertion we restrict to the ordinary strictly increasing convergents with signed errors of successive indices alternating and \(w<1/2\), as holds eventually along every sequence below. Thus in either case 3778 gives discrepancy strictly less than two for an arc of length \(w\).

At
\[
 n_*=\left\lfloor\frac{k-r-1}{w}\right\rfloor,
\]
when \(n_*-k>r\), take \(x=1,y=1+r\). The open shorter angular arc of their orbit positions is contained in a half-open \(w\)-arc and so contains strictly fewer than \(n_*w+2\le k-r+1\) labels, i.e. at most \(k-r\). Delete these orbit labels and all \(r-1\) numeric middle labels in both subsets, then omit one of the two endpoints in each, opposite choices. Pad the common deletions if necessary up to \(k-1\), preserving both endpoints until their separate omission; enough labels are available. The swapped labels have the same numeric rank and unchanged circular slot. Even if the resulting minima differ, the sums differ by \(r\); a nonzero translating integer would change the sum by at least \(n_*-k>r\). Thus this is a nontranslation collision and \(R_\theta(k)\ge n_*+1\). The argument does not require the swapped labels' common minimum to be fixed.

Now consider any sequence of these windows (slopes may vary or be fixed) with
\[
 q\to\infty,\quad p/q\to\gamma\in(0,1),\quad k=q+s
 \quad\hbox{for fixed }s\ge0,\quad a/q\to c>0,\quad
 \rho=\min(\gamma,1-\gamma).
\]
Then
\[
 \boxed{\displaystyle R_\theta(q+s)/q^2\longrightarrow
                  \max\{(s+2)c,\,1-\rho\}.}
\]
To prove this, \(A=0\) eventually, \(Q/q^2\to c\), \(\alpha=\ell/L\in(0,1)\), \(L=(Q+\alpha q)^{-1}\), and \(\delta=(a+\alpha)L\sim q^{-1}\). Hence \(w\sim q^{-1}\) and the earlier convergent lower bound gives \(n_*/q^2\to1-\rho\), with \(n_*-k>r\) eventually. The main-window formula has \(M=(s+2)Q+O_s(q)\), giving the other lower term. Finally the elementary upper displayed at the start is asymptotic to the maximum of these same two terms. When \((s+2)c>1-\rho\), the upper equals \(M\) eventually, so the main-window formula is exact; when \((s+2)c<1-\rho\), the earlier swap forces \(R_\theta(k)>M\) for every sufficiently large window. The theorem does not adjudicate the exact threshold on the equality line nor the exact lower-side finite cutoff.

For a fixed single irrational example, alternate increasingly long blocks of coefficients 1 with engineered jump coefficients \(a=\lfloor cq\rfloor\) after the corresponding denominator \(q\). Since the reverse denominator ratio follows the iteration \(t\mapsto1/(1+t)\) over each block of ones, at those windows \(p/q\to(\sqrt5-1)/2\). This gives the transition on the same slope; for \(s=0\) the dividing \(c\) is \((\sqrt5-1)/4\).

An exact fixed-size counterexample to extrapolating the main-window formula has slope continued fraction \([0;2,1,1,1,1,1,4,1,1,\dots]\), giving \(p=13,q=21,Q=97\), \(k=21\), and \(M=215\). At \(n=230\) an earlier-convergent swap with \(r=8\) has only 18 mandatory common deletions. After identical padding, the two circular rank patterns coincide and are not translates by the sum test. The exact checker uses quadratic-field comparisons with \(\sqrt5\); it proves this finite witness, not that the cutoff equals 231.
