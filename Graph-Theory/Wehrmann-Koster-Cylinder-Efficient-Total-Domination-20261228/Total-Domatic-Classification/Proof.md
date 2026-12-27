# Exact total domatic number of every cylinder: three exceptional families and a finite transfer certificate

Two independent internal mathematical/source audits passed. Source: Moritz Wehrmann and Arie M. C. Koster, "Efficient total domination and related invariants in torus graphs", Discrete Applied Mathematics 389 (2026), 106–118, DOI10.1016/j.dam.2026.03.047, full https://www.sciencedirect.com/science/article/pii/S0166218X26001964 . Section 6 (first future-work paragraph) explicitly identifies three cylinder questions (ETD existence, total domatic number and injective chromatic number) for m>=2,n>=3. This packet completes the second. The first and third have separate candidate proofs frozen under the same source program (see end).

The underlying characterization of a total domatic partition as a thoroughly dispersed or coupon coloring is standard, as credited by the source §1.2: Goddard–Henning, JGT 88(1) (2018),174–191, DOI10.1002/jgt.22204; Chen–Kim–Tait–Verstraëte, DAM 193 (2015),94–101, arXiv:1404.6278. The source's own torus Theorem9 uses finite pattern matrices and horizontal/vertical repetition; we credit that technique, but here the cylinder boundary exclusion and explicit small finite basis differ. Francis–Rajendraprasad, "On domatic and total domatic numbers of cartesian products of graphs", Bull.Malays.Math.Sci.Soc.46(3) (2023), Art.114, DOI10.1007/s40840-023-01504-3, is also cited by Wehrmann–Koster as treating Cartesian products, including cycles, but not their cylinder classification. Direct current indexed searches for total domatic/coupon/thoroughly dispersed cylinder colorings and author name, preprints/registry, plus live repo search for Wehrmann–Koster cylinder, found no full answer. Priority remains provisional.

## Theorem

For all m>=2,n>=3, let G=P_m square C_n. Then d_t(G)=2 exactly in these cases:

- m=2 and 3 does not divide n;
- m=3 and neither 3 nor 4 divides n;
- m=4 and n is 4 or 8.

In all other cases d_t(G)=3.

Proof consists of structural arguments for heights 2,3, explicit finite templates for heights 4,...,7, a structural exclusion proof and independently verified exactly exhaustive transfer-graph check for the two small negative cases, and gluing to cover all larger heights and widths. All finite operations are elementary and exactly specified, with independently runnable JavaScript checker in [checker.js](checker.js). No optimization solver or floating arithmetic is a dependency.

## 1. Equivalent coloring and trivial bounds

A total domatic partition into k sets is equivalent to a coloring with k labels such that every vertex sees all k labels among its open neighbors. Adjacent vertices may have the same color. We use the labels 0,1,2 for k=3.

The boundary vertices in every cylinder have degree 3, so d_t<=3. A valid two-coloring for every m>=2, n>=3 is to give each row a constant label, alternating labels between consecutive rows. Every vertex sees its own row's color via a horizontal neighbor and the other color via a vertical neighbor. Hence d_t>=2.

If 3|n, a valid three-coloring for every height is to give each row the repeated word 012. A vertex's two horizontal neighbors have the other two labels and a vertical neighbor has its own.

## 2. Height two

G is cubic; a three-coloring requires every open neighborhood to contain each color exactly once. Fixing one color and writing x,y for its populations in the two rows, sum those neighborhood incidences row by row to obtain 2x+y=n and x+2y=n. Thus x=y=n/3 and 3|n. Conversely the repeated word above works. This is also a consequence of the companion efficient total domination classification.

## 3. Height three: exact structural obstruction

Let top, middle, bottom row colors be a_j,b_j,c_j, respectively, j modulo n. The boundary-neighborhood condition requires

 {a_{j-1}, a_{j+1}, b_j}={0,1,2}={c_{j-1},c_{j+1},b_j}. (1)

Hence a and c are both proper colorings along the step-two graph of the circumference, and their labels on every step-two edge form the same unordered pair.

On a connected cycle of the step-two graph, if a and c coincide at one index, then they coincide at each consecutive index: the unordered pair on each edge and one common end label determine the next common label. Otherwise, the two labels are swapped on every step-two edge. Indeed a_j!=c_j and the two unordered pairs equal force a_{j+2}=c_j and c_{j+2}=a_j. Thus each sequence alternates two distinct labels on that component, requiring the step-two cycle length to be even.

If 4 does not divide n, the step-two cycle length p=n/gcd(n,2) is odd, so the swapping case cannot occur; a=c on the whole cylinder. The middle-row neighborhood condition then reads {b_{j-1},b_{j+1},a_j}={0,1,2}, since its two vertical neighbors both have label a_j. Identify labels with F_3. Equation (1) gives b_j=-a_{j-1}-a_{j+1}; the middle condition gives a_j=-b_{j-1}-b_{j+1}. Substitution yields a_{j-2}+a_j+a_{j+2}=0 in F_3. Along each step-two cycle this is a second-order recurrence with period three: write a_{j+4}=-a_{j+2}-a_j=a_{j-2}, and every successive pair is distinct by (1). Therefore its period is exactly three and 3|p, equivalently 3|n. This proves necessity if 4 does not divide n.

If 4|n, a three-row template is top periodic 0011, middle all 2, bottom periodic 1100. Every boundary vertex sees labels 0 and1 horizontally and 2 vertically; middle vertices see 2 horizontally and 0,1 vertically. More generally every odd m>=3 and circumference divisible by4 admits a three-coloring: alternate all-2 even rows and odd rows with 0011 then 1100 then 0011, etc. Boundary rows odd, and each even row has two complementary neighbors. This supplies positive cases used later at heights 5 and7.

## 4. Two exact finite composition rules

Vertical stacking: if a height-h and a height-k cylinder of equal circumference each have a valid three-coloring, concatenate the row matrices. The only new edges join the last row of the first to the first row of the second; all previously existing neighborhoods are unchanged or enlarged, so the concatenated height h+k cylinder is valid. Colors need not be relabeled.

Horizontal gluing: two or more valid color matrices with the same height and first two columns (as ordered column vectors) can be concatenated horizontally into a larger valid cyclic matrix. At a junction, the final column of one block sees the same next first column as before. The first column of the following block sees the previous block's last column, but its right neighbor is the common second column, exactly as in the previous block's own cyclic first-column neighborhood. All other neighborhoods remain the same. This also works at the final circular seam. This is the precise compatibility needed, not merely sharing one column.

## 5. Exact finite certificate at height four

For positive cases the following two matrices (strings are rows) have the same first two columns and are valid:

 width 3:
 120
 120
 012
 012

 width 7:
 1201200
 1201212
 0101012
 0122012

By horizontal gluing every circumference 3a+7b, a,b nonnegative and not both zero, is possible, in particular every n>=12 by the elementary coprime coin identity (choose b=0,1,2 giving the required residue mod3, then n-7b>=0 for n>=12, with n=12,13 checked directly). Among smaller circumferences n>=3, we get 3,6,7,9,10 already. Two further valid arrays cover 5 and11:

 width 5:
 01122
 02001
 02001
 01122

 width 11:
 01122011022
 02001022011
 02001022011
 01122011022

It remains to exclude n=4,8. We give an exact exhaustive finite certificate rather than assume a failed search is proof.

Let U={0,1,2}^4, the 81 possible columns. Form directed graph D with 81^2=6561 states (a,b) in U². Put arc (a,b)->(b,c) exactly when, for each row index i=1,...,4, the set consisting of a_i,c_i and existing vertical neighbors b_{i-1},b_{i+1} contains all three labels. These are precisely the four neighborhood conditions in the middle column b. A three-coloring of P_4 square C_n is equivalent to a directed closed walk of length n in D: read the cyclic ordered columns and their consecutive pairs in either direction, including wrap; conversely the overlap of states forces a cyclic column sequence and every arc certifies its middle column.

Number columns by x in 0,...,80 with row i digit floor(x/3^{i-1}) mod3, number state (a,b) by 81a+b. Enumerate all 81^3 triples, exactly 531441 tests, using the three-bit mask of the neighborhood labels, requiring mask=7 at all four vertices. There are exactly 5184 arcs. For each start s, initialize R_0={s}, iterate R_(t+1)=union of out-neighbors of R_t. By induction these are exactly the reachable states in t steps. The supplied finite checker computes R_4,R_8 from all 6561 starts and obtains zero starts s with s in R_4 or in R_8. An independent meet-in-middle search performed before the checker reached the same two empty sets. The checker uses exact integer bitmasks only and its core also appears below:

```
const cols=Array.from({length:81},(_,x)=>
 Array.from({length:4},(_,i)=>Math.floor(x/3**i)%3));
const E=Array.from({length:6561},()=>[]);let edges=0;
for(let a=0;a<81;a++)for(let b=0;b<81;b++)for(let c=0;c<81;c++){
 if([0,1,2,3].every(i=>{
   let mask=(1<<cols[a][i])|(1<<cols[c][i]);
   if(i)mask|=1<<cols[b][i-1];
   if(i<3)mask|=1<<cols[b][i+1];return mask===7
 })){E[81*a+b].push(81*b+c);edges++;}
}
if(edges!==5184)throw Error("edge count");
for(const n of [4,8]){
 let yes=0;
 for(let s=0;s<E.length;s++){
   let cur=new Set([s]);
   for(let k=0;k<n&&cur.size;k++){
     let next=new Set;
     for(const t of cur)for(const z of E[t])next.add(z);
     cur=next;
   }
   if(cur.has(s))yes++;
 }
 if(yes!==0)throw Error("unexpected feasible n="+n);
 console.log(n,yes,edges);
}
```

Expected output (and independently executed): 4 0 5184 and 8 0 5184. These are independently reproduced finite exclusions. The [structural supplement](Structural-Exclusions.md) provides an additional purely mathematical proof of both exclusions, so computation is not required for the negative cases.

## 6. Positive templates at heights five and seven

For each of heights five and seven, two compatible width pairs 5/6 and 6/7 suffice. Within each displayed pair the first two columns agree; separate pairs need not agree with each other. All rows below are literal color vectors.

Height five, first pair:
```
12001   120021
02122   021120
02101   021021
02001   022011
01122   011022
```
Height five, second pair:
```
022011   0220011
011022   0111222
011022   0100002
022011   0222111
011022   0110022
```
Height seven, first pair:
```
01120   011220
22021   220011
11021   111220
00120   000220
22101   220111
21101   211002
00221   002211
```
Height seven, second pair:
```
221100   2211200
100221   1000211
220112   2221122
010200   0100000
210211   2112211
200112   2000122
112200   1122100
```

Thus at each of these heights, all circumferences in the semigroup generated by 5,6 and all those in the semigroup generated by 6,7 are possible. The first contains every integer >=20 (Frobenius bound 5*6-5-6=19). The second provides 7,13,14,19. For the remaining finite n=3,...,19, the values 3,6,9,12,15,18 are divisible by3; 4,8,12,16 are divisible by4 and the height is odd; 5,10,11,17 are in the first semigroup. These lists cover every n>=3. (n=16,18 are also available by the first semigroup.)

## 7. Positive templates at height six

These four width matrices share their first two columns:

```
2210   22110   221100   2210210
1010   10020   100221   1010210
1022   10122   100102   1022202
1201   12101   122102   1201102
0202   02001   022011   0202012
0112   01122   011022   0112012
```

Horizontal gluing gives every circumference >=4 because widths 4,5,6,7 represent every residue class mod4, and the width-four block can be added any number of times. Width3 is the universal repeated 012 construction.

Each matrix in §§5–7 has been independently checked directly against every open neighborhood (524 vertex checks) and all claimed common-two-column conditions. The supplied checker repeats those exact checks. No reliance on how the templates were discovered.

## 8. All greater heights

If n is not 4 or8 then height4 is valid by §5. Heights5,6,7 are valid by §§6–7. Every integer m>=4 can be written as 4a+r with r in {4,5,6,7}; stack a copies of the height-four template with the corresponding base. For n=4 or8, height3 is valid by §3 and heights5,6,7 by §§6–7. Every integer m>=5 is 3a+r with r in {5,6,7}; stack height3 templates and the base. Together with the exact exclusions for height4 and structural cases for heights2,3, this exhausts all m>=2,n>=3.

## Other two source questions

Separate exact manuscripts:
- [efficient total domination](../Proof.md)
- [injective chromatic number](../Injective-Chromatic-Classification/Proof.md)

Together with the present audited theorem they answer all three explicitly proposed cylinder questions of Wehrmann–Koster Section 6. They do not solve the separate torus total domination/open packing/signed total Roman domination exact size questions. No claim of Lean verification for this total domatic theorem or external peer review.
