"""Exact finite diagnostics for the shape, circle, double-pin and power calculations.
No numeric approximation or external packages. Not a formal proof.
"""
from collections import Counter, defaultdict
from fractions import Fraction as Q
from itertools import combinations, product
from math import gcd
from random import Random

if not __debug__:
    raise RuntimeError('Use python3 without -O')


def add(p,q):
    return p[0]+q[0],p[1]+q[1]


def sub(p,q):
    return p[0]-q[0],p[1]-q[1]


def dot(p,q):
    return p[0]*q[0]+p[1]*q[1]


def norm(p):
    return dot(p,p)


def gram(U):
    u,v=U
    return norm(u),dot(u,v),norm(v)


def det(g):
    a,b,c=g
    return a*c-b*b


def f(g):
    # Coefficients of 4 det(G) F_G in order x^2,xy,y^2,x,y,1.
    a,b,c=g
    return c,-2*b,a,-2*c*(a-b),-2*a*(c-b),a*c*(a+c-2*b)


def value(C,x,y):
    return sum(u*v for u,v in zip(C,(x*x,x*y,y*y,x,y,1)))


def normal(C):
    d=gcd(*C)
    assert d
    if next(c for c in C if c)<0:
        d=-d
    return tuple(c//d for c in C)


def comparison(g,h):
    return normal(tuple(x*det(g)-y*det(h) for x,y in zip(f(h),f(g))))


def polynomial(i,U,h):
    C=comparison(gram(U),h)
    u,v=U
    def at(x,y):
        z=sub((x,y),i)
        return value(C,norm(u)-2*dot(z,u),norm(v)-2*dot(z,v))
    F=at(0,0)
    A=(at(1,0)+at(-1,0))//2-F
    C2=(at(0,1)+at(0,-1))//2-F
    D=at(1,0)-A-F
    E=at(0,1)-C2-F
    B=at(1,1)-A-C2-D-E-F
    return normal((A,B,C2,D,E,F))


def kind(C):
    A,B,F,U,V,W=C
    discr=8*A*F*W+2*B*U*V-2*A*V*V-2*F*U*U-2*W*B*B
    if not discr:
        return 'degenerate'
    return 'circle' if A==F and not B else 'remaining'


def circum(i,U):
    u,v=U
    d=2*(u[0]*v[1]-v[0]*u[1])
    return add(i,(Q(norm(u)*v[1]-norm(v)*u[1],d),
                  Q(norm(v)*u[0]-norm(u)*v[0],d)))


def shapes():
    T=list(product(range(-2,3),repeat=2))
    E=[(u,v) for u,v in product(T,repeat=2) if det(gram((u,v)))>0]
    G=sorted(set(map(gram,E)))
    for g in G:
        assert len({comparison(g,h) for h in G if h!=g})==len(G)-1
    print('Distinct Gram shapes / ordered nonproportional comparisons:',
          len(G),len(G)*(len(G)-1))
    P=list(product(range(8),repeat=2))
    m=len(P)
    rng=Random(18653)
    triples={}
    groups=defaultdict(list)
    records={}
    for j,i in enumerate(P):
        if j<16:
            U=((1,0),(0,1 if j%2 else -1))
        elif j<32:
            U=((2,1),(-3,2))
        elif j<44:
            U=((2,0),(0,2))
        else:
            U=rng.choice(E)
        triples[i]=U
        groups[gram(U)].append(i)
        pins=[i,add(i,U[0]),add(i,U[1])]
        row={}
        for z in P:
            R=tuple(norm(sub(z,x)) for x in pins)
            assert R not in row
            row[R]=z
            assert value(f(gram(U)),R[1]-R[0],R[2]-R[0])==4*det(gram(U))*R[0]
        records[i]=row
    light=heavy=circles=0
    actual=Counter()
    for g,h in product(groups,repeat=2):
        if g==h:
            continue
        C=Counter()
        for i in groups[g]:
            p=polynomial(i,triples[i],h)
            if kind(p)=='remaining':
                C[p]+=1
            for j in groups[h]:
                rev=polynomial(j,triples[j],g)
                assert kind(p)==kind(rev)
                for record in records[i].keys()&records[j].keys():
                    z=records[i][record]
                    assert value(p,*z)==0
                    actual[kind(p)]+=1
                    if kind(p)=='circle':
                        a,b,c,d,e,k=p
                        assert (Q(-d,2*a),Q(-e,2*c))==circum(i,triples[i])
                        circles+=1
                    elif kind(p)=='remaining':
                        if min(len(groups[g]),len(groups[h]))**2<=m:
                            light+=1
                        else:
                            heavy+=1
        if C:
            assert max(C.values())<=8
            incidence(P,C)
    for i in P:
        D={}
        for h,owners in groups.items():
            if h==gram(triples[i]) or len(owners)**2>m:
                continue
            p=polynomial(i,triples[i],h)
            if kind(p)=='remaining':
                assert p not in D
                D[p]=len(owners)
        if D:
            incidence(P,D)
    assert min(circles,heavy,light)>0
    print('Common records, light noncircular / large-large noncircular / circular:',
          light,heavy,circles)


def incidence(P,D):
    sets={c:{z for z in P if value(c,*z)==0} for c in D}
    for C,E in combinations(sets.values(),2):
        assert len(C&E)<=4
    S=sum(len(sets[c])*D[c] for c in D)
    W=sum(D.values())
    assert S*S<=len(P)*(max(D.values())*S+4*W*W)


def circles():
    P=list(product(range(-5,6),repeat=2))
    radii=sorted({norm(p) for p in P if norm(p)})
    weights={p:1+((p[0]+1)*(p[1]+3))%13 for p in P[::3]}
    b=[len(radii)*sum(a>=j for a in weights.values()) for j in range(1,14)]
    assert sum(b)==sum(weights.values())*len(radii)
    hits={c:sum(norm(sub(x,c)) in radii for x in P) for c in weights}
    direct=sum(weights[c]*hits[c] for c in hits)
    layer=sum(hits[c] for j in range(1,14) for c in hits if weights[c]>=j)
    assert direct==layer
    # Certify fractional powers by an upper rational interval endpoint.
    for u,v in [(2,3),(9,11)]:
        N=10**8
        upper=0
        for x in b:
            A=x**u*N**v
            lo=0
            hi=N*x
            while hi-lo>1:
                mid=(lo+hi)//2
                if mid**v>=A:
                    hi=mid
                else:
                    lo=mid
            assert lo**v<A<=hi**v
            upper+=hi
        assert upper**v<=N**v*13**(v-u)*sum(b)**u
    print('Distinct centers / radii / weight layers / incidence sum:',
          len(weights),len(radii),len(b),layer)


def one_pin(D,m,d,E):
    a=len(D)
    deg=Counter(x for H in D for x in H)
    assert len(deg)<=m*E and sum(deg.values())>=d*a*m
    cells=defaultdict(set)
    for x,j in deg.items():
        if j<d*a/(2*E):
            continue
        v=1
        while j*2*v<=a:
            v*=2
        assert a<2*v*j<=2*a
        cells[v].add(x)
    p={v:Q(sum(deg[x] for x in T),a*m) for v,T in cells.items()}
    assert sum(p.values())>=d/2
    nu=max(p,key=lambda v:p[v]**10/v)
    U=cells[nu]
    f=p[nu]
    u=Q(nu)*d/E
    # Geometric coefficient sum <=16*2^(1/10).
    assert 2*15**10>16**10
    assert f**10>=d**10*u/(2*32**10)
    assert f*nu*m<=len(U)<2*f*nu*m and u<=2
    A=[H&U for H in D]
    W={x:set.union(*(H for H in A if x in H)) for x in U}
    S={x:sum(len(H) for H in A if x in H) for x in U}
    assert sum(S.values())>=f*f*a*m*m
    good={x for x in U if 2*S[x]>=f*deg[x]*m}
    assert len(good)>=f*f*nu*m/2
    x=min(good,key=lambda y:(len(W[y]),y))
    assert len(W[x])*f*f*nu*m<=2*sum(map(len,W.values()))
    selected=[H for H in A if x in H]
    assert len(selected)*2*nu>=a
    assert sum(map(len,selected))>=len(selected)*f*m/2
    assert set.union(*selected)==W[x]
    return selected,f/2,max(Q(1),Q(len(W[x]),m)),x


def pins():
    rng=Random(26813)
    runs=lost=same=0
    for r,m in [(9,17),(32,47),(64,89)]:
        for h in range(30):
            D=[]
            for i in range(r):
                H={0}
                H.update(rng.sample(range(1,m),rng.randint(1,m//3)))
                H.update(rng.sample(range(m,3*m),m//5))
                if h%3==1 and i%3==0:
                    H.update(range(3*m,3*m+m//7))
                D.append(H)
            d=Q(sum(map(len,D)),r*m)
            E=max(Q(1),Q(len(set.union(*D)),m))
            S,e,V,x=one_pin(D,m,d,E)
            A,f,T,y=one_pin(S,m,e,V)
            assert all(y in H for H in A)
            same+=x==y
            lost+=any(x not in H for H in A)
            counts=[Counter(j for H in A for j,v in enumerate(sorted(H)) if v in K)
                    for K in A]
            square=sum(v*v for row in counts for v in row.values())
            assert square*T*T>=f**4*len(A)**3*m
            runs+=1
    print('Two-pin trials / coincident pins / first pin later deleted:',runs,same,lost)


def ledger():
    a=Q(4,11)
    eps=Q(1,5000)
    rows=[(750,600,210),(600,540,150),(540,510,140),(510,499,125)]
    results=[]
    for R,G,S in rows:
        rho,gamma,sigma=(Q(x,1000) for x in (R,G,S))
        assert 2*sigma<rho and sigma<Q(1,4)
        # The normalized union has size m*eta, eta/r <= Xs/n.
        v=[a+sigma-gamma,
           (rho-2*sigma)+Q(3,2)*(a+sigma)+2*(1-gamma)-2,
           2*(rho-2*sigma)+4*(a+sigma)+9*(1-gamma)-7+22*eps,
           rho-2*sigma+a+sigma-1]
        assert all(x<0 for x in v)
        results.append([x*110000 for x in v])
    assert results==[[-2900,-1050,-48516,-10600],[-2900,-1050,-22116,-20500],
                     [-700,-500,-5616,-26000],[-1140,-555,-1326,-27650]]
    print('Concentration table (times 110000):',[[int(x) for x in u] for u in results])
    for z in (Q(1,2),Q(1),Q(2)):
        assert z+(1+z)/2-(5+Q(3,2)*(1+z))/10==(27*z-3)/20>0
        assert 1+z-Q(5,10)==z+Q(1,2)>0
        assert z+((1+3*z)/2-z)/2==(1+5*z)/4
    # B^(11/8) q^(21/4) <= (H^2/d)^(11/8) (sqrt(dH)/D)^(21/4)
    d=Q(21-11,8)
    H=Q(22+21,8)+d
    assert d==Q(5,4) and H==Q(53,8)
    assert H-Q(21,4)==Q(11,8)
    assert (H+Q(7,4))/Q(11,8)==Q(67,11)
    assert Q(11,8)*a==Q(1,2)
    powers=[a*Q(5,2)-1,a*Q(9,4)-1,a*Q(11,4)+2*gamma-2,a*Q(3,2)-Q(7,12)]
    assert powers==[-Q(1,11),-Q(2,11),-Q(1,500),-Q(5,132)]
    print('Strict frame powers:',', '.join(map(str,powers)))
    print('Critical ratio uses J^(11/8) L^(67/8)/sqrt(n); global denominator L^(67/11).')


if __name__=='__main__':
    shapes()
    circles()
    pins()
    ledger()
