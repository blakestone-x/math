# Three actual root colors are necessary in the split quartic dyadic case

**Reduction.** In the remaining split \(\mathbb F_{16}\) dyadic case for a hypothetical 17-point real-quartic counterexample, the root layer has at least three actual colors, of which at least two are frequent. The [previous root-layer theorem](rare-distance-split-root-two-colors-17.md) already excludes one root color and the case of one frequent root color plus the diameter. Here we exclude exactly two frequent root colors with the diameter deeper. This is not a closure of the split quartic case.

The only new calculation is a support restriction over characteristic 2. In particular it applies to any of the independently normalized split-coordinate digit grids of the previous theorem in characteristic 2, not just \(\mathbb F_{16}\). We retain the previously verified no-square and few-distance core bounds.

If the root has two frequent colors and no diameter, its pair count \(R\) lies in \([36,42]\): at least \(2\cdot18\) root pairs, and five other frequent colors plus the diameter give at least \(5\cdot18+4\) deeper pairs out of 136. Thus every row/column has at most 12 points by the six-color core bound. Choose a point of minimum root degree \(t\le\lfloor 2R/17\rfloor\le4\). Use \(C\) for its cell population, \(A,B\) for the exclusive row/column populations, and \(t\) for the number of outside points. Then \(A+B+C+t=17\) and \(A,B\ge5-t\). If \(t=0\) the two shoulders give a forbidden two-color \(K_{5,5}\). Otherwise the pivot, both shoulders, and outside all have nonempty support.

## 1. A surviving support would be two-by-two

Place the pivot digit at \((0,0)\). Take one occupied cell in its row and one in its column, and scale the two digit coordinates independently so these are \((0,1)\) and \((1,0)\). This only multiplies every root norm residue by a fixed nonzero scalar, and preserves all row and column sets. Their mutual pair is root and has residue 1; all root residues lie in \(\{1,\lambda\}\) for some \(\lambda\ne0,1\), choosing any extra value if only one residue is actually active.

For an outside digit cell \((x,y)\), both \(x,y\) are nonzero, \(xy\in\{1,\lambda\}\), and additionally
\[
  x(y+1)\in\{1,\lambda\}\quad(y\ne1),\qquad
  (x+1)y\in\{1,\lambda\}\quad(x\ne1).
\]
If \(x=1,y\ne1\), the first root condition yields \(y=\lambda\), and \(1+\lambda\notin\{1,\lambda\}\) violates the second condition. Symmetrically \(y=1\) implies \(x=1\). Otherwise all three residue expressions are constrained, and the first and second differ by \(x\ne0\), so their sum in characteristic 2 gives \(x=1+\lambda\). Likewise \(y=1+\lambda\). Then \((1+\lambda)^2\in\{1,\lambda\}\) forces \(\lambda^2+\lambda+1=0\).

Thus the outside digits can only be \((1,1)\) or, in that primitive-cube-root case, \((w,w)\) with \(w=1+\lambda=\lambda^2\). These cannot coexist: their mutual root residue is \((1+w)^2=\lambda^2=w\notin\{1,\lambda\}\). Therefore **all** \(t\) outside points occupy one cell. Any additional occupied shoulder cell on the row would have to be \((0,\lambda)\), by comparing with \((1,0)\). Its pair to \((1,1)\) would have forbidden residue \(1+\lambda\). Its pair to the alternative \((w,w)\) also would have forbidden residue \(w(w+\lambda)=w\). The same argument excludes additional shoulder cells on the column. Hence \(P\) is supported on exactly four digit cells. The alternative outside digit \((w,w)\) is impossible for the root palette budget: its pairs to \((0,1)\) and \((1,0)\) have root residue \(w(w+1)=1\), whereas its pair to the pivot has residue \(\lambda\), and there is no further root pair of residue \(\lambda\) on this support. Thus all \(Ct\) pairs from pivot to outside would have their own single frequent color and need at least 18 edges. They form a monochromatic \(K_{C,t}\), which has at most two vertices on one side and, if that side has two, at most two on the other (no monochrome \(K_{2,3}\)); if a side is one, the other has at most 12 points by its row cap. In all cases \(Ct<18\), contradiction. Only \((1,1)\) can occur in a surviving configuration, and the asserted two-by-two geometry and exact formula then apply.

## 2. A short population cap

Write \(A\le B\). In either complete bipartite root component, the two-color \(K_{4,5}\) bound holds because there is no square, and the elementary \(K_{2,9}\) two-color bound holds by intersection of two pairs of circles. Apply them to both \(K_{A,B}\) and \(K_{C,t}\).

| \(t\) | Bound on \(R=AB+Ct\) | Reason |
|---:|---:|---|
| 1 | 24 | \(A,B\ge4\), hence \(A=B=4,C=8\) |
| 2 | 32 | \(A=3,B\le8\) gives \(R=24+B\); else \(A=B=4\) |
| 3 | 34 | \(A=2\) requires \(B\ge4\) since \(C=12-B\le8\), giving \(36-B\); \(A=3\) gives 33; else \(A=B=4\) gives 34 |
| 4 | 34 | \(C\le4\) gives \(A+B\ge9\); for \(A=1,2,3\) respectively \(R=48-3B,44-2B,40-B\), and \(A\ge4\) would force \(A=B=4\), impossible |

In all cases \(R<36\), contradicting the two frequent root colors. The optional exact integer replay uses Node.js 18 or later with no packages or input:

    node verify_split_root_two_frequent_17.js
