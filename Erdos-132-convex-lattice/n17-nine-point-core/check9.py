from collections import Counter
from itertools import combinations, product
from multiprocessing import Pool
from functools import lru_cache
from time import monotonic
import fewdist as fd
import fifteen as ff
from radial import radical_viable,radical_exact
from fourteen import candidates, sqrt_in_field, rat_sqrt, normal, line_row

def special_k4(K,b):
    # A repeated triple fixes its circumcenter. Otherwise some radius is old.
    # With a repeated new radius use one old circle and the new pair's bisector.
    # With no repeated new radius use two old circles.
    P=K.points; old=K.distances()
    good={}; irr=set(); seen=set(P)
    def put(y):
        if y in seen: return
        seen.add(y)
        new=frozenset(K.d2(y,p) for p in P)-old
        if 7-len(old)<=len(new)<=b: good[y]=new
    def cut(L,u,r):
        a,z,c=L
        if a: p=(c/a,0*c); e=(-z/a,1+0*c)
        else: p=(0*c,c/z); e=(1+0*c,-a/z)
        norm=K.dot(e,e)
        w=(u[0]-p[0],u[1]-p[1])
        t=K.dot(w,e)/norm
        f=(p[0]+t*e[0],p[1]+t*e[1])
        h=(r-K.d2(f,u))/norm
        if h==0: put(f)
        elif isinstance(h,fd.Alg): irr.add((f,e,h))
        elif h>0:
            q=rat_sqrt(h)
            if q is None: irr.add((f,e,h))
            else:
                for s in (-q,q): put((f[0]+s*e[0],f[1]+s*e[1]))
    z=next(iter(old))*0
    for T in combinations(range(9),3):
        if not K.collinear(*(P[t] for t in T)): put(fd._locate(K,T,z,z,z))
    for i,j in combinations(range(9),2):
        u,v=P[i],P[j]
        L=ff._bisector(K,u,v)
        for t in range(9):
            if t not in (i,j):
                for r in old: cut(L,P[t],r)
        for r,s in product(old,repeat=2): cut(line_row(K,u,v,r,s),u,r)
    return good,irr

def ir_count(K,item):
    f,e,h=item; d=K.dot(e,e); old=K.distances()
    vals=set()
    for p in K.points:
        w=(f[0]-p[0],f[1]-p[1])
        a,b=K.dot(w,w)+h*d,2*K.dot(e,w)
        if b or a not in old: vals.add((a,b))
    return len(vals)

def check(sol,need=8):
    K=fd.place(sol.pattern,sol.lengths); old=K.distances(); k=len(old); b=8-k
    try: good,irr=fd.candidate_points(K,b),[]
    except ValueError as e:
        if "points are collinear" not in str(e): raise
        good,irr=(special_k4(K,b) if k==4 else candidates(K,b))
    if k<=3: raise ValueError("Unexpected small core")
    F=sol.field; rs=sol.embeddings
    radicals=[]
    for f,e,h in irr:
        if F is not None and not any(F.sign(h,j)>0 for j in rs): continue
        r=sqrt_in_field(h,F)
        if r is None:
            if 7-k<=ir_count(K,(f,e,h))<=b: radicals.append((f,e,h))
        else:
            for sz in (-r,r):
                y=(f[0]+sz*e[0],f[1]+sz*e[1])
                if y not in K.points:
                    new=frozenset(K.d2(y,p) for p in K.points)-old
                    if 7-k<=len(new)<=b: good[y]=new
    good={p:q for p,q in good.items() if 7-k<=len(q)<=b}
    pts=list(good); mask=list(good.values())
    edge={}
    # Pair memoization is just an optimization, never a geometric prune.
    def d(i,j):
        if (i,j) not in edge: edge[i,j]=K.d2(pts[i],pts[j])
        return edge[i,j]
    tested=0; outcomes=Counter(); bad=[]
    def walk(first,keep,new):
        nonlocal tested
        if len(keep)==need:
            tested+=1
            C=Counter(K.d2(p,q) for p,q in combinations([*K.points,*[pts[i] for i in keep]],2))
            rare=sum(v<=17 for v in C.values())
            assert sum(C.values())==136 and len(C)<=8
            outcomes[len(C),rare]+=1
            if rare==1: bad.append((keep,list(C.values())))
            return
        for j in range(first,len(pts)-(need-len(keep)-1)):
            nq=new|mask[j]
            if len(nq)>b: continue
            nq=nq|({d(i,j) for i in keep}-old)
            if len(nq)<=b: walk(j+1,keep+[j],nq)
    walk(0,[],frozenset())
    remaining=radical_viable(K,F,rs,good,radicals,b,need) if radicals else None
    print("radial check", len(radicals), bool(remaining),flush=True) if radicals else None
    if remaining is not None:
        other, witness=radical_exact(K,F,rs,good,radicals,b,need)
        print("radical placements",other,witness,flush=True)
        outcomes.update(other); tested+=sum(other.values()); bad+=witness
    return k,len(good),len(radicals),tested,outcomes,bad

def one(i):
    return [(i,j,len(s.embeddings),*check(s)) for j,s in enumerate(S[i] or []) if s.embeddings]

if __name__=='__main__':
    import sys,json
    from pathlib import Path
    t=monotonic()
    P=ff.load_L9()
    S=ff.solve_all(P,'fifteen/solutions9.json')
    assert len(P)==len(S)==635
    print("flex",[i for i,p in enumerate(S) if p is None],flush=True)
    with Pool(int(sys.argv[1]) if len(sys.argv)>1 else 8) as pool:
        rows=[]
        for idx,group in enumerate(pool.imap_unordered(one,range(len(S)))):
            rows+=group
            for row in group:
                if row[8]: print("UNRESOLVED",row,flush=True)
            if idx%50==0: print(idx,len(rows),round(monotonic()-t,2),flush=True)
    outcomes=Counter()
    for row in rows: outcomes.update(row[7])
    print("Summary",len(rows),sum(x[2] for x in rows),sum(x[5] for x in rows),sum(x[6] for x in rows),outcomes,flush=True)
    assert not any(x[8] for x in rows)
