"""Weak-gap octagon, five profiles. Run python3 -IB verify.py.
Integer counts are for necessary patterns, not actual geometries."""
from itertools import combinations
from collections import Counter

assert __debug__

V = tuple(range(8))
E = tuple(combinations(V,2))

def pair(x,y):
    return (x,y) if x<y else (y,x)

def meet(e,f):
    x,y = e
    u,v = f
    return x in f or y in f or x<u<y<v or u<x<v<y

def diagonals(e,f):
    x,y,u,v = sorted(e+f)
    return (x,u),(y,v)

def canonical(edges):
    return min(tuple(sorted(pair((k+r*x)%8,(k+r*y)%8) for x,y in edges))
               for k in V for r in (1,-1))

def neighbors(edges):
    return [frozenset(v for v in V if v!=u and pair(v,u) in edges)
            for u in V]

def trees(D=(),remaining=E):
    if len(D)==6:
        if len(set(sum(D,())))!=8 or canonical(D)!=D:
            return
        nb=neighbors(D)
        parts=0
        unseen=set(V)
        while unseen:
            front=[unseen.pop()]
            parts+=1
            while front:
                reach=unseen & nb[front.pop()]
                unseen.difference_update(reach)
                front.extend(reach)
        if parts==2:
            yield D
        return
    for k,e in enumerate(remaining):
        yield from trees(D+(e,),tuple(f for f in remaining[k+1:] if meet(e,f)))

def fan(u,S):
    return sorted(S,key=lambda v:(v-u)%8)

def marks(D):
    pool=[e for e in E if e not in D and all(
        meet(e,d) or all(f in D for f in diagonals(e,d)) for d in D)]
    for k in range(5,len(pool)+1):
        for M in combinations(pool,k):
            if all(meet(x,y) or any(f in D for f in diagonals(x,y))
                   for x,y in combinations(M,2)):
                yield M

def Ddata(D):
    nb=neighbors(D)
    hide=set()
    for u in V:
        z=fan(u,nb[u])
        hide.update(z[1:-1])
    W=[v for v in V if v not in hide]
    G=[pair(u,v) for u,v in zip(W,W[1:]+W[:1])]
    return nb,W,G

def enc(D):return ''.join(str(i)+str(j) for i,j in D)

def profile(D):
    nb=neighbors(D)
    unseen=set(V);ans=[]
    while unseen:
        todo=[unseen.pop()]
        cc=set()
        while todo:
            v=todo.pop()
            cc.add(v)
            todo.extend(unseen & nb[v])
            unseen.difference_update(nb[v])
        ans.append((len(cc), sum(len(nb[v])>1 for v in cc), ''.join(map(str,sorted((len(nb[v]) for v in cc),reverse=True)))))
    return tuple(sorted(ans,reverse=True))

def in_scope(D):
    a,b=profile(D)
    return a[1]>=3 or b[1]>=2

def ordpairs(D):
    nb,W,G=Ddata(D)
    O=tuple(e for e in G if not nb[e[0]]&nb[e[1]])
    opp={}
    leg={}
    for e in O:
        u,v=e
        t,=[e2 for e2 in O if not set(e)&set(e2) and sum(1 for i in e for j in e2 if j in nb[i])==2]
        assert len({i for i in e if nb[i]&set(t)})==2
        assert len({i for i in t if nb[i]&set(e)})==2
        opp[e]=t;leg[e]=frozenset(pair(i,j) for i in e for j in t if j not in nb[i])
        assert len(leg[e])==2
    assert len(O)==4
    return O,opp,leg

def wrows(D):
    O,_,_=ordpairs(D)
    for M in marks(D):
        assert 5<=len(M)<=7
        for j in range(9-len(M),5):
            for J in combinations(O,j):
                yield M,J

def forbidden(D,M,J):
    # Test each cyclic reading and its reverse on the original six letters.
    for vv in combinations(V,6):
        for r in [vv,vv[::-1]]:
            for k in range(6):
                b,p,h,f,q,o=r[k:]+r[:k]
                if not all(x in J for x in [pair(b,p),pair(f,q),pair(p,h)]):continue
                if any(x in D+M for x in [pair(b,p),pair(f,q),pair(p,h)]):continue
                if not (pair(b,q) in M or pair(p,f) in M):continue
                if set(z for z in D if set(z)<=set(vv))=={pair(b,f),pair(p,q),pair(h,o)}: return True
    return False

def counts(n,k=8):
    if k==1:
        yield (n,)
    else:
        for r in range(n+1):
            for t in counts(n-r,k-1):yield (r,)+t

def nxt(x):return (x+1)%8

def prv(x):return (x-1)%8

def bounds(D,M,J):
    nb,W,G=Ddata(D)
    O,opp,leg=ordpairs(D)
    mm=neighbors(M); hh=neighbors(D+M)
    assert W==list(V) and all(g not in D+M for g in G)
    ctrl={}
    for z in G:
        if z in O:
            assert set(M)&leg[z]
            ctrl[z]=set(opp[z])
        else:ctrl[z]=nb[z[0]]&nb[z[1]]
    prev=[pair(x,prv(x)) for x in V];post=[pair(x,nxt(x)) for x in V]
    fl=[];start=[];end=[]
    for x in V:
        u=[(x+k)%8 for k in range(1,8)]
        first=min(u.index(t) for t in hh[x])
        last=max(u.index(t) for t in hh[x])
        assert 0<first<=last<6 and last-first+1==len(hh[x])
        fl.append({u[first-1],u[last+1]})
        left=sorted(mm[x]&nb[prv(x)]);right=sorted(mm[x]&nb[nxt(x)])
        assert set(left+right)==mm[x]
        assert len(left)+len(right)==len(mm[x]) and max(len(left),len(right))<=1
        start.append(left);end.append(right)
    both=tuple(e for e in O if e in J and opp[e] in J and leg[e]<=set(M))
    core=[(x,y) for x,y in E if y in fl[x] and x in fl[y]]
    hist=Counter()
    for i in range(len(M)+len(J)-8):
        assert i in (0,1)
        assert not i or set(sum(J,()))==set(V)
        for dx in counts(11-i-len(J)):
            # K boundary order; site ids start at 8.
            # near[x] contains its D and unit neighbors among these positions.
            near=[set(z) for z in hh]
            need={};mixed=[];single=[[] for _ in V];jj={}
            for x in V:
                for _ in range(dx[x]):
                    y=len(near)
                    single[x].append(y)
                    near.append({x});near[x].add(y)
                    # Some unselected bounding junction must have a controller
                    # that supports the partner in a boundary-boundary d pair.
                    need[y]=set().union(*(ctrl[e] for e in (prev[x],post[x]) if e not in J))
                    mixed.extend([(prv(x),y),(nxt(x),y)])
                if post[x] in J:
                    y=len(near)
                    jj[post[x]]=y
                    near.append({x,nxt(x)});near[x].add(y);near[nxt(x)].add(y)
                    need[y]=ctrl[post[x]]
                    mixed.extend([(prv(x),y),(nxt(nxt(x)),y)])
            assert len(near)==19-i
            blockers=[[] for _ in near]
            for x in V:
                row=start[x]+([jj[prev[x]]] if prev[x] in J else [])+single[x]
                row+=([jj[post[x]]] if post[x] in J else [])+end[x]
                for k,y in enumerate(row):
                    blockers[y].append((prv(x),nxt(x),set(row[:k]),set(row[k+1:])))
            def allowed(x,y):
                for a,b,L,R in blockers[x]:
                    first=L<=near[y]
                    last=R<=near[y]
                    if not (first or last) or (a==y and not first) or (b==y and not last):return False
                return True
            cand=core+mixed
            cand+=[(x,y) for x,y in combinations(range(8,len(near)),2)
                   if need[x]&near[y] and need[y]&near[x]]
            C={(x,y) for x,y in cand if allowed(x,y) and allowed(y,x)}
            cost=len(C)+2*i
            assert cost<=20
            if cost<20:
                hist['small']+=1;continue
            EE=[e for e in C if e[0]>=8]
            if any(not meet(e,f) for e,f in combinations(EE,2)):
                hist['cross']+=1;continue
            # Two pivot singles and a full ordinary jump.
            assert enc(D)=='030415162637'
            assert all(vv in D for vv in [(0,4),(3,7),(1,5),(2,6)])
            def stop(w,s,v):
                if pair(w,s) not in both:return False
                return any((s,x) in C and pair(x,y) in C for x in single[w] for y in single[v])
            assert stop(0,1,3) or stop(3,2,0), (D,M,J,dx,i,C)
            hist['radial']+=1
    return hist
total=Counter()
for D in trees():
    if not in_scope(D):continue
    total['orbits']+=1
    pre=ok=0
    for M,J in wrows(D):
        pre+=1;total['initial']+=1
        if forbidden(D,M,J):continue
        ok+=1;total['kept']+=1
        cc=bounds(D,M,J)
        total+=cc
        print(enc(D),enc(M),enc(J),cc['small'],cc['cross'],cc['radial'],flush=True)
    print('diameter',enc(D),'initial',pre,'kept',ok,flush=True)
print('total',sorted(total.items()))
