# Complete upper-middle closure with one original switch missing

**Theorem.** Let \(n=25,26\) and let \(D>1>d\) be the three largest original distances, \(p=D^2-1,\delta=1-d^2,\sigma=D-1\). Assume original minimum at least \(\sqrt{D^2-1/4}-\sqrt3/2\), original diameter forest with \(h\ge4\) nontrivial components and a genuine retained path of order \(R\ge8\), no pins or hidden leaves, and \(p-2\sigma^2\le\delta<p\). If exactly one genuine original switch is missing, and every original vacant crossed leg and occupied arm is present, then two distances occur at most \(n\) times on original unordered pairs, with either actual cut status.

Together with 3289, 3295 and 3302, this also treats at most one missing mark or arm in this scoped upper band. It does not cover arbitrary simultaneous defects or unrestricted Erdős #132.

## Actual scan, outside allowances, and original supports

Assume failure. Use the original weak-minimum selected-seam and six-induced-edge bounds of 3297: no selected seam, \(D<26/25\), \(p<51/625\), \(\delta>2p/3\), and valid original augmented visibility. The original unit ledger with \(B\) bare components, \(q\) occupied jumps, \(g\) cut components, \(c\) cut endpoints, and \(f\) empty vacancies gives \(1\le B-(g-q)-f-1\). In particular \(2\le B\le h-1\). For the original true singles \(e\), using \(a\ge R+3h-3-B,\ c\ge2q\), the original count of ordinary doubles is \(h-q-f\) and
\[
 e\le n-R-4h+1+2B-(c-q)-(g-q).
\]
The occupied strip charge is at most \(c-q+q_2\le c\) by 3289 since the occupied lists and arms remain genuinely marked; \(q_2\) counts singleton occupied jumps. No unmarked switch is used in that strip count.

Use the literal 2081 §3 augmented scan, with its upper-scale local visibility justified in the exact 3288 outside proof. Those geometric witnesses are active diameters and actual witnesses on the original active unit lens (or real cut mates); they do not replace an absent switch by a virtual unit. The passing conditions are tests on real incidences. A noninternal \((1,1)\) contact gives its original missing switch, at most one direct pair. The \((2,1)\) and reflected XZ word uses its actual passed unit and a true original leaf owns that outward slot; XXY would need a hidden intermediate leaf. For a noninternal \((2,2)\) XYXY word the five actual diameter cells are, in one lift,
\[
 (a_0,b_0),(a_1,b_0),(a_1,b_1),(a_2,b_1),(a_2,b_2).
\]
The actual passed units are \(a_0b_1,a_1b_2\). Only the middle switch \(a_2b_0\) can be absent. With all three present the exact 3288 comparison eliminates the word. If the middle switch is the actual missing one, its unique actual one-edge extensions in the true unhidden path fix the sole possible outer pair \(a_0b_2\); reverse/transpose does not supply a second pair. Separately, in XYZ the marked switch is itself passed and genuinely unit. The proof of the vacant mixed exclusion and the occupied mixed idle-leaf billing in 3288 is local to that passed mark, the actual adjacent diameter/first cut members, and the crossed legs or occupied arms (which are present here). Original cut staircases and their actual simultaneous steps stay unchanged. Thus the only possible exceptions outside the ordinary column count are the direct missing switch and the sole XYXY extension of that very switch. They cannot both occur, as proved below.

After peeling any exception, the 3295/3297 exterior capacities still apply: exits and ordinary doubles use an actual unit on the opposite flank, a true XZ fallback has its genuine unit passage and real next diameter/cut witness, and either source excludes any genuine singles in that charged column. The outward XZ fallback and ordinary double/exit compete for the same leaf slot; the occupied mixed leaf is separately idle by the just-cited actual local comparison. At a special column the opposed double/exit exclusion uses only the upper bounds on the genuine mate-to-flank lengths and the actual units of the two sources, not equality in an irrelevant missing mark. Therefore a column with no single costs at most one and a column with singles at most two by the true slot capacity.

Write \(\Lambda=\sum_{L\ge5}(L-4)\) over the genuine retained paths, and \(r_i\le2\) for the strictly interior centers among the two middle centers of the missing switch. Such a mark can appear in an exact common-mate or interior comparison only at its two middle centers (the original four-step window, or the inward true mate of a nonstar terminal pivot); bare and true star pivots use their real ordinary witnesses. By 3289 all intact nonstar terminal and bare centers forbid singles, including terminal leaves with their real sibling diameter. Every intact interior forbids singles by the actual two near marked rays and has zero exterior charge. The only other allowed single centers are genuine \(P_3\) pivots. There a single can use at most one flank by the reversed-star comparison of 3288 with actual marks. Thus if \(k\) columns need a second debit,
\[
 k\le\min(e,h-B+1,\lfloor(e+2)/2\rfloor),
\]
since at most \(h-B-1\) true star pivots can occur and each intact double-debit column requires two true singles. This argument asserts no special rebate at a damaged center. With the one-exception bound below the original exterior cost is at most \(a-\Lambda+r_i+k+1\).

## The missing switch and its outer XYXY extension cannot both be \(d\)

Suppose both costs are realized. Let \(a,b,c,t\in(0,\pi/6)\) be the actual corrected half gaps of the five consecutive diameter vectors in the XYXY path. The two genuine end switches and the middle \(d\)-switch give the respective original deficit equations
\[
 8D^2\sin a\sin b\cos(a+b)=p,\quad
 8D^2\sin b\sin c\cos(b+c)=p+\delta,\quad
 8D^2\sin c\sin t\cos(c+t)=p.
\]
The actual corrected directions are in one lifted half-period, so \(a+b+c+t<\pi/2\). Strict monotonicity of the switch expression in either gap gives \(a<c,\ t<b\). Put \(x=b+c,\ C=\cos x\). Then
\[
 \sin b\sin c\, C<51/2500,\qquad
 \sin t>\tfrac12 C\sin b,\quad \sin a>\tfrac12 C\sin c .
\]
Use the actual four-edge same-row chord made of the two lengths \(2D\sin b,2D\sin t\); their angle of direction change is \(b+2c+t<2x\). Its modulus is at least their length sum times the cosine of half that angle. It is not a diameter of the original path, so it is at most one. Thus
\[
 \sin b<\frac{1}{2C(1+C/2)},\qquad \sin c<\frac{1}{2C(1+C/2)}
\]
by reflection for the latter.

Here are explicit conservative bounds for \(C\), to avoid a numerical optimization. If \(b,c\le U\) and \(b+c\ge T\ge U\), then \(\sin b\sin c\ge\sin U\sin(T-U)\): at fixed sum the product is minimized at its most unequal allowed pair. Starting with \(U=\pi/6<11/21\), \(C>1/2\) excludes \(x\ge61/100\) by \(\sin U=1/2\) and the sine lower Taylor bound on \(61/100-11/21\). Thus \(C>81/100\), and the same test excludes \(x\ge29/50\), giving \(C>83/100\). The four-edge estimate now gives \(b,c<89/200\). The product test excludes \(x\ge51/100\), so \(C>869/1000\). Again the four-edge estimate gives \(b,c<83/200\), and the product test excludes \(x\ge19/40\). Consequently \(C>887/1000\). These rational comparisons are recorded in the checker; each uses only \(\sin y\ge y-y^3/6\) and \(\cos y\ge1-y^2/2\) at the stated cutoffs.

Orient the middle diameter vector along the real axis and divide by \(D\). The inner three-edge sum is \(M=1-e^{-2ib}-e^{2ic}\), and the two added endpoints have sum \(E=e^{-2i(a+b)}+e^{2i(c+t)}\). The difference of squared norms of the outer and middle chords, divided by \(D^2\), equals
\[
  |M+E|^2-|M|^2
  =8\cos(a+b+c+t)\big[\cos(a+b)\cos(c+t)-C\cos(t-a)\big].
\]
The bracket, by product-to-sum, is exactly
\[
 \sin(b-t)\sin(c-a)-2\sin a\sin t\,C.
\]
Since \(\sin b/\sin t<2/C\), \(\sin c/\sin a<2/C\) from the original marked identities, its first product divided by \(\sin a\sin t\) is less than
\[
 (2/C-\cos b)(2/C-\cos c)
 \le\left(2/C-(1+C)/2\right)^2<2C .
\]
For the middle inequality use \(\cos b+\cos c\ge1+C\) for fixed \(b+c=x\) and the arithmetic mean bound on the two positive factors. For the last, the left side decreases for \(887/1000\le C\le1\) and is less than \(2C\) already at \(887/1000\). The bracket is strictly negative, and the prefactor is positive by the real half-period. Thus the outer chord is **shorter** than the directly paid middle \(d\)-chord, a contradiction to paying both. This proves the single exception allowance, without implying the outer extension is always absent when the missing switch has length below \(d\).

## The original \(F\) rebates and final count

The argument of 3298 that the original contact graph within the noncut diameter isolates \(F\) is a forest also applies here. For clarity, its virtual ordinary-bracket comparison is made on the unchanged original active-only hull and genuine unit lens (3285); its actual covering and two-step bounds do not require the omitted three-edge switch to be unit. The virtual seam-height comparison uses only the two real diameter mates and their seam junction. So a true within-component single–single edge still joins original adjacent diameter centers, and a true double still attaches only at the opposite terminal of each incident component. Intercomponent single–single edges can only be at an actual common empty vacancy, with at most one of the two cross readings, since they would otherwise be disjoint noncrossing original diameters of \(F\). At a vacancy with a double the selected bracket is good, and at an occupied jump the actual filled arm gives a good bracket by the unchanged 2678/3298 inside-angle argument (independent of any switch). Double–double shortcuts are only across a real bare component and preserve the three-edge opposite-endpoint coloring of 3298. Finally the longest actual path has at least four strictly interior centers, and at most two of them could support a single with this defect. At least one strictly interior center is unrepresented, cutting the terminal-to-terminal route through this long component. This is precisely the host break required in 3298. Its alternating coloring, including the even bare detours, pulls back to the actual \(F\) graph. Since the actual diameter graph within \(F\) has no even cycle, \(F\) is a forest. This proof does not require all vacancies filled.

If \(F\) is empty, \(k=0\) and \(r_i+1-\Lambda<0\) already. Otherwise \(F\) saves at least one and the original disjoint exterior, strip and within-\(F\) counts give \(\mu(d)-n\le k+r_i-\Lambda\). If \(F\) is disconnected it saves one more. In every case \(k\le3\): for \(h=4\) use \(B\ge2\); for \(h=5\) and \(B\ge3\) use \(h-B+1\le3\), otherwise use \(e\le3\); for \(h=6\) and \(B\le4\) use \(e\le3\), otherwise the column cap is two; for \(h\ge7\) use \(e\le n-R-2h-1\le3\). Thus \(R\ge9\) closes. At \(R=8\) any failure needs \(k=3,\ r_i=2,\ \Lambda=4\) and connected \(F\). To achieve three second debits needs at least one true star \(P_3\) pivot and four singles (both damaged centers and at least two on the intact third). The bounds on \(e\) and \(h-B+1\) force \((h,B)=(4,2)\) or \((5,3)\). Thus the only other nonbare component apart from the actual long path is the genuine star; and the only allowed single centers are its pivot and those two damaged strict interiors. A single centered at either of these strict interiors has no double contact (a double requires an actual opposite terminal), and no contact to a single centered at the star; its two brackets are seams, and require an actual diameter mate as the other support. It has no route in \(F\) to any actual star-pivot single. Both groups are nonempty by the three-column requirement, contradicting connected \(F\). This closes the stated upper single-switch family.

[Exact proof pins](antecedents.tsv). Run `node verify.js` to reproduce the rational bounds and final original roster in [replay.txt](replay.txt).
