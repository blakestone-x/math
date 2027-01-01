from itertools import combinations, product
from collections import defaultdict,Counter
import random,sys
def calc(n, E, p):
    E=set(E);adj=[set() for _ in range(n)]
    for i,j in E:adj[i].add(j);adj[j].add(i)
    edge=lambda i,j: j in adj[i]
    dom=lambda u,v: adj[u]<=adj[v]|{v}
    groups=defaultdict(list);var={}
    def wt(a,b,c,l):
        w=[0]*n
        for x in (a,b,c):w[x]-=1
        w[l]+=1
        return tuple(w)
    for i,j in E:
        for k,l in product(range(n),repeat=2):
            key=wt(i,j,k,l); var[i,j,k,l]=(key,len(groups[key]));groups[key].append((i,j,k,l))
    # Direct CE, not relying on vicinal characterization. Let T_ij v=phi(v,[i,j]).
    rows=defaultdict(list)
    def T(row,i,j,k,l,sgn):
        if edge(i,j):
            if i>j:i,j,sgn=j,i,-sgn
            row.append((var[i,j,k,l],sgn))
    def submit(raw):
        rr=defaultdict(dict)
        for (g,v),a in raw:rr[g][v]=(rr[g].get(v,0)+a)%p
        for g,r in rr.items():
            r={v:a for v,a in r.items() if a}
            if r:rows[g].append(r)
    def act(raw,a,b,i,j,u,v,sgn):
        # coeff of oriented (u,v) in rho(T_ab)(e_i ^ e_j)
        if j==v:T(raw,a,b,i,u,sgn)
        if j==u:T(raw,a,b,i,v,-sgn)
        if i==u:T(raw,a,b,j,v,sgn)
        if i==v:T(raw,a,b,j,u,-sgn)
    for i,j,k in combinations(range(n),3):
        for l in range(n):
            row=[]
            T(row,i,j,k,l,1);T(row,j,k,i,l,1);T(row,k,i,j,l,1);submit(row)
    for a,b in E:
        for i,j in combinations(range(n),2):
            # nonedge derivation or edge-edge skew and diagonal
            if edge(i,j) and (i,j)<(a,b):continue
            for u,v in E:
                raw=[];act(raw,a,b,i,j,u,v,1)
                if edge(i,j) and (i,j)!=(a,b):act(raw,i,j,a,b,u,v,1)
                submit(raw)
    def rank(rs):
        piv={}
        for r in rs:
            r=dict(r)
            while r:
                j=min(r);a=r[j]
                if j not in piv:
                    inv=pow(a,-1,p);piv[j]={k:b*inv%p for k,b in r.items()};break
                for k,b in piv[j].items():
                    c=(r.get(k,0)-a*b)%p
                    if c:r[k]=c
                    else:r.pop(k,None)
        return len(piv)
    actual={g:len(v)-rank(rows[g]) for g,v in groups.items()}
    # Combinatorial formula, explicit per weight.
    def components(S):
        S=set(S);out=[]
        while S:
            a=S.pop();q=[a];C={a:1};bip=True
            for u in q:
                for v in adj[u]:
                    if v in C:
                        if C[v]==C[u]:bip=False
                    elif v in S:
                        S.remove(v);q.append(v);C[v]=-C[u]
            out.append((C,bip))
        return out
    def dim(g):
        pos=[a for a in range(n) if g[a]>0]
        neg=[a for a in range(n) for _ in range(-g[a])]
        if pos:
            l,=pos
            if len(set(neg))==2:
                i,j=sorted(set(neg),key=lambda a:-neg.count(a))
                return int(edge(i,j) and adj[l]<={i})
            i,j,k=neg
            # x=T_ij k, y=T_jk i, z=T_ki j
            good=[edge(i,j) and dom(l,k),edge(j,k) and dom(l,i),edge(k,i) and dom(l,j)]
            if not adj[l]<={i,j,k}:good=[False]*3
            C=[{0},{1},{2}]
            for a,b,yes in [(0,2,edge(l,i)),(0,1,edge(l,j)),(1,2,edge(l,k))]:
                if yes:
                    x=next(s for s in C if a in s);y=next(s for s in C if b in s)
                    if x is not y:C.remove(x);C.remove(y);C.append(x|y)
            C=[s for s in C if all(good[a] for a in s)]
            return len(C)-int(any(len(s)%p for s in C))
        i,j=neg
        if i==j:return sum(all(dom(u,i) for u in C) for C,bip in components(adj[i]))
        if not edge(i,j):
            return sum(all(dom(u,i) and dom(u,j) for u in C) for C,bip in components(adj[i]&adj[j]))
        free=0;force=False
        for C,bip in components(set(range(n))-{i,j}):
            z_present=bip or p==2
            local=[]
            for u,sign in C.items():
                x=sign if z_present else 0
                a,b=edge(i,u),edge(j,u)
                if a and b:local.append((3*x,0))
                elif a:local.append((2*x,1))
                elif b:local.append((2*x,-1))
                else:local.append((x,0))
                if a and not dom(u,j):local.append((x,1))
                if b and not dom(u,i):local.append((x,-1))
            ratios={(-d*pow(c%p,-1,p))%p for c,d in local if c%p}
            if any(c%p==0 and d%p for c,d in local) or len(ratios)>1:force=True
            if z_present and not ratios:free+=1
        return free+int(not force)
    expected={g:dim(g) for g in groups}
    if actual!=expected:
        for g in groups:
            if actual[g]!=expected[g]:
                print('FAIL',n,E,p,g,'actual',actual[g],'expect',expected[g],groups[g],rows[g]);raise SystemExit(1)
    return sum(actual.values()),len(groups)
def run():
    rng=random.Random(20270101);G=C=0;hist={}
    for n in range(1,7):
        edges=list(combinations(range(n),2))
        masks=range(1<<len(edges)) if n<=5 else [rng.randrange(1<<len(edges)) for _ in range(128)]
        for mask in masks:
            E=[e for i,e in enumerate(edges) if mask>>i&1]
            for p in (2,3,5):
                d,c=calc(n,E,p); C+=c
            G+=1
        print('through n',n,'graphs',G,'weight checks',C,'PASS',flush=True)
    for n in range(2,10):
        E=list(combinations(range(n),2))
        vals=[calc(n,E,p)[0] for p in (2,3,5)]
        print('complete n',n,'dimensions mod 2,3,5',vals,'PASS',flush=True)
if __name__=='__main__':run()
