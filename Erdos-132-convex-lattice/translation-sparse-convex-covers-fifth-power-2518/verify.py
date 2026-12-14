"""Rational checks of the proof; Python 3.9+ with assertions enabled."""
from fractions import Fraction as F
from itertools import combinations, product
from collections import Counter

def exponents():
    b = F(2,5)
    k = F(1,5)
    H = F(39,50)
    goal = F(14,5)
    eps = F(1,52500)
    loss = 5*eps/(1-F(19,21))
    assert loss == F(1,1000)
    assert F(10,21)/(1-F(19,21)) == 5
    assert 5-F(21,2)*b == 2-3*b
    assert 2*(F(6,5)+loss) < goal
    # First and last terms for rotations, short-match charges.
    assert max(3+k, F(7,2)+k/2, 2+2*H) == 2*goal-2
    assert 1+1+F(14,3)+1+F(4,3) == 9
    assert max(2+2*k, 3+k-b, 2+2*b) == goal
    assert 6+6+8+6 < 64
    def circular(g):
        u = max(2-3*g, 1-g)
        v = max(1, k+u, F(11,15)+F(2,3)*u)
        return g+1+v, g+F(6,5)+u, g+F(11,15)+F(v,3)+2*(1+u)/3
    bounds = tuple(max(a,b) for a,b in zip(circular(b),circular(H)))
    assert bounds == (F(139,50), F(12,5), F(124,45))
    assert max(bounds)+loss == F(2781,1000)<goal
    for i in range(400,781):
        assert all(a<=p for a,p in zip(circular(F(i,1000)),bounds))
    print('circular exponents before loss:',*(str(x) for x in bounds))
    print('power slack after loss:',goal-max(bounds)-loss)

def norm(x):
    return sum(i*i for i in x)

def sub(x,y):
    return tuple(a-b for a,b in zip(x,y))

def dist(x,y):
    return norm(sub(x,y))

def reflected():
    # All four relative reflection words. A fifth anchor on the right
    # interrupts the middle edge; matching pins are on translated lines.
    examples = [
        ((-2,1,1,-4), (2,1,-1,-4)),
        ((-4,4,3,-1), (4,4,3,1)),
        ((-4,-3,-3,-4), (-4,3,3,-4)),
        ((-4,-1,1,1), (-4,1,1,-1)),
    ]
    def affine(x,y):
        return 99*x+20*y, 99*y-20*x
    def checkcap(v):
        slopes = []
        for a,b in zip(v,v[1:]):
            dx,dy = sub(b,a)
            assert dx>abs(dy)
            slopes.append(F(dy,dx))
        assert all(i>j for i,j in zip(slopes,slopes[1:]))
    def profiles(X,p):
        l = [dist(v,p) for v in X]
        assert all(i<j for i,j in zip(l,l[1:]))
        return list(zip(l,l[1:]))
    cases = Counter()
    for ys,zs in examples:
        U = [affine(100*i,h) for i,h in enumerate(ys)]
        V = [affine(1000+100*i,h) for i,h in enumerate(zs)]
        V.insert(2,affine(1150,F(zs[1]+zs[2],2)+F(1,10)))
        checkcap(U)
        checkcap(V)
        for t in range(-4000,-1999,100):
            x,y = affine(t,0),affine(t+1000,0)
            assert min(x[1],y[1])>max(v[1] for v in U+V)
            left = profiles(U,x)
            right = profiles(V,y)
            pairs = [(i,j) for i,a in enumerate(left) for j,b in enumerate(right)
                     if a==b and dist(U[i],U[i+1])!=dist(V[j],V[j+1])]
            assert pairs == [(0,0),(2,3)]
        which = [i for i in range(2) if dist(U[i],U[2])==dist(V[i],V[3])]
        assert len(which)==1
        a = which[0]
        assert [j for j in range(1,len(V)-1)
                if dist(U[a],U[2])==dist(V[a],V[j])] == [3]
        cases[a]+=1
    print('reflected skip tests A,B:',cases[0],cases[1])

def duality():
    # Work in an orthonormal eigenframe of the quadratic part.
    def evaluate(Q,x):
        d,w,q = Q
        return q+sum(h*u*u+2*t*u for h,t,u in zip(d,w,x))
    def dual(Q,lam):
        d,w,q = Q
        J = [1-lam*z for z in d]
        assert min(J)>0
        return tuple(u/j for u,j in zip(d,J)),tuple(u/j for u,j in zip(w,J)),\
            q+lam*sum(u*u/j for u,j in zip(w,J))
    count = Counter()
    axis = [F(1,2),F(2,3),F(1),F(4,3),F(3,2)]
    for L in product(axis,repeat=2):
        if L[0]==L[1]:
            continue
        d = tuple(1-u*u for u in L)
        for w in product([-1,0,1],repeat=2):
            for a in [(-1,2),(0,0),(3,-2)]:
                b = tuple((x+y)/l for x,y,l in zip(a,w,L))
                c = norm(a)-norm(b)
                Q = d,w,c
                det = d[0]*d[1]*c - d[0]*w[1]**2 - d[1]*w[0]**2
                if not det:
                    continue
                sign = (d[0]*d[1]>0)-(d[0]*d[1]<0)
                R = dual(Q,1)
                assert dual(R,-1)==Q and evaluate(R,a)==0
                v = tuple(h/(1+l) for h,l in zip(w,L))
                for z in product(range(-1,2),repeat=2):
                    assert evaluate(R,z)==evaluate(Q,tuple((x+y)/l
                                    for x,y,l in zip(z,v,L)))
                    assert evaluate(Q,z)==dist(z,a)-dist(tuple(x*l
                                    for x,l in zip(z,L)),b)
                count[sign]+=1
    assert all(count[j]>0 for j in [-1,0,1])
    print('duals: hyperbolic, parabolic, elliptic:',*(count[j] for j in [-1,0,1]))

def delete():
    # All directed repetitions for all nonempty subsets of the 3 by 3 grid.
    # Construct the support basis directly rather than using all W.
    grid = list(product(range(3),repeat=2))
    touched = Counter()
    for mask in range(1,1<<len(grid)):
        S = [p for i,p in enumerate(grid) if mask>>i&1]
        n = len(S)
        pairs = {}
        for i,j in product(range(n),repeat=2):
            if i!=j:
                pairs.setdefault(sub(S[i],S[j]),[]).append((i,j))
        piv = {}
        holes = set()
        for v in pairs.values():
            for (i,j),(u,l) in combinations(v,2):
                r = [F(0)]*n
                r[i]+=1
                r[j]-=1
                r[u]-=1
                r[l]+=1
                supp = {a for a,b in enumerate(r) if b}
                assert supp=={i,j,u,l} and len(supp) in (3,4)
                touched[len(supp)]+=1
                for h in range(n):
                    if not r[h]:
                        continue
                    if h not in piv:
                        piv[h]=[x/r[h] for x in r]
                        holes |= supp
                        break
                    r=[x-r[h]*y for x,y in zip(r,piv[h])]
        assert len(holes)<=4*len(piv)
        assert all(sum(i not in holes and j not in holes
                   for i,j in pairs[v])<=1 for v in pairs)
    print('deletion supports (3,4):',touched[3],touched[4])

exponents()
reflected()
duality()
delete()
