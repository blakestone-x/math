"""Supplementary finite diagnostic of the original unpruned ledger."""
from itertools import combinations,combinations_with_replacement
def pair(x,y):
    assert x!=y
    return tuple(sorted([x,y]))
def subsets(seq):
    for k in range(len(seq)+1):
        for T in combinations(seq,k):
            yield set(T)
def cyclic(A,B):
    n=len(A)
    return any(A[i:]+A[:i]==B for i in range(n))
def test(t,eps,first,extras):
    u=len(extras)
    a=t+3+eps+u
    L=[["p0","p1"]]
    for k in range(t-1):
        side=(k+first)%2
        for h in range(extras.count(k)+1):
            W=L[-1].copy()
            W[side]=f"l{k}_{h}"
            L.append(W)
    S=[["X","Y"]]
    if eps:
        S.extend([[f"s{h}","Y"] for h in range(extras.count(t-1))])
        S.append(["Z","Y"])
    A,C=L[-1];R,B=L[0];X,Y=S[0];Z=S[-1][0] # C=A', R=B'
    allrows=L+S
    seq=[v[h] for h in range(2) for i,v in enumerate(allrows)
         if not i or v[h]!=allrows[i-1][h]]
    D={pair(*v) for v in allrows}
    assert len(seq)==len(set(seq))==a and len(D)==a-2
    neighbors={v:{y for x,y in D if x==v}|{x for x,y in D if y==v} for v in seq}
    removed=set()
    legs=set()
    internal=set()
    prev=-1
    for V,W in zip(allrows,allrows[1:]+[L[0][::-1]]):
        changes=[k for k in (0,1) if V[k]!=W[k]]
        if len(changes)==2:
            for k in (0,1):legs.add(pair(V[k],W[1-k]))
            prev=-1
        else:
            k=changes[0]
            if prev==k:removed.add(V[k])
            elif prev!=-1:internal.add(pair(old[prev],W[k]))
            prev=k
        old=V
    assert len(removed)==u and all(len(neighbors[x])==1 for x in removed)
    assert len(legs)==4 and len(internal)==t-2 and not internal&legs
    gaps=[pair(A,X),pair(C,Y),pair(Z,B),pair(Y,R)]
    assert not set(gaps)&(D|internal|legs)
    reduced=[s for s in seq if s not in removed]
    for i,v in enumerate(reduced):
        w=reduced[i-1]
        assert (pair(v,w) in gaps)==(not (neighbors[v]&neighbors[w]))
    readings=[[C,Y,R,A,X,B],[R,Y,C,B,Z,A]]
    if not eps:readings+=[[A,X,B,C,Y,R],[B,X,A,R,Y,C]]
    table=[]
    for read in readings:
        b,p,k,f,q,o=read
        assert len(set(read))==6
        induced=[v for v in seq if v in read]
        assert cyclic(induced,read) or cyclic(induced[::-1],read)
        assert {x for x in D if set(x)<=set(read)}=={pair(b,f),pair(p,q),pair(k,o)}
        doubles={pair(b,p),pair(f,q),pair(p,k)}
        exclusions={pair(b,q),pair(p,f)}
        assert doubles<=set(gaps) and exclusions<=legs
        unavailable=set.union(*(neighbors[v] for v in read))-set(read)
        assert len(unavailable)<=2+u+eps
        assert 19-9-len(unavailable)>=6
        table.append((doubles,exclusions))
    pre=post=0
    for J in subsets(gaps):
        j=len(J)
        for i in range(19-a-j+1):
            banned=set().union(*(W for U,W in table if U<=J))
            for M in subsets(legs):
                for losses in range(t-1):
                    N=t-2-losses+len(M)+19-a-i+j
                    if N<20:continue
                    pre+=1
                    if M&banned:continue
                    assert u==i==losses==0 and M==legs and N==20
                    assert j==2+eps
                    if eps:assert {gaps[0],gaps[2]}<=J
                    post+=1
    return pre,post
n=b=k=0
for t in range(4,17):
    for eps in (0,1):
        for u in range(20-t-3-eps):
            if u+eps>2:
                assert (t+2)+(19-t-3-eps-u)+4<20
                continue
            for first in (0,1):
                for E in combinations_with_replacement(range(t-1+eps),u):
                    x,y=test(t,eps,first,E)
                    n+=1;b+=x;k+=y
print("original words",n,"rich masks before three-contact exclusion",b,"after",k)
