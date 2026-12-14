from fractions import Fraction as F
from itertools import combinations, product


def add(A,B): return tuple(a+b for a,b in zip(A,B))
def sub(A,B): return tuple(a-b for a,b in zip(A,B))


def rot(A,z):
    den=1+z*z
    c,s=(1-z*z)/den,2*z/den
    a,b=A
    return (c*a-s*b,s*a+c*b)


def d2(A,B):
    return sum(a*a for a in sub(A,B))


def ccw(A,B,C):
    a,b=sub(B,A)
    c,d=sub(C,A)
    return a*d-b*c > 0


def fixture():
    W,N,R=(F(0),F(0)),(F(4,5),F(0)),(F(19,25),F(67,100))
    G,L,X=(F(27,100),-F(19,100)),(F(27,100),F(81,100)),(F(4,25),-F(13,100))
    S=add(N,rot(R,F(51,50)))
    P=add(X,rot(sub(R,G),-F(3,100)))
    Q=add(X,rot(sub(P,X),F(7,1000)))
    Z=dict(W=W,N=N,R=R,G=G,L=L,X=X,S=S,P=P,Q=Q)
    a={frozenset((v,w)):d2(Z[v],Z[w]) for v,w in combinations(Z,2)}
    D,d=F(10265,10000),F(9797,10000)
    assert max(a.values())==D and all(D==b or b==1 or b<=d for b in a.values())
    assert {K for K,u in a.items() if u==D}=={frozenset("WR"),frozenset("NS")}
    assert {K for K,u in a.items() if u==1}=={frozenset("XR"),frozenset("GL")}
    assert {K for K,u in a.items() if u==d}==set(map(frozenset,("PX","QX","RG")))
    assert a[frozenset("WL")]==F(729,1000)<d
    m2=min(a.values())
    assert m2==a[frozenset("PQ")]
    assert F(13,1000)**2 < m2 < F(14,1000)**2
    assert F(14,1000)**2 + F(7,4)*F(14,1000) < D-1
    assert (1-d)/F(13,1000)+F(14,1000) < F(17,10)
    assert F(17,10)**2<3<F(7,4)**2
    convex=[Z[i] for i in "WXGNRLS"]
    assert all(ccw(*v) for v in combinations(convex,3))
    print(f"exact rational fixture: {len(a)} pairs; two pins share X; two diameter pairs and two unit pairs")
    print("blocker squared distance 729/1000 < d^2 = 9797/10000; distinct own arm RG = d")


def role_keys():
    # Two occupied consecutive jumps can share an active component;
    # this maximal reuse example even shares both edge endpoints.
    checked=0
    for a,b,c,d in product((1,2),repeat=4):
        k={}
        for h,(n,m) in enumerate(((a,b),(c,d))):
            W,N,R,S=("A",f"N{h}","B",f"S{h}")
            G1,Ge=(h,"G",0),(h,"G",n-1)
            L1,Le=(h,"L",0),(h,"L",m-1)
            A=[(W,L1),(R,G1),(N,Le),(S,Ge)]
            for j in range(4):
                k[h,j]=(A[j],A[j^1])
        assert all(a!=b for a,b in k.values())
        assert len(set(a for a,b in k.values()))==8
        # Reciprocal roles never justify double-counting an allowance:
        # each role pays its own blocker, which can be another role's own arm.
        assert all(k[h,j^1]==k[h,j][::-1] for h,j in k)
        checked+=1
    print(f"opposed occupied arm keys: {checked} mixed singleton/long profiles, all distinct blocker keys")


if __name__=="__main__":
    fixture()
    role_keys()
