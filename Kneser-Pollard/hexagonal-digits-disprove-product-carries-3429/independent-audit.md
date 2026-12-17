# Independent audit: hexagonal digits and two-dimensional carries

**2026-12-17 · PASS.** I checked the complete manuscript *Hexagonal digits beat the square in the two-dimensional carries problem*, SHA-256 `ea8533110b1ddddfd514e747de15ff7027969de02a9d0088ca764f71ba203d83`. This is internal independent mathematical review, not external peer review, formal verification, or a claim of historical priority.

## Exact question

I checked [Diaconis–Shao–Soundararajan, arXiv:1309.0434v1, §1.2, p. 3](https://arxiv.org/pdf/1309.0434v1#page=3) and [§7, p. 13](https://arxiv.org/pdf/1309.0434v1#page=13). The successful event tests whether the product in the ambient group is already among the chosen representatives. Here that means ordinary integer-vector addition, not reduction to the quotient or to a larger finite modulus. The normalization uses the square of the number of representatives, i.e. all ordered pairs, including equal inputs. The stated two-dimensional conjecture uses the square of the one-dimensional optimum and proposes the limiting value \(9/16\). There is no product-set or symmetry constraint on the competing representatives.

## Direct finite replay

I constructed the 25 explicit vectors from the six rows. Their residue vectors number 25, and the set includes zero. I enumerated all 625 input pairs and tested unreduced membership, independently of the interval-intersection shortcut. All 36 entries match the printed matrix. The row totals are \(19,60,77,89,77,41\); their sum gives \(363/625\), strictly above \(361/625\). The following standalone Python reproduces the exact enumeration (the audit run used the same direct method in JavaScript).

```python
rows = [(-3,1,2),(-2,-1,3),(-1,-2,2),(0,-2,2),(1,-3,1),(2,-2,0)]
X = {(x,y) for x,lo,hi in rows for y in range(lo,hi+1)}
assert len(X) == len({(x%5,y%5) for x,y in X}) == 25
assert (0,0) in X
M = [[0]*6 for _ in range(6)]
for x,y in X:
    for z,t in X:
        if (x+z,y+t) in X:
            M[x+3][z+3] += 1
assert list(map(sum,M)) == [19,60,77,89,77,41]
assert sum(map(sum,M)) == 363 > (25-25//4)**2
print(*M, sep="\n")
```

## Infinite family

For \(Q(x,y)=x^2+xy+y^2\), subtracting the value at \((x,y)\) from that at \((x-i,y-j)\) gives \(Q(i,j)-i(2x+y)-j(x+2y)\). Testing the three primitive directions and their negatives gives the proposed cell. Under the stated determinant-three map, the six vertices are \(\pm(1,0),\pm(0,1),\pm(1,-1)\). The maximum of \(is-jt\) there is \(\max(|i|,|j|,|i+j|)\), half the corresponding absolute-value sum. For integers each absolute value is at most the square. This proves sufficiency for all translates, with strict inequalities inside for nonzero translates. In particular the cell has area one and its interior grid points are forced choices. Differing tie choices can affect only boundary comparisons for one of the two vectors or their sum. In dimension four these lie in finitely many hyperplanes meeting only \(O(b^3)\) mesh cubes in the bounded region. The Riemann sum error is therefore \(O(1/b)\).

For the integral, the two linear changes of variables contribute \(1/9\); the six sign sectors of \((s,t,-s-t)\) are equivalent by determinant-one-in-absolute-value symmetries. On \(u,v\ge0,\ u+v\le1\), intersecting the hexagon with its translate leaves a rectangle of sides \(2-u,2-v\) less two right triangles of area \(1/2\) each. The triangular integrals of \(1,u,v,uv\) are \(1/2,1/6,1/6,1/24\). Thus the limiting probability is \((6/9)(3/2-2/3+1/24)=7/12\), beating \(9/16\) by \(1/48\). This proves a lower bound for the liminf of the optimum and disproves the proposed asymptotic value; it does **not** assert a matching upper bound. [Shao, Corollary 2.4](https://arxiv.org/pdf/1308.2247#page=6) indeed supplies an asymptotic ball upper bound, not an exact finite-base one.
