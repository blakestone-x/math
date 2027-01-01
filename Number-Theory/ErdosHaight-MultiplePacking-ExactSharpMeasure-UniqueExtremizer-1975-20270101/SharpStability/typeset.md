# Sharp quantitative stability and every equality case for the Erdős–Haight multiple-packing problem

Blake Stone — January 1, 2027

## Abstract

For admissible measurable \(S\subset(1,\infty)\), write \(\Delta=1141/720-|S|\), where \(S_*\) is the five-interval maximizer identified in the preceding work. We prove the globally sharp stability estimate \(|S\triangle S_*|\le119\Delta\). We also classify every equality set up to null sets: it is obtained by removing an arbitrary measurable subset \(T\subset(20/3,27/4)\) and inserting its three scaled copies \(T/4,T/3,2T/5\). In particular equality is attained at every \(0\le\Delta\le1/720\), and at no larger deficit. The proof perturbs the original dual by an explicit zero-integral step function. A finite exact check of 343 rational cells and a harmonic tail certify the new dual inequality. This is a stability extension, not a first claim of the original sharp measure or uniqueness theorem.

## 1. Source, notation and statement

The historical source is P. Erdős, *Problems and results on diophantine approximations (II)*, Lecture Notes in Mathematics 475 (1975), pp. 89–99, printed p. 94, Section 5, [DOI](https://doi.org/10.1007/BFb0074258), [actual PDF](https://www.renyi.hu/~p_erdos/1975-31.pdf#page=6). See [the preceding sharp-measure and uniqueness theorem](https://github.com/blakestone-x/math/blob/d536a9cef203089f87d793c1530531f732c13cf3/Number-Theory/ErdosHaight-MultiplePacking-ExactSharpMeasure-UniqueExtremizer-1975-20270101/paper.md), with its exact inverse-image table and original dual.

A measurable set \(S\) is admissible if for every real \(x>1\), \(\sum_{n\ge1}{\bf1}_S(nx)\le1\). The preceding theorem proves that its largest possible measure on \((1,\infty)\) is
\[
M=\frac{1141}{720},
\quad
S_*=(27/16,20/9)\cup(5/2,8/3)\cup(27/10,3)
\cup(9/2,5)\cup I,\qquad I=(20/3,27/4).
\]

**Theorem.** Every admissible \(S\subset(1,\infty)\) satisfies
\[
|S\triangle S_*|\le119(M-|S|).
\qquad \text{(1)}
\]
The constant 119 is best possible. Equality holds if and only if, up to null sets,
\[
S=(S_*\setminus T)\cup(T/4)\cup(T/3)\cup(2T/5)
\quad\text{for some measurable }T\subset I.
\qquad \text{(2)}
\]
Every displayed set in (2) is pointwise admissible. Hence the linear bound is attained precisely for deficits in \([0,1/720]\).

For arbitrary admissible \(S\subset(0,\infty)\), the same sharp constant applies with maximizer \((0,1]\cup S_*\) and maximum \(M+1\); equality in that formulation additionally requires \(S\) to contain \((0,1]\) up to a null set. The statements rescale to every positive cutoff.

## 2. Perturbed dual

The old nonnegative weight \(\eta\) is supported on \((1,2)\), with consecutive breakpoints
\[
(1,10/9,9/8,5/4,3/2,5/3,2)
\]
and respective interval values
\[
(2,21/10,7/3,2,5/4,1).
\]
Boundary values can be set to zero. Its integral is \(M\). Define a new nonnegative weight
\[
\tilde\eta=\eta+\frac1{59}{\bf1}_{I/4}
+\frac2{59}{\bf1}_{I/5}
-\frac{39}{590}{\bf1}_{I/6}.
\qquad \text{(3)}
\]
The correction is supported in \((1,2)\) and preserves the integral, since
\[
\frac{1/4+2/5}{59}-\frac{39}{590\cdot6}=0.
\]
The negative correction is on \(I/6=(10/9,9/8)\), where the old weight is \(21/10\), so the new weight remains strictly positive almost everywhere on \((1,2)\).

Define the covering profile for \(s>1\) by
\[
D(s)=\sum_{n\ge1}\frac{\tilde\eta(s/n)}n .
\]
We will check explicitly that, outside countably many breakpoints,
\[
D(s)=1\text{ on }S_*,
\qquad
D(s)\ge60/59\text{ off }S_*.
\qquad \text{(4)}
\]
Moreover the equality locus of the second inequality consists exactly of the three open intervals
\[
I/4,\quad I/3,\quad 2I/5.
\qquad \text{(5)}
\]
Consequently Tonelli and admissibility imply
\[
M\ge\int_S D(s)\,ds
\ge |S|+\frac{|S\setminus S_*|}{59}.
\]
Writing \(\Delta=M-|S|\) gives \(|S\setminus S_*|\le59\Delta\). Since
\[
|S\triangle S_*|=\Delta+2|S\setminus S_*|,
\]
this proves (1).

### Exact finite certificate of (4) and (5)

Use denominator 720 for breakpoints and denominator 3540 for the perturbed weights:
\[
\begin{aligned}
B&=(720,800,810,900,960,972,1080,1200,1215,1440),\\
W&=(120,126,140,120,120,120,75,60,60),\\
Q&=(0,-39,0,0,20,0,0,10,0).
\end{aligned}
\]
The new weight numerators are \(59W+6Q\). Form the sorted list of all \(nB_j\le51840\) for \(1\le n\le72\), adjoining 720 and 51840. It has 343 open consecutive cells. On such a cell \((a/720,b/720)\), the exact profile numerator over denominator \(3540\cdot72!\) is
\[
T(a,b)=
\sum_{\substack{1\le n\le72,\ 0\le j<9\\2nB_j<a+b<2nB_{j+1}}}
(59W_j+6Q_j)\frac{72!}{n}.
\]
The optimizer intervals in these units are
\[
(1215,1600),(1800,1920),(1944,2160),(3240,3600),(4800,4860).
\]
Every one of their endpoints is a grid point. The exact integer check gives \(T=3540\cdot72!\) on optimizer cells and \(T\ge3600\cdot72!\) on every other cell, with the latter equality precisely on the cells \((1200,1215),(1600,1620),(1920,1944)\), which are (5). The following complete JavaScript checker uses no floating-point arithmetic in these comparisons.

    const B=[720,800,810,900,960,972,1080,1200,1215,1440];
    const W=[120,126,140,120,120,120,75,60,60];
    const Q=[0,-39,0,0,20,0,0,10,0];
    const I=[[1215,1600],[1800,1920],[1944,2160],
             [3240,3600],[4800,4860]];
    const N=Array.from({length:72},(_,i)=>BigInt(i+1))
       .reduce((a,b)=>a*b,1n);
    const L=[...new Set([720,51840,
       ...Array.from({length:72},(_,i)=>B.map(b=>(i+1)*b))
       .flat().filter(x=>x<=51840)])].sort((a,b)=>a-b);
    let equality=[];
    for(let i=0;i<L.length-1;i++){
      const [a,b]=L.slice(i,i+2),m=a+b;
      let T=0n;
      for(let n=1;n<=72;n++) for(let j=0;j<W.length;j++)
        if(2*n*B[j]<m && m<2*n*B[j+1])
          T+=BigInt(59*W[j]+6*Q[j])*(N/BigInt(n));
      const inside=I.some(([x,y])=>2*x<m&&m<2*y);
      if(inside ? T!==3540n*N : T<3600n*N)
        throw Error("failed at "+a+","+b);
      if(!inside && T===3600n*N) equality.push([a,b]);
    }
    if(L.length!==344 || JSON.stringify(equality)!==
       JSON.stringify([[1200,1215],[1600,1620],[1920,1944]]))
      throw Error("wrong grid or equality locus");
    console.log("PASS 343 cells; strict off-optimizer gap 1/59",
                "attained on",equality);

### Infinite tail

For \(s\ge72\), the original profile is at least \(\log3-5/s\), by the harmonic integral bound in the preceding theorem. For completeness, use \(\eta\ge2\) on \((1,3/2)\) and \(\eta\ge1\) on \((3/2,2)\) a.e.; then bound the two sums over \(2s/3<n<s\) and \(s/2<n<2s/3\) below by \(\log(B/(A+1))\) for their respective endpoints, and use \(\log(1+u)\le u\).

Only the negative correction in (3) can lower the profile. Its contributing integers satisfy \(8s/9<n<9s/10\), so there are at most \(s/90+1\) terms, each with \(1/n\le9/(8s)\). Thus
\[
D(s)\ge\log3-\frac5s-\frac{39}{590}\left(\frac1{80}+\frac9{8s}\right).
\]
The first three terms of the arctanh series give
\(\log3>1+1/12+1/80\). At \(s=72\), the rational lower bound minus \(60/59\) is \(12881/1699200>0\). The bound increases with \(s\). This proves the strict tail and completes (4), (5).

## 3. All sharpness examples and all equality cases

For measurable \(T\subset I\), make the exchange (2). The three added copies lie in the disjoint holes
\[
I/4=(5/3,27/16),\quad I/3=(20/9,9/4),\quad
2I/5=(8/3,27/10).
\]
The only inverse-multiple images of the added copies above 1 are
\[
T/4,\quad T/3,\quad T/6,\quad 2T/5,\quad T/5.
\]
Their respective enclosing intervals are pairwise disjoint. The preceding theorem's explicit inverse-image table shows that the copies \(T/4,T/3,T/6,T/5\) are freed exactly by deleting the corresponding \(T\) from the old optimizer, and \(2I/5\) is in an originally unused interval. No other inverse images conflict. This establishes pointwise admissibility. The measure added is \((1/4+1/3+2/5)|T|=59|T|/60\). Hence
\[
\Delta=|T|/60,\qquad
|S\triangle S_*|=119|T|/60=119\Delta.
\]
Since \(|I|=1/12\), arbitrary measurable \(T\) gives every deficit in \([0,1/720]\).

Conversely, if equality holds in (1), both of the preceding Tonelli inequalities must be equalities. By (4), (5), \(S\) is contained a.e. in \(S_*\cup(I/4)\cup(I/3)\cup(2I/5)\); by the strict positivity of \(\tilde\eta\), it satisfies
\[
\sum_{n\ge1}{\bf1}_S(nx)=1
\quad\text{for almost every }1<x<2.
\qquad \text{(6)}
\]
For \(t\in I\), inspect \(x=t/4,t/5,t/6\). In the displayed allowable set, the only multiples at those three \(x\)'s are respectively \(\{t,t/4\}\), \(\{t,2t/5\}\), and \(\{t,t/3\}\), by the explicit interval endpoints. Equation (6), after scaling its null exceptional set, forces the indicators of all three added copies to equal \(1-{\bf1}_S(t)\) a.e. Thus with \(T=I\setminus S\) the measure added is \(59|T|/60\). Equality in (1) also gives \(|S\setminus S_*|=59\Delta\), so \(\Delta=|T|/60\). It follows that \(|S_*\setminus S|=\Delta+59\Delta=|T|\); therefore no other part of \(S_*\) was removed except a null set. This proves (2) for every equality case.

If arbitrary positive \(S\) is allowed, let \(d_0=|(0,1]\setminus S|\). The total deficit is \(\Delta+d_0\), and the symmetric difference is \(|S\cap(1,\infty)\triangle S_*|+d_0\le119\Delta+d_0\le119(\Delta+d_0)\), with equality forcing \(d_0=0\). Scaling by any positive cutoff preserves the dimensionless constant.

## Scope and verification

The original 1975 question and its sharper value and uniqueness theorem are explicitly credited above. The current exact title/constant and broader multiple-packing stability searches return no matching stability result. This follows a private research suggestion; its proof has been independently reconstructed from the original inverse-image table, including an independent exact 343-cell BigInt replay and rational tail calculation. The published original Lean verification is for the old extremal value and uniqueness; no formal verification of the new constant is claimed. Two additional independent cold reconstructions checked the full proof, including the equality classification, and a second exact V8 replay confirmed all 343 cells and equality loci. The proof here is unconditional; the all-deficit nonlinear optimal tradeoff beyond \(1/720\) is not asserted.
