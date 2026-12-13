"""Independent audit for 2291: diagonal sums, not the author's jump filter."""
from itertools import combinations,combinations_with_replacement,product
from collections import Counter

def edge(x,y):
    return tuple(sorted([x,y]))

def forest(t,s,extra,parity):
    # Path 0,...,t.  Branches occur between their extreme siblings.
    # Vertex t+1 is the star center, the remaining numbers its leaves and extras.
    D={edge(k,k+1) for k in range(t)}
    order=[[],[]]
    for k in range(t+1):
        order[k%2].append(k)
        for r,v in enumerate(extra):
            if v==k+1 and v<t:
                L=t+2+s+r
                D.add(edge(v,L))
                order[k%2].append(L)
    star=[t+2+k for k in range(s)]+[t+2+s+r for r,v in enumerate(extra) if v==t]
    # Any extra star leaf may be the far extreme; keep the two base extremes.
    star=star[:1]+star[2:]+star[1:2]
    D|={edge(t+1,v) for v in star}
    seq=order[parity]+star+order[1-parity]+[t+1]
    n=len(seq)
    assert sorted(seq)==list(range(n)) and len(D)==n-2
    pos={v:k for k,v in enumerate(seq)}
    def opp(x,y):
        if len(set(x+y))<4:return None
        a,b,c,d=sorted(x+y,key=pos.get)
        diag={edge(a,c),edge(b,d)}
        return None if x in diag else diag
    assert all(not opp(x,y) for x,y in combinations(D,2))
    marks={x for x in combinations(range(n),2) if x not in D and
           all(not opp(x,y) or opp(x,y)<=D for y in D)}
    assert len(marks)==t+2,(t,s,extra,parity,marks)
    legs={x for x in marks if len(set(x)&set([t+1]+star))==1}
    assert len(legs)==4
    retained=[v for v in seq if v<t+2+s]
    sides={edge(x,y) for x,y in zip(retained,retained[1:]+retained[:1])}
    assert not sides&(D|marks)
    gaps=set()
    for x in sides:
        if not any(edge(x[0],w) in D and edge(x[1],w) in D for w in seq):
            gaps.add(x)
    assert len(gaps)==4
    anchors={0,1,t-1,t,t+1}
    rows=[]
    for f in (t+2,t+3)[:s]:
        six=[v for v in seq if v in anchors|{f}]
        assert len(six)==6
        assert {x for x in D if set(x)<=set(six)}=={edge(0,1),edge(t-1,t),edge(f,t+1)}
        for direction in (six,six[::-1]):
            for k in range(6):
                B,P,K,F,Q,O=direction[k:]+direction[:k]
                assert {edge(B,F),edge(P,Q),edge(K,O)}<=D
                supports={edge(B,P),edge(F,Q),edge(P,K)}
                if not supports<=gaps:continue
                ban={edge(B,Q),edge(P,F)}
                assert ban<=legs
                bad={v for v in seq if v not in six and
                     any(edge(v,w) in D for w in six)}
                assert len(bad)<=2+len(extra)+(s-1)
                rows.append((supports,ban,10-len(bad)))
    assert len(rows)==(4 if s==1 else 2)
    return n,gaps,rows,legs

words=before=after=0
aux=Counter()
survivors=Counter()
for t in range(4,17):
    for s in [1,2]:
        for u in range(19-t-2-s+1):
            if u+s>3:
                assert (t+2)+(19-t-2-s-u)+4<20
                continue
            for extras in combinations_with_replacement(range(1,t+s-1),u):
                for par in range(2):
                    n,gaps,rows,legs=forest(t,s,extras,par)
                    words+=1
                    aux.update(z for _,_,z in rows)
                    for j in range(5):
                        for chosen in combinations(gaps,j):
                            hit=set().union(*(r for J,r,z in rows if J<=set(chosen)))
                            for loss in range(3):
                                for miss in combinations(legs,loss):
                                    # Solve rich condition directly for the combined
                                    # cost of unsupported isolates and absent turns.
                                    budget=j+19-n+t+2-loss-20
                                    assert budget<=2
                                    for i in range(min(budget,19-n-j)+1):
                                        for absent in range(min(t-2,budget-i)+1):
                                            before+=1
                                            if not hit<=set(miss):continue
                                            assert i==u==absent==loss==budget==0
                                            assert j==s+1
                                            if s==2:assert sum(t+1 in z for z in chosen)==1
                                            after+=1;survivors[s]+=1
print("diameter-word placements",words)
print("eligible auxiliary counts by 6-letter reading",sorted(aux.items()))
print("rich masks",before,"surviving",after,"by retained star size",sorted(survivors.items()))

def known_routes(abc):
    routes=[]
    for i in range(3):
        x,y,z=abc[i:]+abc[:i]
        if x<6 and y<6 and (not i or z==6):
            routes.append("two")
        if x==y==6 and z<6:
            routes.append("one")
    if min(abc)==6:
        routes.append("circle")
    assert len(routes)==1
    return routes[0]
print("six-known readings",sorted(Counter(known_routes(x) for x in product(range(7),repeat=3)).items()))

# Exact chart spot checks. Independent formal square roots are represented
# by squarefree bitmasks in a commutative rational algebra e_j^2=R[j].
# They need never be ordered or divided. Identities here are diagnostics,
# not a replacement for the analytic proof or interval search.
from fractions import Fraction as F
R=[]
class M(dict):
    def __init__(self,a):
        super().__init__({k:v for k,v in a.items() if v} if isinstance(a,dict) else ({0:F(a)} if a else {}))
    def __add__(x,y):
        z=dict(x)
        for k,v in M(y).items():z[k]=z.get(k,0)+v
        return M(z)
    __radd__=__add__
    def __neg__(x):
        return M({k:-v for k,v in x.items()})
    def __sub__(x,y):
        return x+(-M(y))
    def __rsub__(x,y):
        return -x+y
    def __mul__(x,y):
        z={}
        for k,h in x.items():
            for j,g in M(y).items():
                v=h*g
                w=j&k
                while w:
                    bit=w&-w
                    v*=R[bit.bit_length()-1]
                    w-=bit
                z[k^j]=z.get(k^j,0)+v
        return M(z)
    __rmul__=__mul__
    def __truediv__(x,y):
        return x*(F(1)/y)
def root(a):
    assert a>0
    if a not in R:R.append(a)
    return M({1<<R.index(a):F(1)})
def sq(x):return x*x
def vec(x,y):return M(x),M(y)
def add(P,Q):return P[0]+Q[0],P[1]+Q[1]
def sub(P,Q):return P[0]-Q[0],P[1]-Q[1]
def mul(P,h):return P[0]*h,P[1]*h
def J(P):return -P[1],P[0]
def N(P):return sq(P[0])+sq(P[1])
def d(P,Q):return N(sub(P,Q))
def ell(x):return root(1-x*x/4)
def turn(P,x):return add(mul(P,1-x*x/2),mul(J(P),x*ell(x)))
def left(P,Q,b):return add(mul(add(P,Q),F(1,2)),mul(J(sub(Q,P)),ell(b)/b))
def chart(a,b,u,w,r,z,front):
    R.clear()
    i,j=(a-u*b)/2,(b-u*a)/2
    g,k=root(1-i*i),root(1-j*j)
    D=root(1+a*b*u)
    Q=vec(0,0);B=vec(1,0);P=vec(1-a*i,a*g);T=vec(b*j,b*k)
    X=left(B,P,a);Y=left(T,Q,b)
    assert d(B,T)==d(P,Q)==sq(D)
    assert d(B,X)==d(P,X)==d(T,Y)==d(Q,Y)==M(1)
    def half(a,b,g):
        t=2*(g-ell(a))/(u*b)
        assert t*(ell(a)+g)==M(a-u*b/2)
        m=(1+t*t)/4
        return vec((u*b)**2*m/2,(u*b/2)*(ell(a)+a*t/2)),(u*b)**2*m
    X1,s=half(a,b,g);Y1,h=half(b,a,k)
    assert X1==X and vec(1-Y1[0],Y1[1])==Y
    assert d(Q,X)==s and d(B,Y)==h
    assert d(P,T)==1-2*a*b*(g*k-i*j-u)
    if u==1:assert d(P,T)==M(1)
    assert d(X,Y)==1-2*(X[0]*(Y[0]-1)+X[1]*Y[1])
    U,V,sign=(B,P,-1) if front else (P,B,1)
    W=add(U,turn(sub(X,U),sign*w))
    K=add(W,turn(sub(U,W),sign*r))
    O=add(K,mul(turn(sub(W,K),z),D))
    assert d(X,W)==M(w*w) and d(W,U)==d(W,K)==M(1)
    assert d(V,W)==1-2*a*w*(ell(a)*ell(w)-a*w/4)
    assert d(U,K)==M(r*r) and d(K,O)==sq(D)
    assert d(O,W)==sq(D-1)+D*z*z
    assert K==add(add(U,mul(sub(W,U),r*r/2)),mul(J(sub(W,U)),-sign*r*ell(r)))
trials=0
for u,front in ((F(1),False),(F(2,3),False),(F(3,4),True)):
    for a,b in [(F(1,2),F(2,5)),(F(3,8),F(4,7))]:
        for z in (F(-1),F(1,3)):
            chart(a,b,u,F(1,5),F(1,4),z,front)
            trials+=1
print("exact algebra chart checks",trials)
