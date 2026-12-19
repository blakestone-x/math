"""Finite checks for tree.md.

At a single energy the real rational factors need only have fixed squared
sum. Test their arbitrary phase, the corrected split, the forced zeros
and all binary routes. Not a certificate of integrated currents.
"""
from math import cos, sin, sqrt
import numpy as np

rng=np.random.default_rng(590174)
eye=np.eye


def split(P,j,t,q):
    a,b=(1-q*q)/(1+q*q), 2*q/(1+q*q)
    u=np.array([a*a,b*b,sqrt(2)*a*b,0,0])
    angle=rng.uniform(-np.pi,np.pi)
    norm=sqrt(1-t*t/2)
    d=np.array([t*a*b,-t*a*b,-t*(a*a-b*b)/sqrt(2),norm*cos(angle),norm*sin(angle)])
    v=d[2:]-eye(3)[0]
    O=eye(3)-2*np.outer(v,v)/(v@v)
    u[2:]=O@u[2:]
    d[2:]=O@d[2:]
    assert abs(d@u)<1e-13 and abs(d@d-1)<1e-13
    assert abs(P[j,j]-t*t)<1e-13
    n=len(P)
    embedding=np.vstack([eye(n),np.zeros((4,n))])
    ix=[j,n,n+1,n+2,n+3]
    embedding[ix,j]=u
    out=embedding@P@embedding.T
    out[np.ix_(ix,ix)]+=np.outer(d,d)
    assert abs(out[j,n])<1e-13
    return out,[(j,t*a),(n,t*b)],ix[2:]


def tree(h,choice=None,reflect=False):
    L=2**h
    random=choice is None
    q=rng.random() if random else 0 if reflect else 1
    y=(sqrt(2)-1)*q
    v=np.array([(1-y*y)/(1+y*y),2*y/(1+y*y)])
    P=np.outer(v,v)
    nodes=[(1,v[1])]
    triples=[]
    for level in range(h):
        nxt=[]
        for j,t in nodes:
            q=rng.random() if random else (choice>>(h-level-1))&1
            P,children,extra=split(P,j,t,q)
            nxt.extend(children)
            triples.append(extra)
        nodes=nxt
    # Leaves in binary order, then auxiliary triples.
    perm=[0]+[j for j,t in nodes]+sum(triples,[])
    S=(eye(len(P))-2*P[np.ix_(perm,perm)]).astype(complex)
    S[L+1::3,:]*=1j
    S[:,L+1::3]*=1j
    return S

def test(h):
    L=2**h
    m=4*L-3
    S=tree(h)
    err=np.max(abs(S@S.conj().T-eye(m+1)))
    assert err<1e-12 and np.max(abs(S.T-S))<1e-12
    A=(np.abs(S)>1e-12)[1:,1:]
    support=[set() for _ in range(m)]
    for j in range(L):
        support[j].add(j+L)
    for j in range(L-1):
        for k in range(3):
            support[L+3*j+k].add(j+1)
    for item in support:
        node=next(iter(item))
        while node>1:
            node//=2
            item.add(node)
    labels=[L+i for i in range(L)]+sum(([i]*3 for i in range(1,L)),[])
    for i,j in zip(*np.nonzero(A)):
        assert labels[i] in support[j] or labels[j] in support[i]
    maxerr=0
    target=eye(m+1)
    target[0,0]=-1
    assert np.max(abs(tree(h,0,True)-target))<1e-12
    for j in range(L):
        S=tree(h,j)
        for idx in [j]+([] if j==L-1 else [L+3*j+k for k in range(3)]):
            pos=np.arange(m+1)
            pos[1+j],pos[1+idx]=1+idx,1+j
            T=eye(m+1)
            T[[0,1+idx]]=T[[1+idx,0]]
            maxerr=max(maxerr,np.max(abs(abs(S[np.ix_(pos,pos)])-T)))
    assert maxerr<1e-12
    print("height",h,"probes",m,"random internal links",np.sum(np.triu(A,1)),
          "unitarity error %.1e"%err,"route error %.1e"%maxerr)


if __name__=="__main__":
    for h in range(1,6):
        test(h)
