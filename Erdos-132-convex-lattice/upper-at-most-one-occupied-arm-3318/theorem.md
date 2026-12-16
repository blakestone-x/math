# The original upper band with one missing occupied arm and arbitrary vacancy defects

**Theorem.** Let \(n=25\) or \(26\). Use the original weak-minimum upper-band setting of [3295][arm]: greatest three attained distances \(D>1>d\), \(p=D^2-1,\ \delta=1-d^2,\ \sigma=D-1\), \(p-2\sigma^2\le\delta<p\), minimum at least \(\sqrt{D^2-1/4}-\sqrt3/2\), original diameter forest with \(h\ge4\) nontrivial components and true retained path of order \(R\ge8\). There are no original hidden leaves; all original switches are marked. At most one original occupied arm is missing. Permit arbitrary original pins and missing original vacant crossed legs. Then the original set has two distinct distances, each on at most \(n\) original pairs. This is not a claim for missing switches, two missing occupied arms, other regimes, or unrestricted Erdős #132.

With no missing occupied arm use [3315][intact]. For exactly one such arm and any pins use [3317][mixed]. Without pins and with all vacant legs marked use [3295][arm]. It remains to treat no pins and \(b\ge1\) original missing vacant crossed legs, exactly one missing occupied arm. We prove this case directly in the original set.

## Population and exact charge

Assume failure. Let \(B\) be the bare count, \(t=h-B-1\) the number of other nonbare components, \(q,g,c\) the occupied jumps, cut components and cut vertices, \(f,j,e\) empty vacancies, ordinary doubles and actual singles. \(A,C\) are actives and cut sites, \(F=E\) the actual supported singles/doubles outside them. The two flag types debit separately from original unit surplus:
\[
  1\le B-f-(g-q)-b-1,\quad j=h-q-f,\quad c\ge2q,\quad q\ge1 .
\]
Since \(a\ge R+2(h-1)+t,\ B\ge b+2,\ f\le h-t-b-3\),
\[
 n=a+c+j+e\ge R+2h+2t+b+1+q+e\ge R+3b+4t+7+q+e. \tag{1}
\]

Use the literal [3317][mixed] singleton anti-third-pair proof, which only involves four original actives and the actual singleton cut, no pins. Thus all occupied strips cost at most \(c\), including both possible types of the deficient occupied jump. Its local combined-exterior transfer also does not use a pin: genuine vacant crossed defects are charged in their own vacant lists, with actual passed units and the Ptolemy substitute; the single missing occupied arm can pay an exceptional noninternal mixed pair \(\chi\in\{0,1\}\) of the original [3295][arm] type. No slot or vacant direct debit also pays that exceptional pair. The standard original exterior cost is at most \(a-\Lambda+k\), with \(\Lambda\ge R-4\) and \(k\) the number of full columns that need a second debit. Actual singles are only at true star pivots or at damaged centers: two possible damage centers for each missing vacant leg, one opposite bounding-diameter end for the missing arm. Thus \(k\le\min(e,t+2b+1)\). Use only these local arguments of [3317][mixed], [3295][arm] and [3297][legs], not a global theorem with the wrong flags.

The supported forest proof in [3316][pins]/[3317][mixed] also applies in the absence of pins: every individually filled arm supplies its own original good bracket; there is no cross-component bridge at an occupied jump with one missing arm, because both opposing brackets would have to be bad; vacant slot and true-double nominations and the cut-open long host are unchanged. Thus \(E\) is a forest, and if nonempty it saves at least one from \(|E|\). Before any finer rebates the excess is at most
\[
 k+b+\chi-(R-4)-\mathbf1_{E\ne\varnothing}. \tag{2}
\]
When \(E\) is empty, \(k=0\). By (1), \(b\le3\); (2) is then nonpositive, even with \(\chi=1\). Hence assume \(E\ne\varnothing\).

If \(b=3\), (1) gives \(e\le1\), so (2) closes. If \(b=1\), (1) gives \(t\le1\), and if \(t=1\) then \(e\le3\); if \(t=0\) then \(k\le3\) from the damage-center bound. Thus (2) again closes. If \(b=2\), (1) and (2) imply that a remaining row must have \(R=8,\ h=5,\ B=4,\ t=0,\ e\ge3\). Indeed \(e\le4\) globally, if \(R\ge9\) then \(e\le3\) and (2) is nonpositive, and if \(h\ge6\) then \(e\le2\). There is exactly the original \(P_8\) and four actual bare pairs. The unit constraint forces \(f=0,\ g=q\). Put \(x=c-2q\). The exact population \(e=n-21-q-x\) gives the four possible \((n,q,x)\) rows \((25,1,0),(26,1,0),(26,1,1),(26,2,0)\).

## Finite residual with actual marks

The exact replay allows all original occupied jumps, chooses one of their four possible deficient arms (with its actual active anchor and the opposite genuine mate as damage center), then chooses two original absent vacant legs. Original active indexing is exactly the [3302][eight]/[3314][eightmixed] two-row order of the \(P_8\) followed by the four bare pairs with the final row exchange. All actual singles are at these damage centers (no star); enumerate their exact populations and allow every subset of full columns. For each full center with just one single the following original upper geometric restrictions apply.

- Two damaged directions at one center are impossible for that full single: both actual mate-ray angular differences have the same losing sign in the [3300][nine] comparison. At an original long terminal pivot the other inward same-row unit switch is marked, and the same comparison followed by the alternating-gap chord test excludes a full center with just one single on either four-vertex \(P_8\) row. If the damaged flank is an actual cut neighbor, the required mate distance is still \(\le d\) (its actual arm is missing and the cut end is diameter-isolated), so the literal proof is the same as [3317][mixed]'s last case.
- At a full bare with one single, the other flank, if vacant, is a fully marked narrow side by [3300][nine]. Opposing narrow requirements conflict at the same fully marked jump. For an occupied other flank impose no additional narrow-shore or strip rebate.
- The exceptional cost \(\chi\) is safely allowed as one whenever the arm-damaged pivot is 1 or 6 on the original long path. If that is not the damaged center, it is zero: the exceptional word of [3295][arm] requires a nonstar terminal pivot whose terminal leaf is the missing-arm anchor; the only candidate component here is the long path.

All genuine vacant jumps are filled, and the code enumerates every selected ordinary shore. The local idle-column rebate from [3314][eightmixed] applies only at an unsupported bare endpoint or long pivot with neither adjacent actual selected shore nor any occupied jump at that site. Subtract at most one direct rebate at each deficient vacant jump: if one leg is missing, the [3302][eight] original full-damaged-unselected guard at the selected opposite double; if both are missing, its either matched-full genuine diameter ends or full-unselected guard. The original local proofs depend only on the four true active ends and the named true full singles, and an actual selected double when needed, not on cuts elsewhere. These disjoint exterior rebates do not count internal \(E\) pairs or charge the arm exceptional pair.

Build the relaxed graph on actual singles and doubles by [3298][host]/[3302][eight]'s literal reciprocal nominations. We deliberately allow both bracket directions for every single, even a nonextreme single. A seam nomination requires the original common pivot, and an ordinary nomination needs a genuine opposite-shore support. At vacant jumps an actual selected ordinary junction clips its direction. At occupied jumps we deliberately allow even a filled-arm ordinary bracket to nominate any opposite-shore support; the relaxed graph makes no occupied anchor or mate restriction. A double still requires actual opposite-shore support on its own jump. We do not use any short-to-long double edge deletion. Every actual edge is therefore present in this larger relaxed graph. If the latter has \(\kappa\) components, replacing \(|E|\) by \(|E|-\kappa\) counts the edges of the actual forest, whose forest property uses the true original arm/mark arguments of [3316][pins], not acyclicity of the relaxed graph. This rebate covers no pair outside \(E\).

The exact finite sweep checks \(992,14400,992,1312\) layouts respectively after the original full-column/flank tests. After the disjoint idle and direct exterior checks, the numbers still requiring a graph beyond the first forest saving are \(0,26,0,0\). None retains positive excess after the relaxed component count. Hence \(d\) is rare, as is the original diameter \(D\).

[intact]: https://github.com/blakestone-x/math/blob/0548f6c7a639482cf398cf063e76a6e54cd9dfa5/Erdos-132-convex-lattice/whole-upper-band-intact-switches-arms-3315/theorem.md
[mixed]: https://github.com/blakestone-x/math/blob/244ab3cef88274b73ac4fbb503b54a8cba881598/Erdos-132-convex-lattice/upper-one-arm-pins-vacant-defects-3317/theorem.md
[arm]: https://github.com/blakestone-x/math/blob/e4671b9d047539ac043439ebb384dd815d5b528c/Erdos-132-convex-lattice/upper-middle-one-missing-occupied-arm-3295/theorem.md
[legs]: https://github.com/blakestone-x/math/blob/d263eb833810a0e4854989ad37f4347cc06fc3b2/Erdos-132-convex-lattice/upper-middle-missing-vacant-legs-3297/theorem.md
[eight]: https://github.com/blakestone-x/math/blob/54cd44d8f433892b872dc08e79aa7bb980241726/Erdos-132-convex-lattice/final-upper-vacant-leg-family-3302/theorem.md
[eightmixed]: https://github.com/blakestone-x/math/blob/b87a42ebd57f64957a04a311a697cf009227e466/Erdos-132-convex-lattice/upper-mixed-order-eight-closure-3314/theorem.md
[nine]: https://github.com/blakestone-x/math/blob/34dd0a146af4af22435fc2772191372e7086a277/Erdos-132-convex-lattice/order-nine-upper-vacant-legs-3300/theorem.md
[host]: https://github.com/blakestone-x/math/blob/82f9d6ea60ab37ab9ccfc06b0d4643fc46c19bbc/Erdos-132-convex-lattice/upper-vacant-leg-forest-rebate-3298/theorem.md
[pins]: https://github.com/blakestone-x/math/blob/17ae30e4d19efffc674c670db298780c34858dce/Erdos-132-convex-lattice/upper-one-occupied-arm-with-pins-3316/theorem.md
