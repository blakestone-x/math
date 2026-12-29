"""Exact D_n source-matrix and trace-intersection check. Requires SymPy."""
from sympy import Matrix, eye, symbols, I, expand, groebner, QQ

x, y, z, t = symbols("x y z t")
K = QQ.algebraic_field(I)

def matrices(n):
    k = n // 2
    yield Matrix([[0, -x*x-y**(n-2)], [y, 0]])
    for j in range(2, n-1):
        h = j//2
        if j % 2 == 0:
            yield Matrix([
                [0, 0, -x*y, -y**(n-1-h)],
                [0, 0, -y**h, x],
                [x, y**(n-1-h), 0, 0],
                [y**h, -x*y, 0, 0],
            ])
        else:
            yield Matrix([
                [0, 0, -x*y, -y**(n-1-h)],
                [0, 0, -y**(h+1), x*y],
                [x, y**(n-2-h), 0, 0],
                [y**h, -x, 0, 0],
            ])
    if n % 2:
        yield Matrix([[I*y**k, -x], [x*y, -I*y**k]])
        yield Matrix([[-I*y**k, -x*y], [x, I*y**k]])
    else:
        for s in (1, -1):
            yield Matrix([[0, -x-s*I*y**(k-1)],
                          [x*y-s*I*y**k, 0]])

def gb(gens):
    return [p.as_expr() for p in groebner(gens, x,y,z, order="lex",domain=K).polys]

def intersect(A,B):
    G = groebner([t*a for a in A] + [(1-t)*b for b in B],
                 t,x,y,z, order="lex",domain=K)
    return gb([p.as_expr() for p in G.polys if not p.as_expr().has(t)])

def main():
    count = entries = intersections = 0
    for n in range(4,41):
        k = n // 2
        f = x*x*y+y**(n-1)
        ideals = []
        for P in matrices(n):
            d = P.rows
            assert all(expand(e)==0 for e in P*P+f*eye(d))
            count += 1
            entries += d*d
            ideals.append(gb(list(z*eye(d)+P)+[z*z+f]))
        B = ideals[0]
        for A in ideals[1:]:
            B = intersect(B,A)
        assert B == gb([x*x,x*y,y**k,z]), (n,B)
        intersections += 1
    assert (count,entries,intersections)==(814,11692,37)
    print(f"PASS: {count} factorizations, {entries} entry identities, "
          f"{intersections} complete intersections")
if __name__ == "__main__":
    main()
