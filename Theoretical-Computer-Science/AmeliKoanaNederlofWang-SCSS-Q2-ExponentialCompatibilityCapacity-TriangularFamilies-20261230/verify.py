"""Exact integer finite certificates for SCSS triangular compatibility capacity."""
from itertools import permutations, product
from collections import Counter

def states(n):
    edges=list(permutations(range(n),2))
    diag=sum(1<<(i*n+i) for i in range(n)); rowmask=(1<<n)-1
    P=[diag]; seen={diag}
    for a in P:
        for u,v in edges:
            if a>>(u*n+v)&1:continue
            succ=(a>>(v*n))&rowmask
            b=a
            for i in range(n):
                if a>>(i*n+u)&1:b|=succ<<(i*n)
            if b not in seen:seen.add(b);P.append(b)
    return P,diag

def strong(n,mask):
    """Independent forward/reverse directed reachability, no cut table."""
    f=[0]*n; r=[0]*n
    for u in range(n):
        for v in range(n):
            if u!=v and mask>>(u*n+v)&1:
                f[u]|=1<<v; r[v]|=1<<u
    for adj in (f,r):
        seen=1; frontier=1
        while frontier:
            b=frontier&-frontier;frontier^=b
            k=b.bit_length()-1
            new=adj[k]&~seen
            seen|=new;frontier|=new
        if seen!=(1<<n)-1:return False
    return True

def triangular(n):
    P,diag=states(n)
    cuts=[sum(1<<(u*n+v) for u in range(n) for v in range(n)
              if S>>u&1 and not S>>v&1) for S in range(1,(1<<n)-1)]
    miss=[sum(1<<i for i,a in enumerate(P) if not a&c) for c in cuts]
    full=(1<<len(P))-1;N=[]
    for b in P:
        bad=0
        for cut,rows in zip(cuts,miss):
            if not b&cut:bad|=rows
        N.append(full^bad)
    rem=full;L=[];active=list(range(len(P)))
    while active:
        score=[(rem&N[j]).bit_count() for j in active]
        active=[j for j,s in zip(active,score) if s]
        score=[s for s in score if s]
        if not active:break
        lo=min(score)
        j=next(j for j,s in zip(active,score) if s==lo)
        eligible=rem&N[j]
        i=(eligible&-eligible).bit_length()-1
        L.append((P[i]^diag,P[j]^diag))
        rem&=~N[j]
    # Independently test all ordered lower-triangular cells by reachability.
    checks=0
    for j,(a,b) in enumerate(L):
        assert strong(n,a|b);checks+=1
        for i in range(j):
            assert not strong(n,a|L[i][1]);checks+=1
    return L,len(P),checks

if __name__=='__main__':
    cert={}
    for n,expected_states,expected_len in [(2,4,4),(3,29,22),(4,355,136),(5,6942,886)]:
        L,s,c=triangular(n);cert[n]=L
        assert s==expected_states and len(L)==expected_len
        print('PASS n=%d preorders=%d triangular=%d independent reachability checks=%d'%(n,s,len(L),c))
    assert 886*20**4>109**4
    print('PASS certified base 886^(1/4) > 109/20')
    # Explicit product construction on three copies of the n=3 gadget.
    L=cert[3];d=3;t=3;N=1+t*(d-1)
    all_tuples=list(product(range(len(L)),repeat=t))
    count=Counter(map(sum,all_tuples));target=max(count,key=count.get)
    F=[a for a in all_tuples if sum(a)==target]
    def embed(mask,k):
        f=[0]+[1+k*(d-1)+i for i in range(d-1)]
        return sum(1<<(f[u]*N+f[v]) for u in range(d) for v in range(d) if mask>>(u*d+v)&1)
    AA=[sum(embed(L[j][0],k) for k,j in enumerate(a)) for a in F]
    BB=[sum(embed(L[j][1],k) for k,j in enumerate(a)) for a in F]
    checks=0
    for i,a in enumerate(AA):
        for j,b in enumerate(BB):
            assert strong(N,a|b)==(i==j)
            checks+=1
    print('PASS explicit equal-sum induced family N=%d size=%d all cells=%d'%(N,len(F),checks))
