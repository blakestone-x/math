# Six induced diameters at the nineteen-point seven-path boundary

**Theorem.** Let S consist of 19 distinct planar points, with its three largest distances normalized to D>1>d and minimum distance at least sqrt(D²−1/4)−sqrt(3)/2. Suppose its diameter graph is a forest with exactly four nontrivial components. Suppress the strictly intermediate leaves of diameter fans, and suppose one whole retained component is a path v₁,…,v₇. Then two distinct distances occur on at most 19 unordered pairs in either of the following cases.

1. A different retained component has at least five vertices.
2. There are original hidden leaves, all at the pivot v₄. If there is exactly one, assume either all original marks (switches, vacant legs, and occupied arms) are present or there are no original supported singles. With two or more hidden leaves at this pivot, impose no original mark, cut, or pin restriction.

This is a partial result on the weak-minimum nineteen-point boundary R+2h=15, not unrestricted Erdős #132. Marks and supported singles have the actual unit-word definitions of [3331][slack].

## Original scales and counts

The diameter is rare, so suppose both 1 and d are rich. In case 1 choose v₁v₂ and v₄v₅, the first and fourth edges of the other retained path, and one edge from each of the two remaining components. In case 2 choose v₁v₂, v₄H, v₆v₇ for one actual hidden leaf H, and one edge from each of the other three components. These six original edges form an induced matching: suppression only deletes leaves and H originally has degree one. The head-exchange bound of [3326][scale] gives D≤sec(π/12)<26/25. The weak minimum excludes original selected seams. As in [3331][slack], the bands δ≥p and δ≤2p/3 are then already covered, for δ=1−d² and p=D²−1: the first is the arbitrary-forest case, and the second gives excess μ(d)−19≤19−(a−u)−c−8−1≤−3 since a−u≥13.

For 2p/3<δ<p use the original [3331][slack] notation. The hidden count is u, B counts bare components, T=3−B counts other nonbare components besides the chosen path, a=13+T+y+u with y≥0, q counts occupied jumps, and c=2q+x is the cut endpoint count, with x=0 if q=0. Put e,j,i for supported singles, ordinary doubles, and pins, respectively; the union of these sets is F. Put M=s+b+w for missing switches, vacant legs, and occupied arms; f=4−q−j is nonnegative by the ordinary double cap. The original ledger gives
    f+M+i+u≤B−1,         4≥2u+M+2T+q+x+e+2i+y.          (1)
On an actual hidden-free set with the same top three ranks (original or reduced), the raw lower (2) and upper (4) of [3331][slack] use h=4 and the genuine three strict centers v₃,v₄,v₅ (Λ=3):
    lower excess ≤ |F|−15+a★+f+3M;
    upper excess ≤ M+r+k+2i−3−I₀.
The lower band is δ<p−2(D−1)²; a★ counts actual nonbare stars, and we used 3(s+b)+2w≤3M. In the upper band r counts the restored occupied strict centers, k the extra full columns, and I₀≥0 the idle credit, which we discard. Any internal saving below |F| is subtracted separately. These are only the local charges, not the antecedent's global threshold. In every use either T=0 or w=0, so the upper occupied-strip allowance c+w is valid. No richness in a reduced set is required.

## Another retained component of order at least five

This gives T≥1, y≥2, so (1) forces T=1, y=2 and u=M=q=x=e=i=0. Hence a=16, j=3, f=1, and both nonbare components are nonstars. The lower excess is at most 3−15+1, and the upper excess is at most −3.

## Delete the central hidden leaves

Equation (1) gives u=1 or 2. On their deletion the top three ranks persist by [3331][slack]: at most four unit pairs and eight d-pairs are lost, well below the original rich multiplicities, and the retained paths preserve D. The same weak minimum holds. No supported isolate, leg, or arm is reclassified: hidden leaves have no unit edge to original inactive sites, and the remaining terminal geometry is unchanged. The contracted run at v₄ keeps both its boundary diameters v₃v₄ and v₄v₅. Only the two bordering switch comparisons can change, the retained switches v₂v₅ and v₃v₆; the two outer switches v₁v₄ and v₄v₇ are therefore unchanged. This is the local fan contraction in [3331][slack], here at one run even when u=2. Thus M'≤M+2 on the reduced set.

Write ℓ for the number of original d-pairs lost. At most two per hidden site are lost into actives or cut sites, by the pinned degree argument of [3331][slack]. A lost pair to F requires a unit support at one of the two fan extremes v₃,v₅, at most one such pair per extreme across the whole run. Neither is an eligible terminal of an ordinary double, and pins have no unit support. In particular ℓ≤2u if e=0. Original excess equals reduced excess plus ℓ−u.

### Two central hidden leaves

Here (1) forces M=T=y=q=x=e=i=0. The reduced population is 13 actives and four doubles, f=a★=0. The lower excess is at most 4−15+6=−5. In the upper band the doubles form a forest: reciprocal ordinary nominations require consecutive jumps across an actual bare component, and the chosen nonbare path breaks the cyclic host, even if all vacancies are filled ([3331][slack]). Thus save one internal pair, giving upper reduced excess at most 2−3−1=−2. Now ℓ−u≤2, proving both bands.

### One central hidden leaf with all original marks

Here f+i≤1, q≤2, j≥1 and M'≤2. The reduced |F|=5−T−y−c and a★≤T give lower excess at most −4−c+f+i. Since ℓ≤4, restoration closes the strict lower band.

For the upper band, v₃ and v₅ each have an unchanged unit outer near switch, so neither supports a single by the local one-good-mark proposition of [3321][one]. Thus ℓ≤2 even if e>0. When e>0, (1) forces T=i=0. All such singles are supported at v₄: the only absent marks can be the two middle switches, the local intact-nonstar-terminal and bare rules recorded in [3323][slots] and [3306][terminal] exclude any nonstrict center (a terminal pivot can only be damaged by its own end switch, and the terminal leaves and bare endpoints have all their actual ordinary witnesses), and no star pivot exists. This uses the local terminal exclusions, not the conclusions for longer paths. Therefore r,k≤1 when e>0 and both are zero otherwise. Each strict single is isolated in the supported graph: an ordinary double cannot nominate such a support, and two same-support singles have no seam or ordinary nomination ([3323][slots]). The nonempty double forest and these isolated singles save at least 1+e relative to the allocated supported population. If i=1, e=0 and the pin is isolated within F, since the local radial obstruction in [3323][slots] needs two absent vacant legs or two absent arms at the same occupied end. Subtract i as well. The restored upper excess is at most
    2+r+k+2i−3−(1+e+i)+1 = r+k+i−1−e ≤ 0.

### One central hidden leaf and no singles

If M=0 use the previous case. Otherwise (1) implies M=1, f=i=T=y=0. If q=0, the original population with a=14 and e=i=c=0 would require five doubles, impossible with four jumps. Thus q=1, x=0, c=2, j=3. The reduced M'≤3 and a★=0 give lower excess at most 3−15+9=−3. In the upper band the nonempty double forest saves one, giving reduced excess at most 3−3−1=−1. Restore at most two pairs and one site to conclude.

[slack]: https://github.com/blakestone-x/math/blob/38ccdf57c4bec74904e4d2364b6ea0d802ce8c1d/Erdos-132-convex-lattice/order-free-four-surplus-weak-minimum-3331/theorem.md
[scale]: https://github.com/blakestone-x/math/blob/55a4636055e8398039132c5820bebb3ab6596555/Erdos-132-convex-lattice/weak-minimum-shorter-paths-through-19-3326/theorem.md
[one]: https://github.com/blakestone-x/math/blob/54eee8177952e8190496e4e4b16f917764b21138/Erdos-132-convex-lattice/one-good-mark-single-switch-3321/theorem.md
[slots]: https://github.com/blakestone-x/math/blob/fccb1069fd5903816790712b26cb63782e88f4ed/Erdos-132-convex-lattice/all-deficits-long-path-arbitrary-switches-3323/theorem.md
[terminal]: https://github.com/blakestone-x/math/blob/818113bb49443cb7db46a6206d34c7f66371a22e/Erdos-132-convex-lattice/upper-one-original-switch-3306/theorem.md
