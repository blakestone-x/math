"""Exact small certificates for Section 17. The link example is abstract.

No loop of Hermitian matrices or top spectral tube is inferred from it.
Uses Python 3 and SymPy. Binary rows and columns below are bit vectors.
"""
from itertools import product
from math import comb
from sympy import Matrix, eye, zeros, symbols, expand, Poly, diag


def binary_rank(columns):
    pivots = {}
    for col in columns:
        while col:
            i = col.bit_length()-1
            if i not in pivots:
                pivots[i] = col
                break
            col ^= pivots[i]
    return len(pivots)


def numbers():
    # Push the degree-five part of c(TX) to the product using (x+y)^5.
    chi = sum(comb(6, i)*comb(6, j)*(-1)**(5-i-j)*comb(9-i-j, 4)
              * comb(10-i-j, 5-i) for i in range(6) for j in range(6-i))
    rows = [[comb(5, 5-i-j) % 2 for j in range(4)] for i in range(3)]
    assert rows == [[1, 1, 0, 0], [1, 0, 0, 1], [0, 0, 1, 1]]
    assert binary_rank([sum(x << j for j, x in enumerate(r)) for r in rows]) == 3
    assert chi == -300 and 12-chi == 312
    print("Degree-six pairing", rows, "rank 3. Euler", chi, "middle rank", 12-chi)


def germs():
    x = symbols('x0:6')
    y = symbols('y0:6')
    a,b,c,d,e,f = x
    A,B,C,D,E,F = y
    tests = Matrix([
        b*C+d*B+e*E+f*E-e*F,
        a*C-c*A+e*E+f*F,
        a*D-d*A+b*D+c*B,
        a*E-e*A-f*F+b*E+e*B,
        a*F-f*A+b*F+f*B])
    # In each chart solve the regular equations through the second jet.
    for j in [0, 1]:
        eq = tests.subs({x[j]: 1, y[j]: 1})
        free = [x[1-j], y[1-j], *x[2:]]
        var = [*free, *y[2:]]
        origin = dict.fromkeys(var, 0)
        assert eq.subs(origin) == zeros(5,1)
        sing = eq[j]
        reg = eq.extract([i for i in range(5) if i != j], [0])
        L = reg.jacobian(var).subs(origin)
        assert L[:,6:] == eye(4)
        lin = -L[:,:6]*Matrix(free)
        jet = lin - reg.subs(dict(zip(y[2:],lin)))
        Q = expand(sing.subs(dict(zip(y[2:],jet))))
        H = Matrix([Q]).jacobian(free).jacobian(free).subs(origin)
        assert H.rank() == 5+j
        if j == 0:
            assert H[:,5] == zeros(6,1)
            assert expand(Q.subs(dict.fromkeys(free[:5],0))).coeff(f,3)==1
    print("Two marked charts. Hessian ranks 5 and 6. Cubic on first null axis 1.")


def hopf():
    t = Matrix([[0,1],[-1,0]])
    J = diag(t,t,-t,-t)
    I = eye(8)
    swap = I[:,[4,5,6,7,0,1,2,3]]
    assert swap.T*J*swap == -J
    v = I[:,0]
    w = I[:,1]+I[:,2]+I[:,5]
    V,W = [Matrix.hstack(u,swap*u) for u in [v,w]]
    assert V.T*J*V == W.T*J*W == zeros(2)
    assert abs(V.row_join(W).extract([0,4,2,6],range(4)).det())==1
    assert all(int(a)%2 for a in V.T*J*W)

    def paired(u):
        # x -> x + (x^T J u) u
        g = (I+u*(J*u).T)*(I-swap*u*(J*swap*u).T)
        assert g.T*J*g == J and g*swap == swap*g
        assert g.inv() == (I+swap*u*(J*swap*u).T)*(I-u*(J*u).T)
        return g

    a,b = paired(v),paired(w)
    action = [a,a.inv(),b,b.inv()]
    # Columns parametrize the eight possible values, two per meridian.
    assignments = [M*I[2*j:2*j+2,:] for j,M in enumerate([V,V,W,W])]
    prefix = I
    crossed = zeros(8)
    for g,c in zip(action,assignments):
        crossed += prefix*c
        prefix = prefix*g
    assert prefix == I
    # For each relator h g = g h compute the crossed difference.
    equations = Matrix.vstack(*[(I-g)*crossed for g in action])
    rows = [sum((int(x)%2) << j for j,x in enumerate(r)) for r in equations.tolist()]
    P = [v for v in range(256) if all((v&r).bit_count()%2 == 0 for r in rows)]
    tau = lambda x: ((x&85)<<1) | ((x&170)>>1)
    assert all(tau(x) in P for x in P)
    ranks = (binary_rank(P),binary_rank([x for x in P if tau(x)==x]),
             binary_rank([x^tau(x) for x in P]))
    labels = (I+swap)*Matrix.hstack(v,v,w,w)
    rel = 4-binary_rank([sum((int(x)%2)<<i for i,x in enumerate(col))
                         for col in labels.T.tolist()])
    assert ranks == (6,4,2)
    assert ranks[1]-ranks[2] == rel == 2
    print("Abstract four-fiber link. Ordered, fixed and transfer dimensions", ranks)
    print("Transfer quotient and relation space both have dimension",rel)


if __name__ in ('__main__','<run_path>'):
    numbers()
    germs()
    hopf()
