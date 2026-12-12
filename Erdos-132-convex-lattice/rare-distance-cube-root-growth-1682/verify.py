"""Finite exact diagnostics; the mathematical argument is in the accompanying notes."""
from collections import Counter, defaultdict
from fractions import Fraction as Q
from itertools import combinations, product
from random import Random


if not __debug__:
    raise RuntimeError("Use python3 without -O")


def plus(x,y):
    return x[0]+y[0],x[1]+y[1]


def minus(x,y):
    return x[0]-y[0],x[1]-y[1]


def times(x,y):
    return x[0]*y[0]-x[1]*y[1],x[0]*y[1]+x[1]*y[0]


def norm(x):
    return x[0]*x[0]+x[1]*x[1]


def inv(x):
    return x[0]/norm(x), -x[1]/norm(x)


def unit(t):
    return Q(1-t*t,1+t*t),Q(2*t,1+t*t)


def classes():
    zero=(Q(0),Q(0))
    second=(Q(9),Q(2))
    orbit=[unit(t) for t in range(-7,7)]
    short=[(2*x,2*y) for x,y in orbit[:9]]
    P=orbit+[plus(x,second) for x in orbit]+short+[zero]
    m=len(P)
    # Only the two 14-site circles exceed t.  The 9-site one is retained.
    # Any other circle has at most 2*3+1 sites.
    t=12
    P_v={zero:set(orbit),second:set(P[14:28])}
    beta=[(-x[0],-x[1]) for x in orbit+orbit[:3]]
    r=len(beta)
    assert t*t>4*r
    def pre(i,w):
        return plus(P[i],times(beta[i],w))
    def h(i,z):
        return times(inv(beta[i]),minus(z,P[i]))
    ws=set()
    for i,j in combinations(range(r),2):
        u=minus(beta[i],beta[j])
        if norm(u):
            w=times(minus(P[j],P[i]),inv(u))
            assert pre(i,w)==pre(j,w)
            ws.add(w)
    groups={}
    for w in ws:
        C=defaultdict(list)
        for i in range(r):
            C[pre(i,w)].append(i)
        groups[w]=C
    w0=(1,0)
    special=groups[w0]
    assert len(special[zero])==14 and len(special[second])==3
    assert len(special[zero])**2>4*r>=len(special[second])**2
    D=[{h(i,z) for z in P} for i in range(r)]
    assert all(w0 in D[i] for i in special[zero])
    total=deleted=0
    for w,C in groups.items():
        for v,I in C.items():
            if len(I)**2>4*r:
                total+=len(I)
                for i in I:
                    D[i].difference_update(h(i,z) for z in P_v.get(v,()))
                    deleted+=w in D[i]
                    D[i].discard(w)
    assert deleted==14 and total<=2*r
    assert all(len(D[i])==m for i in special[second])
    assert all(len(D[i])==m-15 for i in special[zero])
    checks=largest=0
    for x in set.union(*D):
        for w,C in groups.items():
            for v,I in C.items():
                J=[i for i in I if x in D[i]]
                assert len(J)<=t
                if len(I)**2>4*r and J:
                    inputs={pre(i,x) for i in J}
                    assert x!=w and len(inputs)==len(J)
                    assert not inputs.intersection(P_v.get(v,()))
                    assert all(norm(minus(y,v))==norm(minus(x,w)) for y in inputs)
                    largest=max(largest,len(J))
                    checks+=1
    assert largest>1
    print("Frozen class inputs / large memberships / exact center deletions:",
          len(ws),total,deleted)
    print("Surviving large-class pin tests / largest restricted class:",checks,largest)
    return pin(D,m)


def pin(D,m):
    r=len(D)
    deg=Counter(x for d in D for x in d)
    if not deg:
        return 0,0,0
    assert all(len(d)<=m for d in D)
    mass=sum(deg.values())
    c=Q(mass,r*m)
    eta=max(Q(1),Q(len(deg),m))
    co=Counter((x,y) for d in D for x in d for y in d)
    overlaps=[len(a&b) for a in D for b in D]
    assert sum(deg.values())==mass
    assert sum(v*v for v in deg.values())==sum(overlaps)
    assert sum(v*v for v in co.values())==sum(u*u for u in overlaps)
    assert sum(co.values())**2<=len(co)*sum(u*u for u in overlaps)
    U=defaultdict(set)
    for x,f in deg.items():
        if f<c*r/(2*eta):
            continue
        nu=1
        while f*2*nu<=r:
            nu*=2
        assert f*nu<=r<2*f*nu and nu<=2*eta/c
        U[nu].add(x)
    p={v:Q(sum(deg[x] for x in T),r*m) for v,T in U.items()}
    assert sum(p.values())>=c/2
    best=max(p,key=lambda v:p[v]**5/v)
    # 1/(1-2^(-1/5)) < 8, so sum (nu/eta)^(1/5) < 8*(2/c)^(1/5).
    assert 2*7**5>8**5
    assert p[best]**5*eta>=c**6*best/(2*16**5)
    count=0
    for nu,T in U.items():
        a=p[nu]
        assert a*nu*m<=len(T)<2*a*nu*m
        A=[d&T for d in D]
        assert sum(map(len,A))==a*r*m
        I={x:[i for i in range(r) if x in A[i]] for x in T}
        S={x:sum(len(A[i]) for i in I[x]) for x in T}
        assert sum(S.values())>=a*a*r*m*m
        G={x for x in T if 2*S[x]>=a*deg[x]*m}
        assert len(G)>=a*a*nu*m/2
        W={x:set.union(*(A[i] for i in I[x])) for x in T}
        assert sum(map(len,W.values()))==sum(x in T and y in T for x,y in co)
        x=min(G,key=lambda x:len(W[x]))
        assert len(W[x])*a*a*nu*m<=2*sum(map(len,W.values()))
        selected=[A[i] for i in I[x]]
        assert set.union(*selected)==W[x]
        assert sum(map(len,selected))>=a*len(selected)*m/2
        # Give each selected set an injective encoding into [0,m).
        # The Cauchy lower bound applies to any such encoding.
        rows=[Counter(z for H in selected for z,y in enumerate(sorted(H))
                      if y in K) for K in selected]
        total=sum(sum(row.values()) for row in rows)
        square=sum(sum(v*v for v in row.values()) for row in rows)
        assert total==sum(len(H&K) for H in selected for K in selected)
        assert total*len(W[x])>=S[x]**2
        assert square*m*len(selected)*len(W[x])**2>=S[x]**4
        count+=1
    return 1,count,len(U)>1


def sample():
    total=list(classes())
    alphabet=range(4)
    possible=[set(H) for a in range(3) for H in combinations(alphabet,a)]
    def add(D,m):
        for j,v in enumerate(pin(D,m)):
            total[j]+=v
    for D in product(possible,repeat=3):
        add(D,2)
    rng=Random(1027271)
    for r,m in [(7,5),(16,11),(31,19),(47,23)]:
        for rep in range(16):
            # Shared core, columns of falling popularity, private outliers.
            D=[]
            for i in range(r):
                a=set(rng.sample(range(m),rng.randint(1,m//2)))
                a.update(rng.sample(range(m,3*m),rng.randint(0,m//4)))
                if i<r//4:
                    a.update(range(3*m,3*m+m//8))
                if i%2:
                    a.add(4*m+i)
                if rep%7==0 and i%3==0:
                    a.clear()
                D.append(a)
            add(D,m)
    assert total[2]>0 and total[1]>total[0]
    print("Nonempty incidence families / exact pin layers / multilayer families:",*total)


def powers():
    a=Q(1,3)
    h=Q(1,15)
    assert 3*h-Q(1,4)==-Q(1,20)
    assert h<Q(1,12) and a/4==Q(1,12)
    assert a+Q(5,12)-1==-Q(1,4)
    # t0=n^(7/12)/sqrt(q), t=t0/L. Shell Cauchy then paired moment.
    assert a-Q(1,3)==a/2-Q(1,6)==0
    assert a*Q(5,4)-Q(5,12)==0
    assert Q(1,2)-Q(3,4)*2==-1
    assert a*Q(3,4)+h/2-Q(1,3)==-Q(1,20)
    assert Q(3,4)*2+Q(1,2)+4==6
    # Exponents of X,q,n,L. The common factor is sqrt(X) q L.
    common=(Q(1,2),1,0,1)
    B=(1,-4,0,0)
    m=(0,-1,1,0)
    t=(0,-Q(1,2),Q(7,12),-1)
    invr=(1,0,-1,0)
    def mul(*rows):
        return tuple(sum(v) for v in zip(*rows))
    def power(row,x):
        return tuple(x*z for z in row)
    rows=[mul(common,B,invr),
          mul(common,power(mul(B,invr),Q(1,2))),
          mul(common,power(mul(t,invr),2)),
          mul(common,power(m,Q(1,6)),power(t,Q(1,2)),invr)]
    assert rows==[(Q(5,2),-3,-1,1),(Q(3,2),-1,-Q(1,2),1),
                  (Q(5,2),0,-Q(5,6),-1),(Q(3,2),Q(7,12),-Q(13,24),Q(1,2))]
    net=[x*a+max(y,0)*h+z for x,y,z,l in rows]
    assert net==[-Q(1,6),0,0,-Q(1,360)]
    # B=H^2/d, q <= C (d H)^1/2 /D, d <= C H.
    assert -1+Q(10,3)/2==Q(2,3)
    assert 2+Q(10,3)/2+Q(2,3)==Q(13,3)
    assert Q(13,10)*Q(10,3)==Q(13,3)
    assert Q(1,5)*Q(10,3)==Q(2,3)
    for v,u,b in [(Q(1,12),Q(5,4),Q(0)),(Q(1,10),Q(13,10),Q(1,5))]:
        assert (u-1)*a==v
        assert (u+b)/(u-1)==5
    assert h*Q(5,4)-Q(1,12)==0
    assert h*Q(13,10)-Q(1,10)==-Q(1,75)
    print("Second concentration powers: 0 (log exponent -1), -1/20 (log exponent 6)")
    print("Pinned frame powers:",", ".join(map(str,net)))
    print("Pinned frame log exponents:",", ".join(str(row[3]) for row in rows))
    print("Second frame term uses X^(3/2)*L/(q*sqrt(n))=o(1)")
    print("Short prefix exponent 1/15; global 1/3 with denominator log^5")


if __name__=="__main__":
    sample()
    powers()
