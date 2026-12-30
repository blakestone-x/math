from itertools import combinations
from collections import deque
from random import Random
rng=Random(44291)
def make(n,E):
    G=[{} for _ in range(n)]
    for (u,v),ts in E.items():G[u][v]=G[v][u]=ts
    return G
def subset(E,F):return {e:x for e,x in E.items() if e!=F}
def cyclefree(G,strict):
    def dfs(P,ts):
        for v in G[P[-1]]:
            opts=[a for a in G[P[-1]][v] if a>ts or (not strict and a==ts)]
            if not opts:continue
            if v==P[0] and len(P)>=3:return False
            if v not in P and not dfs(P+(v,),min(opts)):return False
        return True
    return all(dfs((i,),-1) for i in range(len(G)))

def brutepaths(G,s,z,strict,D,lo,hi,boundfirst=None,boundlast=None):
    if s==z:return {(s,)}
    out=set()
    def dfs(P,t):
        u=P[-1]
        if u==z:
            if boundlast is None or boundlast-t<=D:out.add(P)
            return
        for v in G[u]:
            if v in P:continue
            for a in G[u][v]:
                if not lo<=a<=hi:continue
                if t is not None and not ((a>t or (not strict and a==t)) and a-t<=D):continue
                dfs(P+(v,),a)
    dfs((s,),boundfirst)
    return out

def ordinary(G,s,z,strict,D):return bool(brutepaths(G,s,z,strict,D,-10**9,10**9))
def checksplit(G,s,u,v,z,t,strict,D):
    def start(x,side):return (x,-1,None if side==0 else t)
    def okend(S,side):
        x,_,a=S
        return x==(u if side==0 else z) and (side==1 or a is None or t-a<=D)
    def end(S,side):return S[0]==(u if side==0 else z)
    def nxt(S,side):
        x,p,a=S
        if end(S,side):return
        for y in G[x]:
            if y==p:continue
            for b in G[x][y]:
                if side==0 and not (b<t if strict else b<=t):continue
                if side==1 and not (b>t if strict else b>=t):continue
                if a is not None and not ((b>a or (not strict and b==a)) and b-a<=D):continue
                yield y,x,b
    def reach(S,target,side):
        Q=deque([(S,(S[0],))]);seen={S}
        while Q:
            P,path=Q.popleft()
            if P[0]==target:return path
            for B in nxt(P,side):
                if B not in seen:seen.add(B);Q.append((B,path+(B[0],)))
    A=start(s,0);B=start(v,1)
    if s==v:return False,0
    Q=deque([(A,B)]);seen={(A,B)};mut=0
    while Q:
        A,B=Q.popleft();x=A[0];y=B[0]
        if (end(A,0) and not okend(A,0)) or (end(B,1) and not okend(B,1)):continue
        if okend(A,0) and okend(B,1):return True,mut
        NA=list(nxt(A,0));NB=list(nxt(B,1))
        moves=[]
        if okend(A,0):moves=[(A,b) for b in NB]
        elif okend(B,1):moves=[(a,B) for a in NA]
        else:
            R=reach(A,y,0);T=reach(B,x,1)
            if T is None:moves.extend((a,B) for a in NA)
            if R is None:moves.extend((A,b) for b in NB)
            if R is not None and T is not None:
                mut+=1;assert R==T[::-1],(R,T)
                moves.extend((a,B) for a in NA if a[0]==R[1])
                moves.extend((A,b) for b in NB if b[0]==R[-2])
                moves.extend((a,b) for a in NA for b in NB if a[0]!=R[1] and b[0]!=R[-2])
        for a,b in moves:
            if a[0]==y or b[0]==x or a[0]==b[0]:continue
            if (a,b) not in seen:seen.add((a,b));Q.append((a,b))
    return False,mut

total=0;mutual=0;nonzero=0;graphs=0
for n in range(3,8):
    for trial in range(120):
        allE=list(combinations(range(n),2));rng.shuffle(allE)
        E={e:tuple(sorted(rng.sample(range(1,9),rng.randrange(1,4)))) for e in allE[:rng.randrange(n-1,min(len(allE),n+4)+1)]}
        for strict in (True,False):
            F=next((e for e in E if cyclefree(make(n,subset(E,e)),strict)),None)
            if F is None:continue
            H=make(n,subset(E,F));graphs+=1
            for rep in range(4):
                s,z=rng.sample(range(n),2);D=rng.randrange(1,6)
                u,v=F
                for u,v in (F,F[::-1]):
                    for t in E[F]:
                        L=brutepaths(H,s,u,strict,D,-10**9,t-int(strict),boundlast=t)
                        R=brutepaths(H,v,z,strict,D,t+int(strict),10**9,boundfirst=t)
                        b=any(not(set(p)&set(q)) for p in L for q in R)
                        a,m=checksplit(H,s,u,v,z,t,strict,D)
                        assert a==b,(strict,s,u,v,z,t,D,E,F,a,b,L,R)
                        total+=1;mutual+=m;nonzero+=int(a)
print(f'{graphs} acyclic deletion branches; {total} exact split feasibility comparisons; {nonzero} feasible split paths; {mutual} mutual-reversal scheduler states')
