"""Small exact diagnostics for the balance bound, not a proof."""
from itertools import permutations, product
from random import Random
from math import log2

def rank_points(points):
    xs = {x:i for i,x in enumerate(sorted({x for x,y,c in points}))}
    ys = {y:i for i,y in enumerate(sorted({y for x,y,c in points}))}
    return [(xs[x],ys[y],c) for x,y,c in points],len(xs),len(ys)

def solve(points):
    points,nx,ny = rank_points(points)
    constraints=[]
    for i,(x,y,c) in enumerate(points):
        for X,Y,C in points[:i]:
            if c!=C:
                a,b=sorted((x,X));l,r=sorted((y,Y))
                constraints.append(((1<<r)-(1<<l),a,b-1))
    constraints.sort(key=lambda q:q[-1])
    opt=len(points)*2
    pairs=set()
    for H in range(1<<max(0,ny-1)):
        h=H.bit_count()
        if h>opt: continue
        prev=-1;v=0
        for Y,l,r in constraints:
            if Y&H: continue
            if l>r: break
            if prev<l:
                prev=r;v+=1
        else:
            if h+v<opt:
                opt=h+v;pairs=set()
            if h+v==opt: pairs.add((h,v))
    s=min(min(h,v) for h,v in pairs)
    return opt,s,{(h,v) for h,v in pairs if min(h,v)==s},nx,ny

def brute(points):
    points,nx,ny=rank_points(points)
    pair=[]
    for i,(x,y,c) in enumerate(points):
        for X,Y,C in points[:i]:
            if c!=C:
                a,b=sorted((x,X));l,r=sorted((y,Y))
                pair.append(((1<<r)-(1<<l),(1<<b)-(1<<a)))
    opt=2*len(points);counts=set()
    for H in range(1<<max(0,ny-1)):
        for V in range(1<<max(0,nx-1)):
            h=H.bit_count();v=V.bit_count()
            if h+v>opt or not all(H&a or V&b for a,b in pair): continue
            if h+v<opt: opt=h+v;counts=set()
            counts.add((h,v))
    s=min(min(h,v) for h,v in counts)
    return opt,s,{(h,v) for h,v in counts if min(h,v)==s},nx,ny

def check(points,full=False):
    out=solve(points)
    if full: assert out==brute(points),(points,out,brute(points))
    opt,s,cnts,nx,ny=out
    n=len(points)
    dx=n-nx;dy=n-ny
    gaps=[]
    for h,v in cnts:
        if h<=v:
            gaps.append(2*n+dx+dy-5*h-v)
        if v<=h:
            gaps.append(2*n+dx+dy-5*v-h)
    assert min(gaps)>=0,(points,out,gaps)
    return min(gaps),s

def main():
    count=0;brutes=0;min_slack=10**9;max_ratio=(0,1)
    for n in range(1,7):
        for p in permutations(range(n)):
            for c in range(1<<max(0,n-1)): # fix last color 0 by color symmetry
                points=[(i,p[i],(c>>i)&1) for i in range(n)]
                gap,s=check(points,n<=4);count+=1;brutes+=n<=4;min_slack=min(min_slack,gap)
                if s*max_ratio[1]>max_ratio[0]*n:max_ratio=(s,n)
        print('GP complete n=',n, 'cumulative',count,flush=True)
    print('GP min slack',min_slack,'max s/n',max_ratio,'brute crosschecks',brutes)
    random=Random(20261230);count=0;min_slack=10**9
    for n in range(2,11):
        for _ in range(200):
            gx=random.randrange(1,n+1);gy=random.randrange(1,n+1)
            while gx*gy<n:
                gx=random.randrange(1,n+1);gy=random.randrange(1,n+1)
            raw=random.sample(list(product(range(gx),range(gy))),n)
            points=[(x,y,random.randrange(2)) for x,y in raw]
            gap,s=check(points,n<=4);count+=1;min_slack=min(min_slack,gap)
    print('random weak order cases',count,'min slack',min_slack)
    base=[(1,3,0),(3,1,0),(4,7,0),(6,5,0),(8,10,0),(10,8,0),(2,2,1),(5,4,1),(7,6,1),(9,9,1)]
    assert solve(base)[:2]==(6,3)
    print('source ten-point lower example',solve(base)[:3])
    assert 27*100000**3 < 4*188989**3
    assert 200**200 < 2**186*69**69*131**131
    assert 2**93*100000**100 < 190528**100
    print('three exact integer entropy certificates passed')
    grid_diagnostic(random)

def grid_diagnostic(random):
    accepted=cycles=branches=0
    for _ in range(30000):
        w,h=random.randrange(1,9),random.randrange(1,9)
        z={(x,y):(random.randrange(2),random.randrange(1,4))
           for x in range(w) for y in range(h) if random.random()<.85}
        if not z: continue
        by=[[] for _ in range(w+h-2)]
        for u,(c,m) in z.items():
            x,y=u
            for v,i in [((x+1,y),x),((x,y+1),w-1+y)]:
                if v in z and c!=z[v][0]:by[i].append((u,v))
        if any(not b for b in by):continue
        accepted+=1
        A=[];D=[];extra=[];ordinary=[]
        for b in by:
            heavy=[(u,v) for u,v in b if z[u][1]>1 or z[v][1]>1]
            q=random.choice(heavy or b);A.append(q)
            if not heavy and len(b)>1:
                r=random.choice([r for r in b if r!=q]);D.append(q);D.append(r);extra.append(r)
            else:ordinary.append(q)
        F=A+extra
        def comps(edges):
            adj={u:[] for u in z}
            for u,v in edges:adj[u].append(v);adj[v].append(u)
            ids={};k=0
            for u in z:
                if u in ids:continue
                ids[u]=k;todo=[u]
                for x in todo:
                    for v in adj[x]:
                        if v not in ids:ids[v]=k;todo.append(v)
                k+=1
            return ids,k
        _,k=comps(F)
        mu=len(F)-len(z)+k;t=len(z)-len(A)
        assert 2*mu<=len(extra)<=2*(t-k)
        cycles+=mu
        # Every ordinary edge independently passes bridge deletion.
        for q in ordinary:
            assert comps([r for r in F if r!=q])[1]==k+1
        ids,J=comps(D);Q={i:set() for i in range(J)}
        for u,v in ordinary:
            a,b=ids[u],ids[v];assert a!=b and b not in Q[a]
            Q[a].add(b);Q[b].add(a)
        assert len(ordinary)==J-k
        _,cid_count=comps(F)
        counts={}
        for u,v in ids.items():counts[v]=counts.get(v,0)+1
        for u,(c,m) in z.items():
            if m>1:
                assert counts[ids[u]]==1
                assert len(Q[ids[u]])==sum(u in q for q in A)
        visited=set()
        for j in Q:
            if j in visited:continue
            todo=[j];visited.add(j)
            for a in todo:
                for b in Q[a]:
                    if b not in visited:visited.add(b);todo.append(b)
            assert sum(len(Q[a])==1 for a in todo)<=4
            branches+=sum(max(0,len(Q[a])-2) for a in todo)
        M=sum(sum(z[u][1]*z[v][1] for u,v in b)>=2 for b in by)
        e=sum(m-1 for c,m in z.values())
        assert M<=2*e+2*t
    print('random occupied grid witnesses',accepted,'cycle-rank sum',cycles,'contracted degree excess sum',branches)

if __name__=='__main__':
    main()
