# Eight sites with at most eight positive differences

**Lemma.** Let T be an eight-element subset of the real line, and let Delta be its positive difference set. If |Delta|<=8, then, after translation and positive scaling, T is one of:

1. {0,1,2,3,4,5,6,7};
2. {0,1,2,3,4,5,6,7,8} with one interior site j,1<=j<=7, omitted;
3. {0,2,3,4,5,6,7,9}.

No external additive-combinatorics classification is used.

## Proof by two predecessor chains

Translate min(T)=0 and scale the least positive site to1. The seven positive sites already belong to Delta. Thus there is at most one further positive difference q not in T.

For every x in T with x>0, x-1 is a nonnegative difference. If it is not a site of T, it must equal that single q. Repeated subtraction of1 therefore partitions T into at most two consecutive unit-step chains: one starts at0, and the only possible other chain starts at b=q+1>1. If there is no second chain, T is the first listed progression.

Otherwise write

    T={0,1,...,p} union {b,b+1,...,b+r-1},
    p>=1, r>=1, p+r=7.

The chains are disjoint. Within-chain positive differences are exactly the integers1,...,m, where m=max(p,r-1)>=3. Cross differences before taking absolute values form the seven-term string

    b-p, b-p+1, ..., b+r-1.

If b is neither an integer nor a half-integer, the absolute values of these seven nonintegral numbers are distinct. (An equality between opposite signs would make2b integral.) They are disjoint from1,...,m, giving at least10 positive differences, impossible.

If b is a nonintegral half-integer and b>p, all seven cross differences are positive and distinct, giving the same contradiction. Thus the half-integer case has1<b<p.

### Integral b

Disjointness and q=b-1 not in T imply b>=p+2. The positive difference set is

    {1,...,m} union {b-p,...,b+r-1}.

If the intervals do not overlap or meet, its cardinality is m+7>=10. Otherwise it is the full interval1,...,M, where M=b+r-1>=p+r+1=8. Therefore |Delta|<=8 forces M=8 and b=p+2. The site set is0,...,8 with the single interior site p+1 omitted (p=1,...,6 gives omissions2,...,7).

### Half-integral b

The nonintegral positive cross differences are all half-integers from1/2 through

    L=max(b+r-1,p-b).

Their number is ceil(L); hence |Delta|=m+ceil(L). Here p=1,...,6, r=7-p, and b ranges over3/2,5/2,...,p-1/2. The inequality m+ceil(L)<=8 leaves precisely

    (p,r,b)=(3,4,3/2) and (4,3,3/2).

The tiny finite check is reproduced in `classification-check.py`. Multiplication by2 gives, respectively,{0,2,3,4,5,6,7,9} and {0,2,3,4,5,6,7,8}. The latter is omission1 from the nine-term progression. This completes all cases. Each listed shape indeed has at most eight positive differences.

## Application to the exactly-nine-distance n18 branch

If a unique-diameter endpoint A has eight neighbors at the second distance d, all eight lie on a radius-d circle arc of span at mostpi/3, as in the degree-eight theorem. Chord length is injective in angular separation there, and these neighbors determine at most eight positive differences. Apply the lemma to their angular positions.

For either non-progression shape, there are exactly eight positive differences; they exhaust all eight nondiameter lengths, including d. Thus the angular span is exactlypi/3. The omission family is a60-degree arc on the48th-root grid (nine positions, one interior omission), and the exceptional shape is the54th-root grid with index set{0,2,3,4,5,6,7,9}.

The sole remaining geometric type after separately excluding those fixed grids is eight equally spaced arc sites. Their step theta satisfies0<theta<=pi/21. If theta<pi/21, the seven inter-anchor chords and d are exactly the eight nondiameter lengths. If theta=pi/21, the seventh chord equals d and one nondiameter length is not fixed by the center and anchors.

This note supplies the difference classification and reduction only; exclusion of the fixed grids requires the separate saturation certificate. The equally spaced eight-site family is not excluded here.
