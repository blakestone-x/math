"""Exact finite checks of the two explicit Cranston–Mahmoud constructions.
Proof of planarity for all sizes is the planar edge-sum and face-insertion argument in theorem.md.
"""
def graph(k,strong):
    assert (k>=16 and k%2==0) if strong else k>=9
    X=[('x',j) for j in range(2*k)]
    U=[('u',j) for j in range(k)] if strong else []
    W=[('v',j) for j in range(k)] if strong else []
    nfan=5*k//2-1 if strong else 2*k-1
    Y=[('y',j) for j in range(nfan)]
    Z=[('z',j) for j in range(nfan)]
    V={'a','b','c',*X,*U,*W,*Y,*Z}
    E={frozenset(e) for e in [('a','b'),('a','c'),('b','c'),*zip(X,X[1:])]}
    for hs,S in [(('a','b'),X),(('a','c'),Y),(('b','c'),Z)]:
        E.update(frozenset((h,v)) for h in hs for v in S)
    if strong:
        for i,(u,v) in enumerate(zip(U,W)):
            x,y=X[2*i:2*i+2]
            h='a' if i<k//2 else 'b'
            E.update(frozenset(e) for e in [(u,x),(u,y),(u,h),(v,x),(v,y),(v,u)])
    return V,E,X,U,W,Y,Z

def verify(k,strong):
    V,E,X,U,W,Y,Z=graph(k,strong)
    n=len(V)
    assert n==(9*k+1 if strong else 6*k+1)
    d={v:0 for v in V}
    for e in E:
        assert len(e)==2
        for v in e:d[v]+=1
    assert {v for v in V if d[v]==max(d.values())}=={'a','b'}
    assert d['a']==d['b']==(5*k+1 if strong else 4*k+1)
    assert d['c']==(5*k if strong else 4*k)
    others=V-{'c'}-{v for e in E if 'c' in e for v in e}
    assert others==set(X+U+W)
    if strong:
        for i in range(k):
            block=[X[2*i],X[2*i+1],U[i],W[i]]
            assert all(frozenset((a,b)) in E for j,a in enumerate(block) for b in block[j+1:])
        witness={'c',*W}
    else:
        assert all(frozenset((a,b)) in E for a,b in zip(X,X[1:]))
        witness={'c',*X[::2]}
    assert len(witness)==k+1 and not any(e<=witness for e in E)
    for s in (range(5,9) if strong else [5]):
        I0={'a',*Z[:n//s-1]}; I1={'b',*Y[:(n+1)//s-1]}
        assert len(I0)==n//s and len(I1)==(n+1)//s and not I0&I1
        assert not any(e<=I0 or e<=I1 for e in E)
        assert k+1<n//s

for k in range(9,301):verify(k,False)
for k in range(16,301,2):verify(k,True)
print("435 exact graph/count/independent-set checks passed")
