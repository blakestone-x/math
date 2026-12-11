"""Sign-compatible cap slots; uses geometry lemmas for the 19-point palette."""
from itertools import combinations

def build(n,U):
    U={tuple(sorted(e)) for e in U}
    A=sorted(set().union(*map(set,U)))
    E=list(combinations(range(n),2)); pos={e:i for i,e in enumerate(E)}
    def edge(a,b):return tuple(sorted((a,b)))
    def sign(a,b,c):
        return 2 if c in (a,b) else 4 if (c-a)%n < (b-a)%n else 1
    def sides(V,a,b):
        z=[sign(a,b,c) for c in V]
        d=(1 if 1 in z else 0)|(4 if 4 in z else 0)
        return d| (2 if d==5 or z.count(2)>=2 else 0)
    def sig(V):return [sides(V,x,y) for x,y in E]
    P={}
    for a in A:
        S={x+y-a for x,y in U if a in (x,y)}
        R=[]
        for w in sorted(S):
            if (w-1)%n in S:continue
            t=(w+1)%n
            while t in S:t=(t+1)%n
            b=(w-1)%n
            V=[(b+k)%n for k in range((t-b)%n+1)]
            Q=sig(V); e=edge(b,t); Q[pos[e]]=sign(*e,w)
            req=set(); mask=0; bad=False
            for step in [1,-1]:
                L=[(a+step*j)%n for j in range(1,((w-a)*step)%n) if (a+step*j)%n not in S]
                if len(L)>8:bad=True
                if len(L)==8:
                    req.add(L[0]); mask|=1<<pos[edge(a,L[-1])]
            if not bad and len(req)<=1 and req<=set(A):R.append((req,mask,Q))
        for u,v in U:
            if a in (u,v):continue
            W=[j for j in range(n) if sign(u,v,j)!=sign(u,v,a)]
            Q=[sig(W)] + ([sig([a,u,v])] if {u,v}&S else [])
            R=[(F,M,C) for F,M,B in R for Z in Q if all(C:=[x&y for x,y in zip(B,Z)])]
        P[a]=R
    singles=sorted({m for L in P.values() for R,m,_ in L if not R})
    pair=[]
    for a,b in combinations(A,2):
        k=pos[(a,b)]; opts={}
        for f,m,B in P[a]:
            if not f<={b}:continue
            for g,u,C in P[b]:
                if g<={a} and all(x&y for x,y in zip(B,C)):
                    opts[m|u]=opts.get(m|u,0)|(B[k]&C[k])
        if opts:pair.append(tuple(opts.items()))
    return singles,pair,pos

def evaluate(k,data,M):
    singles,pair,_=data
    q=0
    for opts in pair:
        s=0
        for m,sign in opts:
            if m&M==m:s|=sign
        q+=max(bool(s),(s&5).bit_count())
    if any(m&M==m for m in singles):return k+min(k,q)
    return 2*min(k,q)
