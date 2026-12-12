"""Finite exact diagnostics for the evaluated biclique-transfer proof.
The analytic arguments and inherited lemmas are not certified by this program.
"""
from collections import Counter
from fractions import Fraction as Q
from itertools import permutations, combinations, product


if not __debug__:
    raise RuntimeError("Run without -O")


def ledger():
    # Crossing constants; arc decomposition and equal-length estimates.
    assert 6**3 == 3*72
    assert 2**3 * 72 < 16**3
    assert 16*2*Q(1,64) == Q(1,2)
    assert 32**3 == 2**15
    assert 11**3 > 72*16
    assert 32*11 + 156 + 8 < 2**11
    assert 3*11 < 4*(16-3)
    assert 19 == 3+4*4 and (19+1)*4 == 80 and 19*4 == 76
    assert 16*80+76 < 2**12
    assert 2**12*(Q(1,2**21)+Q(2,2**32)) < Q(1,2)
    assert 16*4 > 21*3 and 1+18 < 2*10
    assert (1+Q(5,6))/2 == Q(11,12)
    # Geometric constraints and selection.
    assert 1240 >= 4*60 and 1240 >= 12*60
    assert 1240+14*4 == 1296 and 20*Q(3,2)-16 == 14
    assert 15-Q(1240,10) == -109
    assert 1240//4 == 310
    assert Q(2*2**16,2**310)+Q(2**10,2**100) < 1
    assert 1+4*8**2 < 2**9
    assert 2**15*(2+2**17)+2 < 2**34
    assert Q(2*2**34,2**38) <= Q(1,4)
    assert Q(3,4)*Q(13,16)-Q(1,4) > Q(1,4)
    assert 21 == 19+2 and 23 == 21+2 and 2*36*2**23 < 2**30
    assert 49 == 30+19 and 49+10+1 == 60
    assert 2**32 * 12 < 2**36
    assert 342 == 2*(13**2+2) and 10*342 < 64**2
    assert Q(4*64,3)*16*12 == 2**14
    assert 21+4*36+38 == 203 and 310-203 == 107
    # Selection exponents in M,d,D before substituting d <= 2^38 M.
    bvec = (2, -1, 0)
    qvec = (Q(1,2), Q(1,2), -1)
    assert tuple(x+4*y for x,y in zip(bvec,qvec)) == (4,1,-4)
    # Record supports and frame constants.
    assert 2*2**16+1 < 2**18 and 18*2 == 36
    assert 36+16-107 == -55 and 36+13 == 49
    assert 49+12 == 61 and 61*2 == 122
    assert 64**3 == 2**18 and 2**21*(3+5) < 2**25
    assert 4*(1+2**25) < 2**28 and 2**28+4 < 2**29
    assert 2**5+2**29+2**33+2**12 < 2**34
    assert 34-Q(3,4)*214 < -122
    print("Constants: 2^1240 M^20/D^16, 2^1296 K^14; "
          "B q^4 / n^(1/4) <= 2^-107; final gap > 4 bits")


def sweep():
    count = 0
    for n in range(4,8):
        for order in permutations(range(n)):
            cur = list(range(n))
            states = [tuple(cur)]
            swap_at = []
            for at, item in enumerate(order):
                j = cur.index(item)
                while j > at:
                    cur[j-1],cur[j] = cur[j],cur[j-1]
                    swap_at.append(j-1)
                    states.append(tuple(cur))
                    j -= 1
            for d in range(4,n+1):
                a = d//4
                assert a*8 >= d
                used = 0
                mark = set(states[0][:d-a])
                common = set(states[0][:d])
                for at, state in zip(swap_at, states[1:]):
                    used += int(at < d)
                    common &= set(state[:d])
                    if len(mark-common) >= a:
                        assert used >= a*a
                        mark = set(state[:d-a])
                        common = set(state[:d])
                        used = 0
                    assert 2*len(common) >= d
                count += 1
    print("Sweep/restart cases:", count)


def packing():
    # All membership words of length four except at least one word:
    # every such family has shattering dimension at most three.
    count = 0
    for mask in range(2**16-1):
        edges = sum((mask >> i & 1) and (mask >> (i ^ (1<<k)) & 1)
                    for i in range(16) for k in range(4) if not i>>k & 1)
        assert edges <= 3*mask.bit_count()
        count += 1
    print("Packing unit-graph families:",count)
    for b in range(1,251):
        for a in range(b+1):
            assert min(a,b-a)*b >= a*(b-a)
    for size in range(4,1001):
        assert 6*(size//3) >= size
    for xyz in product(range(17), repeat=3):
        assert max(xyz)-min(xyz) == sum(
            any(x <= threshold for x in xyz)
            and any(x > threshold for x in xyz) for threshold in range(16))
    print("Active split / rank identities:",17**3)


def dot(u,v):
    return u[0]*v[0]+u[1]*v[1]


def norm(u):
    return dot(u,u)


def sub(u,v):
    return u[0]-v[0], u[1]-v[1]


def gform(M,x,y):
    # All conics here use a diagonal quadratic part.
    return M[0]*x[0]*y[0]+M[1]*x[1]*y[1]


def reduced(M,p,e,t):
    # x = t e + (L + u) f, f a quarter-turn of e.  The basis is
    # orthogonal but not normalized, avoiding any square roots.
    f = -e[1],e[0]
    a = gform(M,f,f)
    b = 2*gform(M,e,f)*t+dot(M[2:4],f)
    c = gform(M,e,e)*t*t+dot(M[2:4],e)*t+M[4]
    assert a
    L = -b/(2*a)
    R = L*L-c/a
    P = norm(e)*(t*t+L*L+R)-2*(t*dot(e,p)+L*dot(f,p))+norm(p)
    U = 2*(norm(e)*L-dot(f,p))
    return P,U,R


def norm_value(M,p,q,p2,q2,t):
    e, f = sub(p2,p),sub(q2,q)
    s = (2*norm(e)*t + norm(q2)-norm(q)-norm(p2)+norm(p))/(2*norm(f))
    P,U,R = reduced(M,p,e,t)
    T,V,S = reduced(M,q,f,s)
    H = (P-T)**2
    return (H+U*U*R-V*V*S)**2-4*H*U*U*R


def conic_tests():
    def point(M,x):
        return gform(M,x,x)+dot(M[2:4],x)+M[4]
    def circle(t,c):
        return c+(1-t*t)/(1+t*t),2*t/(1+t*t)
    vals = [Q(i,12) for i in range(1,7)]
    par = [(t,t*t) for t in vals]
    ell = [(2*(1-t*t)/(1+t*t),2*t/(1+t*t)) for t in vals]
    hyp = [(2*(1+t*t)/(1-t*t),2*t/(1-t*t)) for t in vals]
    c0,c3 = [[circle(t,k) for t in vals] for k in (0,3)]
    examples = [
        ((1,0,0,-1,0),par,par),
        ((1,4,0,0,-4),ell,ell),
        ((1,-4,0,0,-4),hyp,hyp),
        ((1,1,-6,0,8),c0,c3),
        ((1,1,0,0,-1),c3,c0),
    ]
    counts = []
    for M,X,Y in examples:
        assert all(point(M,x)==0 for x in Y)
        labels = list(permutations(X,2))
        norms = equal = 0
        for (p,q),(p2,q2) in combinations(labels,2):
            if p==p2 or q==q2:
                continue
            if M[1] == -4 and any(
                gform(M,(-d[1],d[0]),(-d[1],d[0])) == 0
                for d in (sub(p2,p),sub(q2,q))):
                continue
            assert any(norm_value(M,p,q,p2,q2,Q(t)) for t in range(-4,5))
            norms += 1
            for x,y in permutations(Y,2):
                if norm(sub(x,p)) != norm(sub(y,q)):
                    continue
                if norm(sub(x,p2)) != norm(sub(y,q2)):
                    continue
                e = sub(p2,p)
                t = dot(x,e)/norm(e)
                assert not norm_value(M,p,q,p2,q2,t)
                equal += 1
        counts.append((norms,equal))
    # Reflection supplies the excluded identically vanishing case.
    p,p2=ell[0],ell[2]
    f=lambda s:(s[0],-s[1])
    assert all(not norm_value((1,4,0,0,-4),p,f(p),p2,f(p2),Q(t))
               for t in range(-4,5))
    print("Conic norm tests (nonzero polynomials, incident pairs):", counts)
    print("Unpruned reflection degeneracy reproduced: yes")

def radial_order():
    # 0 inside, 1 outside, 2 excluded on one side of an ordered strip.
    # Recover the necessary steep-degree budget just from the inversions.
    trials = 0
    for word in product(range(3), repeat=10):
        need = word.count(2)
        outs, ins = 0, word.count(0)
        for item in word:
            if item == 1:
                outs += 1
                need = max(need, ins)
            if item == 0:
                ins -= 1
                need = max(need, outs)
        if 1 in word and 0 in word:
            i, j = word.index(1), len(word)-1-word[::-1].index(0)
            assert j-i+1 <= 3*need+2
            if i <= j:
                assert word[i:j+1].count(2) <= need
        size = max(1, need)
        mixed = sum({0,1} <= set(word[i:i+size])
                    for i in range(0, len(word), size))
        assert mixed <= 6
        trials += 1
    print("Radial inversion and mixed-block tests:", trials)


def rotations():
    mats = {(Q(a*a-b*b,a*a+b*b), Q(2*a*b,a*a+b*b))
            for a,b in product(range(-6,7), repeat=2) if a or b}
    count = 0
    for x,y in product(range(-3,4), repeat=2):
        if not (x or y):
            continue
        images = {(x-c*x+s*y,y-s*x-c*y) for c,s in mats}
        assert len(images) == len(mats)
        count += 1
    print("Rotation displacements:", len(mats), "matrices on", count, "vectors")


def shallow():
    tests = 0
    # Convex baselines with height perturbations; support slopes 2i.
    # Strict support is y[j] > y[i] + 2*i*(j-i).
    for n in (7, 8):
        for delta in product((0, 1, 5), repeat=n):
            y = [i*i + h for i,h in enumerate(delta)]
            bad = [set() for i in range(n)]
            for i,j in combinations(range(n),2):
                if not 2*i*(j-i) < y[j]-y[i] < 2*j*(j-i):
                    bad[i].add(j)
                    bad[j].add(i)
            g = 2*max(map(len,bad))+2
            long = Counter()
            for i,j in combinations(range(n),2):
                if j-i >= g:
                    assert 2*i*(j-i) < y[j]-y[i] < 2*j*(j-i)
                    long[j-i,y[j]-y[i]] += 1
            assert max(long.values(), default=0) <= g
            tests += 1
    print("Shallow-support orders:", tests)


def projection():
    slopes = [(Q(1-t*t,1+t*t),Q(2*t,1+t*t),t)
              for t in range(-5,6)]
    checked = 0
    for a,b,t in slopes:
        for x,y,c,d in product(range(-2,3),repeat=4):
            # v=(a+ib)w+(c+id), s=v+w, h=-i(v-w).
            u,z = a*x-b*y+c,b*x+a*y+d
            assert (z-y)-t*(u+x) == d-t*c
            assert (x-u)-t*(z+y) == -c-t*d
            checked += 1
    print("Real-slope projection identities:", checked)


def curvature():
    tested = 0
    for a,b,c,d in product(range(1,8),repeat=4):
        alpha=Q(a*b,c*d)
        beta=Q(c*c+d*d-a*a-b*b,2*c*d)
        assert (not beta and alpha==1) == (sorted((a,b)) == sorted((c,d)))
        for x in map(lambda i: Q(i,4),range(-4,5)):
            y=alpha*x+beta
            assert x*(1-y*y)-alpha*(1-x*x)*y == (
                -alpha*beta*x*x+(1-alpha*alpha-beta*beta)*x-alpha*beta)
            tested += 1
    print("Angular branch identities:", tested)


def supports():
    # Squared form of K^2 lambda^t <= B^2 q^6/(sqrt B q)^t.
    tests=0
    for B,q,r,m in product(range(1,11),range(1,6),range(1,17),range(1,17)):
        if r>m:
            continue
        lam=Q(r,m)
        K2=min(B**2*q**6, B*q**4/lam**2)
        for twot in (0,2,3,4):
            assert K2**4 * lam**(2*twot) * (B*q*q)**twot <= (B*B*q**6)**4
            tests += 1
    print("Dual support / owner-fraction tests:", tests)



def exponents():
    # Exponents in B,q,n after K_0^2 lambda^t.
    def bound(t,x,y,z):
        return 2-t/2+x,6-t+y,z
    assert bound(Q(1),1,1,-1) == (Q(5,2),6,-1)
    assert bound(Q(3,2),Q(1,2),Q(1,2),-Q(1,2)) == (Q(7,4),5,-Q(1,2))
    assert bound(Q(0),0,2,-Q(1,2)) == (2,8,-Q(1,2))
    assert bound(Q(1),0,Q(5,6),Q(3,8)-Q(5,6)) == (Q(3,2),Q(35,6),-Q(11,24))
    assert Q(35,6) < 8*Q(3,4)
    assert -Q(11,24) < -Q(1,2)*Q(3,4)
    print("Four rectangular upper exponents: checked")


if __name__ == "__main__":
    ledger()
    sweep()
    packing()
    conic_tests()
    radial_order()
    shallow()
    rotations()
    projection()
    curvature()
    supports()
    exponents()
