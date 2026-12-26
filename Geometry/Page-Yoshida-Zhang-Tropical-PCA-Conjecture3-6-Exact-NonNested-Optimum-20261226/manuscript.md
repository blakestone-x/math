# Tropical principal components need not contain any tropical median, even for trees sharing one binary topology

Candidate proof, 26 December 2026. Robert Page, Ruriko Yoshida and Leon Zhang, "Tropical principal component analysis on the space of phylogenetic trees," Bioinformatics 36(17) (2020), 4590–4598, DOI10.1093/bioinformatics/btaa564 https://academic.oup.com/bioinformatics/article/36/17/4590/5855129 ; preprint *Tropical principal component analysis on the space of ultrametrics*, arXiv:1911.10675 https://arxiv.org/pdf/1911.10675 . Actual final Definition3.1 and Conjecture3.6 checked through indexed publisher full-text and PDF excerpts; preprint §3 Conj3.6 directly checked. The conjecture asks for a tropical Fermat–Weber point of the phylogenetic sample contained in an optimal higher-order tropical principal polytope, analogous to nested classical PCA. We give an exact negative answer already for first-order PCA (two generators), with five distinct four-leaf ultrametrics of the same fully resolved binary topology, having a unique ambient median. Unrestricted optimal fit cost is exactly 2 and optimal fit among principal segments constrained to contain that median is exactly 3. This establishes strict failure of **every** optimal segment to contain **any** median, even allowing arbitrary ambient generators instead of only trees. No empirical inference or accepted erratum claim.

## 1. Actual metric and model

For vectors in R^q modulo common additive constants, write
 d(x,y)=max_j(x_j−y_j)−min_j(x_j−y_j).
Tropical addition is coordinatewise maximum and tropical scalar multiplication by real λ is ordinary addition of λ to all coordinates. For a finite generator list V, its tropical convex hull is the projective image of vectors max_i(v_i+λ_i 1); a two-generator hull is a tropical segment. The source definition minimizes summed distances from the data to their tropical projections on such a hull. This equals summed metric distances to the hull, not an extra selection-dependent objective.

Indeed for a datum x choose μ_i=min_j(x_j−v_{ij}) and p=max_i(v_i+μ_i 1). Then p≤x coordinatewise, with equality in at least one coordinate (every term touches somewhere). For any class y in the hull, shift its representative so y≤x and touches somewhere. It remains in the hull and each coefficient in that representative must be ≤μ_i. Thus y≤p, giving d(x,y)=max_j(x_j−y_j)≥max_j(x_j−p_j)=d(x,p). This confirms the actual source's canonical tropical projection formula attains metric distance.

Define chart R² for R³/R1 by (x,y)=(z_1−z_3,z_2−z_3). Then distance from point (x,y) to origin is range(0,x,y), and distances between any two points use their difference. All coordinate permutations before charting are isometries and tropical-affine bijections.

## 2. Five data and unique median

In R² chart take distinct points
 A=(3,−6), B=(3,−2), C=(−2,1), O=(0,0), E=(−2,2).
Their distances to O are 9,5,3,0,4, respectively, with sum21. Also d(A,C)=12=d(A,O)+d(C,O) and d(B,E)=9=d(B,O)+d(E,O). For every x, triangle inequality gives
 d(x,A)+d(x,C)+d(x,B)+d(x,E)+d(x,O) ≥21+d(x,O).
Equality optimum at O and no other point has zero d(x,O); thus O is the unique ambient median. The source conjecture has no essentiality restriction on the sample; this example includes O among its data intentionally.

## 3. Every tropical segment lies in one of three two-ray wedges

For apex c=(a,b), define the left/down wedge
 W_c={ (a−t,b):t≥0 } ∪ { (a,b−t):t≥0 }.
The other two orientations are obtained by permuting the three homogeneous coordinates, corresponding to choosing any two of the three rays with projective directions −e_1,−e_2,−e_3 (in original chart these are left, down, and positive diagonal). Every tropical segment is contained in such a wedge. To see this, for homogeneous endpoints u,v follow max(u,v+λ1) as λ increases from −∞ to ∞. The three coordinates switch from u_i to v_i+λ at λ_i=u_i−v_i. Between first and middle switching time only the first coordinate has switched, so after moving to the representative at the middle switch the earlier portion follows its negative coordinate ray. Between middle and last times two coordinates have switched, so in the quotient this portion moves along the negative ray of the remaining coordinate from the same apex (subtract λ from all coordinates). Before the first and after last times the projective point is fixed. Repeated switch times simply delete a portion; a singleton or straight segment can be contained by allowing the unused ray. Thus the statement holds without generic-position assumptions.

For a point (x,y) we have the exact simple distance formula
 dist((x,y),W_{(a,b)}) = |max(x−a,y−b)|.                       (1)
Proof work relative to apex, coordinates p=x−a, q=y−b. Distance to left ray equals min_{t≥0} range(0,p+t,q) = max(|q|,p−min(0,q)), by putting p+t into interval [min(0,q),max(0,q)] whenever possible or taking t=0 otherwise. Similarly distance to down ray equals max(|p|,q−min(0,p)). Take the lesser. If p,q≤0 it equals min(|p|,|q|)=−max(p,q); if both nonnegative it equals max(p,q). If p≥0≥q, down ray yields p and left ray cost≥p; symmetric other signs. This proves (1).

Consequently any tropical segment in a given orientation has total fit cost bounded below by
 W(a,b;D)=Σ_{(x,y)∈D}|max(x−a,y−b)|.                          (2)
For the three orientations use chart lists
 D_0=D,
 D_1={(y−x,−x):(x,y)∈D}={(-9,-3),(-5,-3),(3,2),(0,0),(4,2)},
 D_2={(x−y,−y):(x,y)∈D}={(9,6),(5,2),(-3,-1),(0,0),(-4,-2)}.
These are actual homogeneous coordinate permutations with renormalization; their left/down wedges exhaust ray pairs. Every wedge containing O must have a,b≥0 and min(a,b)=0 in its own chart.

## 4. Exact finite minimization, including all real unbounded parameters

For each of the three point lists D_i we can minimize (2) exactly by the finite argument below. Put X={x:(x,y)∈D_i}, Y={y:(x,y)∈D_i}, Z={x−y:(x,y)∈D_i}. First clamp a to [min X,max X] and b to [min Y,max Y]: this never increases the cost. For example if a<min X, increasing to min X decreases p=x−a≥0 termwise while its new value still nonnegative, so max(p,q) stays nonnegative and weakly decreases. If a>max X, decreasing to max X increases every p≤0 to a still nonpositive value, so max(p,q) either unchanged when q≥0 or remains nonpositive and weakly increases, decreasing its absolute value. The same reasoning clamps b. Thus global min over all real apex parameters is attained on this compact rectangle.

Each summand of (2) is affine on each cell of the arrangement of lines a=x, b=y and a−b=x−y for all data. The axis lines specify the sign and diagonal specifies which term is larger. The closed rectangle is thereby subdivided into finitely many compact convex polygonal cells; a linear function attains a minimum at a vertex of each cell. All cell vertices, including rectangle corners and boundary intersections, are in one of the three types
 (x,y), (x,x−z), (y+z,y),  x∈X,y∈Y,z∈Z,
retained when in the compact rectangle. Therefore the following exact integer enumeration computes the true minimum over real parameters, not merely an integer grid guess.

For the additional constraint that W contains O, restrict to either (a,b)=(t,0) or (0,t), t≥0. For axis j, the one-variable function is piecewise affine with potential nonnegative breakpoints t=0, t=coordinate_j of an input, t=coordinate_j minus the other input coordinate. Beyond the largest breakpoint it is affine and eventually constant, since the shifted coordinate falls below each fixed other coordinate. Thus minimum over all t≥0 occurs among those breakpoints.

Here are the full finite-minimum data:
 orientation  ; distinct unrestricted vertices ; min cost ; minimizers among vertices ; min cost on (t,0) ; min cost on (0,t)
 0 ; 20 ; 2 ; (3,1) ; 3 ; 7
 1 ; 28 ; 10 ; (2,0),(3,0),(4,0) ; 10 ; 13
 2 ; 35 ; 11 ; (3,0),(5,0),(9,0) ; 11 ; 17.

For reproducibility, the following standalone JS uses only small exact integer arithmetic, inclusive rectangle boundaries and all three intersection types, and independently asserts the nine component minima (three unrestricted and six constrained), as well as the two overall minima. No floating point approximation, solver tolerance, or numerical conjecture enters.
```js
const D=[[3,-6],[3,-2],[-2,1],[0,0],[-2,2]];
const cost=(E,a,b)=>E.reduce((s,[x,y])=>s+Math.abs(Math.max(x-a,y-b)),0);
const expected=[[20,2,3,7],[28,10,10,13],[35,11,11,17]];
for(let k=0;k<3;k++){
  const E=D.map(([x,y])=>k===0?[x,y]:k===1?[y-x,-x]:[x-y,-y]);
  const X=[...new Set(E.map(p=>p[0]))],Y=[...new Set(E.map(p=>p[1]))],
        Z=[...new Set(E.map(p=>p[0]-p[1]))];
  const P=new Map();
  function add(a,b){
    if(a>=Math.min(...X)&&a<=Math.max(...X)&&b>=Math.min(...Y)&&b<=Math.max(...Y))
      P.set(a+','+b,[a,b]);
  }
  for(const x of X){for(const y of Y)add(x,y);for(const z of Z)add(x,x-z)}
  for(const y of Y)for(const z of Z)add(y+z,y);
  const v=Math.min(...[...P.values()].map(([a,b])=>cost(E,a,b)));
  const mins=[];
  for(let j=0;j<2;j++){
    const ts=new Set([0]);
    for(const x of E)for(const t of [x[j],x[j]-x[1-j]])if(t>=0)ts.add(t);
    mins.push(Math.min(...[...ts].map(t=>cost(E,j===0?t:0,j===1?t:0))));
  }
  const row=[P.size,v,...mins];
  if(row.some((x,j)=>x!==expected[k][j]))throw Error('certificate '+k);
  console.log(k,row);
}
```
The unrestricted lower bound for all tropical segments is 2 by (2) and table. This is attained exactly by the compact max-tropical segment with endpoints A=(3,−6) and C=(−2,1), the wedge portions from A up to (3,1) and left to C. (Direct max combination of homogeneous lifts gives exactly these portions by the switch formula.) It contains A,B,C, hence their projection errors are zero. O is at distance≤1 via (0,1) and E at distance≤1 via C, giving total≤2. Thus exact optimal cost=2. Every segment containing O lies in a wedge containing O, lower bounded by the constrained table minimum 3. This is attained by the similar segment between A and (−2,0) via (3,0), containing O,A,B and approximating C within1, E within2. Thus the exact constrained optimum=3. No optimizer containing the unique median O exists.

## 5. Isometric lift into the actual phylogenetic tree space

Use order (12,13,14,23,24,34) of six leaf pairs. Map chart point (x,y) to ultrametric representative
 T(x,y)=(20+x,100,100,100,100,40+y).
Each of the five data and two endpoints of the optimal unconstrained segment and median-constrained segment satisfies positivity and within-cherry<100. Therefore these are genuine equidistant four-leaf trees, all with resolved binary split of cherries {1,2} and {3,4}. For clarity, the five actual vectors are
 T(A)=(23,100,100,100,100,34),
 T(B)=(23,100,100,100,100,38),
 T(C)=(18,100,100,100,100,41),
 T(O)=(20,100,100,100,100,40),
 T(E)=(18,100,100,100,100,42).
The three-coordinate lift (x,y,0)→((x,0,0,0,0,y)+fixed w) is well-defined in projective space (duplicate the third coordinate before adding w). It is both distance-isometric (range of differences unaffected by duplication) and tropical-affine (coordinate duplication and fixed translation commute with maxima and scalar adds). The full tropical segment between two lifted endpoints remains in this image and retains binary topology, since max of shifted coordinates each satisfying the cross-vs-cherry strict inequality with a common positive margin preserves that margin. Its fit cost is exactly the base chart fit cost. The unique ambient six-coordinate median is exactly T(O) by the same pairwise triangle certificate of §2, since all involved distances unchanged and T(O) is an input datum.

Conversely take an arbitrary tropical segment in the full six-coordinate ambient projective space, not necessarily spanned by trees or lying in this image. Restrict homogeneous vectors to the three coordinates (12,34,13) and subtract the three fixed offsets (20,40,100); this defines a projective map R to R³/R1, nonexpansive because restricting coordinates can only reduce their range. It commutes with max combinations and scalar shifts, so the image of any full segment is itself a tropical segment or singleton, and R∘T=id as projective classes. For each datum, distance to full segment≥distance of restricted datum to image segment, by taking infima of pointwise nonexpansive distances. Therefore global fit cost≥2 for all ambient segments by §4. If the full segment contains T(O), its image contains O, so fit cost≥3. The lifted explicit segments attain both minima, in particular all optimizers exclude the unique tree-valued FW point. This is stronger than source restricting generator trees if that is the intended variant.

This construction has a direct extension to every N≥4 in any fixed fully resolved tree topology: choose three internal nodes, let each of the three chart homogeneous coordinates perturb the corresponding entire LCA block, and duplicate one of these coordinates across all other internal-node blocks. Choose initial internal-node heights strictly ordered along ancestor chains with gaps exceeding all finite data/endpoint perturbation differences. Then the same duplication-affine embedding and three-representative restriction prove identical exact fit costs and unique ambient median, and all lifted trees share the prescribed topology. For N4 the explicit example suffices and uses no existence of larger tree encodings.

## 6. Scope and prior

Source Page–Yoshida–Zhang 2020 Definition3.1 actual summed tropical projection distance with t vertices, Conj3.6 (t−1)th-order principal polytope; t=2 allowed as e=binom(4,2)=6. Preprint arXiv:1911.10675 Conj3.6 printed p9 labels s≥1 order, same first-order question; Problem4.1 otherwise studies three-generator fitting. Source 2020 author Zhang dissertation (Algorithms in Tropical Geometry, Conj5.21) repeats same conjecture for phylogenetic ultrametrics and explicitly distinguishes ordinary best-fit tropical *hyperplanes* from tropical principal *polytopes*; previous counterexample Example5.15 to hyperplane nesting is a different objective/type and is credited. 2021 *Projections of Tropical Fermat-Weber Points* discusses projection-on-given-polytope vs projected dataset's FW, also distinct from existence of an **optimal** polytope containing original median. 2025 *Projected Gradient Descent Method for Tropical Principal Component Analysis over Tree Space*, arXiv2504.11201, studies optimization and algorithms; no claim about its correctness here. The standard tropical metric, canonical projection, segment geometry and finite linear-cell decomposition are prior mathematical tools, not new claims. 

Exact direct live repo source queries 1911.10675, 10.1093/bioinformatics/btaa564, Page Yoshida Zhang tropical PCA all zero; phrase "Tropical principal polytope" only unrelated Gaubert–MacCaig counting papers. Conventional exact source/conjecture/author searches retrieved original and neighboring prior above, no matching 5-tree exact disproof. Indexed specialist searches should be repeated before publication; independently direct catalog gate not performed here, priority remains provisional. No assertion about higher orders≥2, generic samples, essentiality, numerical algorithms or observed biological datasets. 
