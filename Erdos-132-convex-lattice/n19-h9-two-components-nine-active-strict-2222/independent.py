from itertools import combinations as cmb, combinations_with_replacement as rep, product
from collections import Counter
from functools import cache
V=tuple(range(9)); E=set(cmb(V,2))
def p(a,b):
    return (min(a,b),max(a,b))
def adjacent(u,G):
    return tuple(v%9 for v in range(u+1,u+9) if p(u,v%9) in G)
def flip(G):
    return min(tuple(sorted(p((t+h*a)%9,(t+h*b)%9) for a,b in G)) for h in [1,-1] for t in V)
def diam():
    GS=set()
    for code in product(range(3),repeat=7):
        if code.count(2)!=2:continue
        x=0;y=2+code.count(0)
        d=set()
        for c in code:
            d.add(p(x%9,y%9)); x+=c!=1;y+=c!=0
        assert x==2+code.count(0) and y==9 and len(d)==7
        c=[{u} for u in V]
        for a,b in d:
            A,B=(next(U for U in c if x in U) for x in (a,b))
            if A is B:break
            A.update(B);c.remove(B)
        else:
            assert len(c)==2 and all(len(t)>1 for t in c)
            GS.add(flip(d))
    return GS
def valid(u,v,G):
    if set(u)&set(v):return True
    a,b,c,d=sorted(u+v)
    if u in ((a,c),(b,d)):return True
    return int((a,c) in G)+int((b,d) in G)>=(u in G)+(v in G)+1
def powerset(s):
    for k in range(len(s)+1):yield from cmb(s,k)
def D4(G):
    return any(len({u for e in A for u in e})==8 for A in cmb(G,4))
def candmarks(G):
    pool={x for x in E-set(G) if all(valid(x,y,G) for y in G)}
    for M in powerset(pool):
        if 3<=len(M)<=7 and all(valid(x,y,G) for x,y in cmb(M,2)):yield M
@cache
def steps(b,k):
    rr=[]
    for breaks in cmb(range(b),k):
        d=[[100]*b for _ in range(b)]
        for h in breaks:
            seq=[(h+1)%b]
            while seq[-1] not in breaks:seq.append((seq[-1]+1)%b)
            for u,v in cmb(range(len(seq)),2):d[seq[u]][seq[v]]=d[seq[v]][seq[u]]=v-u
        rr.append((breaks,d))
    return rr
STAT=Counter();OUT=[]
def assign(G,M,W,H,J,i,L,nb,S):
    force={z:next(iter(r)) for z in J if (r:=set(nb[z[0]])&set(nb[z[1]]))}
    b=10-i; maxsingle=b-len(J);threshold=10-2*i-int(i==3)
    maxk=min(b,len(force)+maxsingle+len(S)-threshold)
    if maxk<1:return
    STAT['allowed']+=1
    placed=set(sum(J,()));forced=set(force.values())
    first=list(set(H)-placed)
    if len(first)>maxsingle:return
    doubles={z: p(z,W[(W.index(z)+1)%len(W)]) for z in H}
    flags=set();joint=False
    for u,v in G:
        if len(nb[u])!=2 or len(nb[v])!=2:continue
        s,=set(nb[u])-{v};t,=set(nb[v])-{u}
        if p(s,t) not in M:continue
        if {u,v}<=forced:joint=True
        if {u,v}&forced: flags|={p(*nb[u]),p(*nb[v])}
    flags=(flags|set(force)) if joint else set()
    for free in rep(H,maxsingle-len(first)):
        ss=list(free)+first
        word=[]
        for z in H:
            word.extend([(z,)]*ss.count(z))
            if doubles[z] in J:word.append(doubles[z])
        assert len(word)==b
        STAT['orders']+=1
        locked={z:force[h] for z,h in enumerate(word) if h in force}
        free=[(z,nb[h[0]]) for z,h in enumerate(word) if len(h)==1]
        opp=[(u,v) for u,v in cmb(range(b),2) if any(Y in nb[X] for X,Y in product(word[u],word[v]))]
        for k in range(1,maxk+1):
            need=k+threshold
            for breaks,d in steps(b,k):
                STAT["breaks"]+=1
                if any(d[u][v]<=2 for u,v in opp):continue
                def ok(z,x):
                    return all(x not in word[y] or d[y][z]+1>=L for y in range(b))
                if not all(ok(z,x) for z,x in locked.items()):continue
                avail=[(z,tuple(x for x in pool if x not in forced and ok(z,x))) for z,pool in free]
                for subset in powerset(avail):
                    if len(subset)+len(locked)+len(S)<need:continue
                    for run in product(*(opt for _,opt in subset)):
                        if len(set(run))<len(run):continue
                        found=dict(locked)
                        found.update({s[0]:t for s,t in zip(subset,run)})
                        R={v:u for u,v in found.items()}
                        if any((p(x,y) in G and d[R[x]][R[y]]+2<=L) or (p(x,y) in M and d[R[x]][R[y]]+2<L) for x,y in cmb(R,2)):continue
                        for active in powerset(S):
                            if len(active)+len(R)<need:continue
                            STAT['raw']+=1
                            charged=[(x,y) for x,y in active if x in R and y in R]
                            if any(set(z)&set(t) for z,t in cmb(charged,2)):continue
                            if set(force)-set(S) and (set(active)&set(force) or any(d[R[u]][R[v]]==1 for u,v in charged)):continue
                            STAT['siblings']+=1
                            if any(x in R and y in R and d[R[x]][R[y]]==1 and set(word[R[x]])&set(word[R[y]]) for x,y in flags):continue
                            STAT['hinges']+=1
                            OUT.append((G,tuple(sorted(M)),H,J,i,active,tuple(word),breaks,tuple(sorted(R.items()))))
for G in sorted(diam()):
    STAT['orbits']+=1
    nb=[adjacent(x,G) for x in V]
    hidden={v for z in nb for v in z[1:-1]}
    W=[x for x in V if x not in hidden]
    if len(W)<7: continue
    STAT['kept']+=1
    S=[p(x,y) for a in nb for x,y in zip(a,a[1:]) if len(nb[x])==len(nb[y])==1]
    L=8 if D4(G) else 6
    for M in candmarks(G):
        STAT['marks'+str(len(M))]+=1
        allhi=[adjacent(u,G+M) for u in V]
        for H in cmb(W,7):
            if any(v in H and p(u,v) in M for u,fan in enumerate(allhi) for v in fan[1:-1]):continue
            STAT['centers']+=1
            bands=[p(u,v) for u,v in zip(W,W[1:]+W[:1]) if u in H and v in H]
            for J in powerset(bands):
                if len(J)+len(M)<10:continue
                STAT['doubles']+=1
                for i in range(4):
                    if 10-i<len(J) or 10-i+len(J)+len(M)<20:continue
                    STAT['i']+=1
                    assign(G,M,W,H,J,i,L,nb,S)
print(STAT)
print('common',set(o[:6] for o in OUT))
for o in sorted(OUT):print(o[6:])
