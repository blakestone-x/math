"""Solve the final linear system of Section 17 over the two-element field.

Matrices are tuples of integer ROW masks, low bit first. Words use signed
one-based generator indices. No geometric realization of input is tested.
The solver accepts Python objects through system() and solve(). The output
has the generator values, or indices of equations summing to 0 = 1.
"""
from functools import reduce
from operator import xor


def bits(a):
    while a:
        bit = a & -a
        yield bit.bit_length()-1
        a ^= bit


def dot(a, b):
    return (a & b).bit_count() & 1


def eye(n):
    return tuple(1 << i for i in range(n))


def mv(a, v):
    return sum(dot(r, v) << i for i, r in enumerate(a))


def apply_rows(a, b):
    return tuple(reduce(xor, (b[j] for j in bits(r)), 0) for r in a)


def add(a, b):
    assert len(a) == len(b)
    return tuple(x ^ y for x,y in zip(a,b))


def inverse(a):
    n = len(a)
    v = [r | (1 << (i+n)) for i,r in enumerate(a)]
    for i in range(n):
        k = next((j for j in range(i,n) if v[j] >> i & 1), None)
        if k is None:
            raise ValueError("singular matrix")
        v[k],v[i] = v[i],v[k]
        for j in range(n):
            if i != j and v[j] >> i & 1:
                v[j] ^= v[i]
    return tuple(r >> n for r in v)


def span_constraints(a, v):
    """Homogeneous equations for v in the column space of a."""
    n = len(a)
    rows = [r | (1 << (i+n)) for i,r in enumerate(a)]
    pivots = {}
    for r in rows:
        while r & ((1 << n)-1):
            p = (r & -r).bit_length()-1
            if p not in pivots:
                pivots[p] = r
                break
            r ^= pivots[p]
        else:
            yield apply_rows((r >> n,),v)[0]


def system(tau, actions, relators, meridians, pole, t):
    """Return (variable count, rows) with RHS in bit 'variable count'.

    Include every defining relator, one meridian word per curve component,
    the based pole loop and one representative t of the prescribed class.
    The variable mask consists of consecutive blocks of n bits per generator.
    """
    n = len(tau)
    I = eye(n)
    tau = tuple(tau)
    actions = list(map(tuple, actions))
    width = n * len(actions)
    assert n and 0 <= t < (1 << n)
    for a in [tau]+actions:
        assert len(a) == n and all(0 <= r < (1 << n) for r in a)
        assert apply_rows(a,tau) == apply_rows(tau,a)
    assert apply_rows(tau,tau) == I and mv(tau,t) == t
    D = add(tau,I)
    rows = []
    maps = {}
    for j,a in enumerate(actions):
        v = tuple(r << (n*j) for r in I)
        b = inverse(a)
        maps[j+1] = a,v
        maps[-j-1] = b,apply_rows(b,v)
        rhs = mv(add(a,I), t)
        rows.extend(r | (((rhs >> i) & 1) << width)
                    for i,r in enumerate(apply_rows(D,v)))

    def word(w):
        m, u = I,(0,)*n
        for letter in w:
            a,v = maps[letter]
            u = add(u,apply_rows(m,v))
            m = apply_rows(m,a)
        return m,u

    for w in relators:
        m,u = word(w)
        assert m == I, ("not a representation", w)
        rows.extend(u)
    for w in meridians:
        m,u = word(w)
        rows.extend(span_constraints(add(I,m),u))
    m,u = word(pole)
    assert m == I, "nontrivial action on restored meridian"
    rows.extend(span_constraints(D,u))
    return width,rows


def solve(width, rows):
    """Eliminate and check either a solution or an inconsistency certificate."""
    pivots = {}
    mask = (1 << width)-1
    for i,r in enumerate(rows):
        assert 0 <= r < 1 << (width+1)
        cert = 1 << i
        while r & mask:
            k = (r & mask).bit_length()-1
            if k not in pivots:
                pivots[k] = r,cert
                break
            s,c = pivots[k]
            r,cert = r ^ s,cert ^ c
        else:
            if r:
                idx = tuple(bits(cert))
                assert reduce(xor,(rows[i] for i in idx)) == 1 << width
                return {"contradiction":idx}
    witness = 1 << width
    for k in sorted(pivots):
        witness |= dot(pivots[k][0],witness) << k
    assert not any(dot(witness,r) for r in rows)
    return {"solution":witness & mask, "dimension":width-len(pivots)}


def check():
    from sympy import Matrix, eye as identity, diag, zeros
    # The six Hopf fibers. The last two planes supply a quotient of rank 4.
    t = Matrix([[0,1],[-1,0]])
    J = diag(t,t,-t,-t,t,t)
    tau = diag(identity(8)[:,[4,5,6,7,0,1,2,3]], 1,-1,1,-1)
    I = identity(12)
    assert tau.T*J*tau == -J
    v,w,c,d = I[:,0], I[:,1]+I[:,2]+I[:,5], I[:,8], I[:,9]

    def rows(m):
        return tuple(sum((int(x)&1)<<j for j,x in enumerate(row)) for row in m.tolist())

    def paired(u):
        U = u.row_join(tau*u)
        assert U.T*J*U == zeros(2)
        a = (I+u*(J*u).T)*(I-tau*u*(J*tau*u).T)
        assert a.T*J*a == J and a*tau == tau*a
        return a

    labels = [v,w,v+c]
    action = [g for u in labels for g in (paired(u),paired(u).inv())]
    assert reduce(lambda a,b:a*b,action) == I
    # Generator 7 = rho, a free generator acting trivially.
    h = list(range(1,7))
    relators = [h+[i]+[-j for j in h[::-1]]+[-i] for i in h]
    args = rows(tau), list(map(rows,action+[I])), relators, [[i] for i in h], [7]
    width,eqs = system(*args, 1 << 9)
    good = solve(width,eqs)
    assert 'solution' in good
    assert good['dimension'] == 6+4  # 6 free coefficients and N on the pole
    explicit = ((1 << 0)|(1 << 8))*((1 << 48)|(1 << 60))
    assert all(dot(r,explicit | (1 << width)) == 0 for r in eqs)
    # Check rank of the ordered parabolic space with end value zero.
    width,base = system(*args,0)
    # Remove the seven D-equations, then require zero end value.
    ordered = base[7*12:] + [1 << (72+k) for k in range(12)]
    assert solve(width,ordered)['dimension'] == 10
    assert solve(width,base+[1 << (72+k) for k in range(12)])['dimension'] == 6
    # Check that t cannot be corrected by a vector of N to be invariant.
    correction = []
    for g in action:
        l = rows((I-g)*(I+tau))
        rhs = mv(rows(I-g),1 << 9)
        correction += [r|(((rhs>>i)&1)<<12) for i,r in enumerate(l)]
    bad = solve(12,correction)
    assert 'contradiction' in bad
    # Mod-four conversion y=2z-c(g), with t_0=d anti-invariant.
    assert tau*d == -d
    lifts = [zeros(12,1)]*4 + [v+c,v+c]
    y = [2*z-(g-I)*d for g,z in zip(action,lifts)]
    for i,r in enumerate(y):
        u = labels[i//2]
        assert (r-tau*r)%4 == zeros(12,1)
        assert any((r-k*(u+tau*u))%4 == zeros(12,1) for k in range(4))
    yh = zeros(12,1)
    for g,r in reversed(list(zip(action,y))):
        yh = r+g*yh
    assert yh%4 == zeros(12,1)
    print("Six Hopf fibers. Ordered 10, fixed 6, transfer 4. No invariant lift.")
    print("Invariant lift inconsistent rows", *bad['contradiction'])
    print("Exact system consistent, affine dimension",good['dimension'])
    print("Prescribed solution and mod-four congruences verified.")



def eight():
    """An obstruction in the integral algebraic data, even with a quadratic form."""
    from sympy import Matrix, eye as identity, diag, zeros
    J2 = Matrix([[0,1],[-1,0]])
    J = diag(J2,J2,-J2,-J2,J2,J2)
    I = identity(12)
    tau = diag(identity(8)[:,[4,5,6,7,0,1,2,3]], 1,-1,1,-1)
    e,f,c,d,s = (I[:,i] for i in [0,2,8,9,10])

    def rows(m):
        return tuple(sum((int(x)&1)<<j for j,x in enumerate(row)) for row in m.tolist())

    def quadratic(x):
        return ((x>>10)+sum((x>>k & 1)*(x>>(k+1) & 1)
                             for k in range(0,12,2)))%2

    def paired(u):
        u = u+s
        U = u.row_join(tau*u)
        assert U.T*J*U == zeros(2)
        assert any(abs(U.extract([i,j],[0,1]).det())==1
                   for i in range(12) for j in range(i))
        assert quadratic(rows(u.T)[0]) == quadratic(rows((tau*u).T)[0]) == 1
        a = (I+u*(J*u).T)*(I-tau*u*(J*tau*u).T)
        assert a.T*J*a == J and a*tau == tau*a
        return a

    actions = []
    for u in [e,f,-e-f]:
        actions.extend([paired(u+c),paired(u).inv()])
    actions.extend([paired(e+d),paired(e+d).inv()])
    assert reduce(lambda a,b:a*b,actions) == I
    # A quadratic form with given polarization is fixed if fixed on a basis.
    for a in actions+[tau]:
        for j in range(12):
            assert quadratic(mv(rows(a),1 << j)) == quadratic(1 << j)
    h = list(range(1,9))
    args = (rows(tau),list(map(rows,actions+[I])),
            [h+[i]+[-j for j in h[::-1]]+[-i] for i in h],
            [[i] for i in h],[9],1 << 9)
    width,eqs = system(*args)
    bad = solve(width,eqs)
    assert 'contradiction' in bad
    print('Eight Hopf fibers. Integral product I, invariant quadratic form.')
    print('Exact system inconsistent rows',*bad['contradiction'])
    width,eqs = system(*args[:-1],(1 << 9)|(1 << 11))
    z = [zeros(12,1),e+s,zeros(12,1),f+s,zeros(12,1),-e-f+s,e+d+s,e+d+s,zeros(12,1)]
    witness = (1 << width) | sum(rows(v.T)[0] << (12*i) for i,v in enumerate(z))
    assert all(dot(r,witness) == 0 for r in eqs)
    assert 'solution' in solve(width,eqs)
    print('Second anti-invariant class passes. Explicit witness checked.')


if __name__ in ('__main__','<run_path>'):
    check()
    eight()
