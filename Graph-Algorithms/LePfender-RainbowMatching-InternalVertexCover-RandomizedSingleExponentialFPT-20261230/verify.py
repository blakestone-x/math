"""Finite exact tests of the marked matching transformation and sieve."""
from itertools import combinations,product
from random import Random
P=1009

def brute(E,marked=False):
    best=0
    for mask in range(1<<len(E)):
        if mask.bit_count()<=best:continue
        L=set();R=set();J=0;ok=True
        for i,e in enumerate(E):
            if not (mask>>i)&1:continue
            a,b,c=e
            if marked:
                if a in L or b in R or J&c:ok=False;break
                L.add(a);R.add(b);J|=c
            else:
                if a in L or b in L or c in R:ok=False;break
                L.update((a,b));R.add(c)
        if ok:best=mask.bit_count()
    return best

def transform(n,E):
    deg=[0]*n
    for a,b,c in E:deg[a]+=1;deg[b]+=1
    U=[v for v in range(n) if deg[v]>=2]
    C=next(set(s) for j in range(n+1) for s in combinations(U,j) if all(a in s or b in s for a,b,c in E if a in U and b in U))
    label={v:1<<i for i,v in enumerate(sorted(C))}
    parent=list(range(n))
    def root(v):
        while parent[v]!=v:v=parent[v]
        return v
    for a,b,c in E:
        if a not in C and b not in C:parent[root(a)]=root(b)
    L={root(v) for v in range(n) if v not in C};lr={v:i for i,v in enumerate(sorted(L))}
    B=[];nl=len(lr);colors={c:i for i,c in enumerate(sorted({c for a,b,c in E}))}
    for a,b,c in E:
        if a in C and b in C:
            B.append((nl,colors[c],label[a]|label[b]));nl+=1
        elif a in C or b in C:
            x,y=(a,b) if a in C else (b,a);B.append((lr[root(y)],colors[c],label[x]))
        else:B.append((lr[root(a)],colors[c],0))
    assert brute(E)==brute(B,True)
    return nl,len(colors),len(C),B

def det(M):
    M=[list(r) for r in M];ans=1;n=len(M)
    for i in range(n):
        pivot=next((j for j in range(i,n) if M[j][i]),None)
        if pivot is None:return 0
        if i!=pivot:M[i],M[pivot]=M[pivot],M[i];ans=-ans
        v=M[i][i];ans=ans*v%P;iv=pow(v,-1,P)
        for j in range(i+1,n):
            t=M[j][i]*iv%P
            for k in range(i,n):M[j][k]=(M[j][k]-t*M[i][k])%P
    return ans%P

def interp(y):
    # Newton forward differences in falling factorial basis.
    n=len(y);z=[0]*n;b=[1]
    for d in range(n):
        c=y[0]
        for i,u in enumerate(b):z[i]=(z[i]+c*u)%P
        y=[(v-u)%P for u,v in zip(y,y[1:])]
        if d+1<n:
            q=[0]*(len(b)+1)
            for i,u in enumerate(b):q[i]=(q[i]-d*u)%P;q[i+1]=(q[i+1]+u)%P
            b=[u*pow(d+1,-1,P)%P for u in q]
    return z

def sieve(a,b,p,B,s,rng):
    d=a+b-s
    if d==0:return True
    E=B+[(i,j,0) for i in range(a,d) for j in range(b)]+[(i,j,0) for i in range(a) for j in range(b,d)]
    X=[rng.randrange(P) for e in E]
    degree=p*d
    def coefficient(E_indices):
        arr=[]
        for U in range(1<<p):
            y=[]
            for t in range(degree+1):
                M=[[0]*d for _ in range(d)]
                for e in E_indices:
                    i,j,J=E[e]
                    if J&~U==0:M[i][j]=(M[i][j]+X[e]*pow(t,J.bit_count(),P))%P
                y.append(det(M))
            arr.append(interp(y))
        for i in range(p):
            for S in range(1<<p):
                if S>>i&1:arr[S]=[(x-y)%P for x,y in zip(arr[S],arr[S^(1<<i)])]
        return [arr[S][S.bit_count()] for S in range(1<<p)]
    ids=list(range(len(E))); C=coefficient(ids)
    success=next((S for S,v in enumerate(C) if v),None)
    if success is None:return False
    chosen=[]
    for i in range(d):
        for e in ids:
            u,v,J=E[e]
            if u!=i:continue
            new=[f for f in ids if f==e or (E[f][0]!=u and E[f][1]!=v)]
            if coefficient(new)[success]:
                chosen.append(e);ids=new;break
        else:raise AssertionError('nonzero coefficient lost')
    assert len({E[e][1] for e in chosen})==d
    J=0
    for e in chosen:
        assert not J&E[e][2];J|=E[e][2]
    assert sum(e<len(B) for e in chosen)==s
    return True

if __name__=='__main__':
    rng=Random(1212)
    tests=0
    for _ in range(250):
        n=rng.randrange(1,7)
        E=[(a,b,rng.randrange(4)) for a,b in combinations(range(n),2) if rng.random()<.5]
        transform(n,E);tests+=1
    print('Exact marked-resource equivalence checks:',tests)
    tests=0; positives=0
    for _ in range(35):
        a=rng.randrange(1,4); b=rng.randrange(1,4);p=rng.randrange(0,4)
        E=[(i,j,rng.randrange(1<<p)) for i in range(a) for j in range(b) if rng.random()<.6]
        if E and rng.randrange(2):E.append(rng.choice(E))
        opt=brute(E,True)
        for s in range(min(a,b)+1):
            actual=sieve(a,b,p,E,s,rng)
            assert actual==(s<=opt), (a,b,p,E,s,opt)
            tests+=1;positives+=actual
    print('Exact brute-vs-sieve comparisons:',tests,'with recovered witnesses:',positives)
