from fractions import Fraction as F
from itertools import combinations

def patch(triples, removed=()):
    E=[(0,1),(1,2),(2,0)]
    faces={frozenset((0,1,2))}
    for x,abc in enumerate(triples,3):
        a,b,c=abc
        assert frozenset(abc) in faces
        faces.remove(frozenset(abc))
        faces.update(frozenset(t) for t in ((a,b,x),(b,c,x),(c,a,x)))
        E.extend((y,x) for y in abc)
    removed={frozenset(e) for e in removed}
    assert removed <= {frozenset(e) for e in E[3:]}
    E=[e for e in E if frozenset(e) not in removed]
    n=3+len(triples)
    for delete in combinations(range(n),2):
        avail=set(range(n))-set(delete)
        seen={next(iter(avail))}
        for _ in range(n):
            seen|={b for u,v in E for a,b in ((u,v),(v,u)) if a in seen and b in avail}
        assert seen==avail,(triples,removed,delete)
    return n,E

def harmonic(n,E):
    L=[[F(0) for _ in range(n)] for _ in range(n)]
    for a,b in E[3:]: # no boundary triangle edges in added response
        L[a][a]+=1; L[b][b]+=1; L[a][b]-=1; L[b][a]-=1
    M=[L[i][3:]+[-x for x in L[i][:3]] for i in range(3,n)]
    for j in range(n-3):
        p=next(i for i in range(j,n-3) if M[i][j])
        M[j],M[p]=M[p],M[j]
        v=M[j][j];M[j]=[x/v for x in M[j]]
        for i in range(n-3):
            if i!=j:
                v=M[i][j];M[i]=[a-v*b for a,b in zip(M[i],M[j])]
    H=[[F(int(i==j)) for j in range(3)] for i in range(3)]+[row[-3:] for row in M]
    R=[[sum(L[i][k]*H[k][j] for k in range(n)) for j in range(3)] for i in range(3)]
    V=[tuple(a-b for a,b in zip(H[u],H[v])) for u,v in E[3:]]
    return H,R,V

def tree_to_triples(T):
    res=[]
    def rec(t,a,b,c):
        if t is None:return
        x=3+len(res);res.append((a,b,c))
        rec(t[0],a,b,x);rec(t[1],b,c,x);rec(t[2],c,a,x)
    rec(T,0,1,2);return res

leaf=(None,None,None)
A=((None,None,leaf),)*3
B=((None,leaf,None),)*3
H1,R1,V1=harmonic(*patch(tree_to_triples(A)))
H2,R2,V2=harmonic(*patch(tree_to_triples(B)))
assert R1==R2==[[F(24,11) if i==j else F(-12,11) for j in range(3)] for i in range(3)]
assert {tuple(h) for h in H1}!={tuple(h) for h in H2}
def signed(V):
    assert all(v[0] for v in V)
    V=[tuple(33*x if v[0]>0 else -33*x for x in v) for v in V]
    assert len(set(V))==21 and all(x.denominator==1 for v in V for x in v)
    return sorted(V)
Aforms,Bforms=signed(V1),signed(V2)
assert Bforms==sorted((a,c,b) for a,b,c in Aforms)
lo,hi=F(20,51),F(21,53)
def endpoints(b,c):return (b+c*lo,b+c*hi)
def nonzero(b,c):
    x,y=endpoints(b,c);assert x*y>0
    return min(abs(x),abs(y)),max(abs(x),abs(y))
for a,b,c in Aforms+Bforms:
    assert 1<=a<=22 and a+b+c==0
    m,M=nonzero(b,c);assert m>=F(5,51) and M<=F(940,51)
for side in [Aforms,Bforms]:
    for a,b,c in Aforms:
        for aa,bb,cc in side:
            if a==aa:nonzero(b+bb,c+cc)
assert F(940,51)/256 < F(5,51)
base0=(((None,None,leaf),None,None),(None,leaf,None),leaf)
bases=[
 (tree_to_triples(base0),[]),
 ([(0,1,2),(0,2,3),(1,2,3),(3,2,4),(2,4,6),(4,3,6)],[(2,4)]),
 ([(0,1,2),(0,2,3),(0,3,4),(1,2,3),(0,1,3),(3,2,4),(2,3,6),(4,0,5)],[(2,4),(0,5)])
]
# r_1 within [.2679,.2680] due initial ordinary recurrence
rlo,rhi=F(2679,10000),F(2680,10000)
assert (2-rlo)**2>3>(2-rhi)**2
for triples,rem in bases:
    n,E=patch(triples,rem);H,R,V=harmonic(n,E)
    U,W=-R[0][2],-R[1][2]
    assert 0<U<W
    zlo=(W-U)/(2*(3+U+W-rlo))
    zhi=(W-U)/(2*(3+U+W-rhi))
    assert 0<zlo<=zhi<F(1,200)
    # each current magnitude on full z interval; no zeros
    intervals=[]
    for a,b,c in V:
        x=b+c*(F(1,2)+zlo);y=b+c*(F(1,2)+zhi)
        assert x*y>0
        intervals.append((min(abs(x),abs(y)),max(abs(x),abs(y))))
    intervals.sort()
    for (_,r),(l,_) in zip(intervals,intervals[1:]):assert r<l
    for l,r in intervals:
        assert l>zhi and r<1
        assert r<F(1,2)-zhi or l>F(1,2)+zhi
        # first decoration index >=20; deviation <= 2*zhi/2^19
        for a in range(1,23):
            assert r<F(a,66)-2*zhi/2**19 or l>F(a,66)+2*zhi/2**19
    print('base',len(E),'U,W',U,W,'z interval',zlo,zhi,'PASS')
assert {len(patch(T,R)[1])%3 for T,R in bases}=={0,1,2}
print('chiral patches and all separation bounds PASS')

