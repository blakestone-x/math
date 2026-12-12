#!/usr/bin/env python3
"""Exact workload for rooted order-22 square completions before short-cycle/cut filters."""
from collections import Counter, defaultdict
from functools import lru_cache
from itertools import combinations, permutations, product
from time import monotonic

START = monotonic()
SECONDS = 15
TRIAL_BOUND = 1_500_000
trials = 0
XY_EDGES = tuple(combinations(range(6), 2))
XY_POS = {edge:i for i,edge in enumerate(XY_EDGES)}
XY_PERMS = tuple(permutations(range(6)))
RELABEL = {p:tuple(XY_POS[tuple(sorted((p[u],p[v])))] for u,v in XY_EDGES)
           for p in XY_PERMS}
SIX = tuple(tuple(combinations(range(6),d)) for d in range(3))
# First block joins A0=(0,1) to A2=(4,5).
BLOCK = ((), ((0,4),), ((0,4),(1,5)), ((0,4),(0,5)))
NAMES = "ESMT"

def charge():
    global trials
    trials+=1
    assert trials<=TRIAL_BOUND, "fixed-work cap reached"
    if trials%1024 == 1:
        assert monotonic()-START<SECONDS, "wall time cap reached"

def extras_relabel(mask, permutation):
    return sum(1<<RELABEL[permutation][i] for i in range(15) if mask>>i&1)

def extras_catalogue():
    """Visit all 15-bit choices but only generate orbits on new H representatives."""
    seen=set()
    reps=defaultdict(list)
    degrees=defaultdict(Counter)
    nbad=0
    for mask in range(1<<15):
        k=mask.bit_count()
        if not 1<=k<=5:
            continue
        a=[0]*6
        for i,(u,v) in enumerate(XY_EDGES):
            if mask>>i&1:
                a[u]|=1<<v
                a[v]|=1<<u
        dd=tuple(x.bit_count() for x in a)
        if max(dd)>3 or any(mask>>i&1 and a[u]&a[v] for i,(u,v) in enumerate(XY_EDGES)):
            nbad+=1
            continue
        degrees[k][tuple(sorted(dd))]+=1
        if mask in seen:
            continue
        orbit=set()
        aut=[]
        for p in XY_PERMS:
            a=extras_relabel(mask,p)
            orbit.add(a)
            if a==mask:
                aut.append(p)
        assert not orbit.intersection(seen) and len(orbit)*len(aut)==720
        seen.update(orbit)
        reps[k].append((mask,tuple(3-d for d in dd),tuple(aut),len(orbit)))
    assert len(seen)==sum(sum(d.values()) for d in degrees.values())
    assert len(seen)+nbad==sum(1 for m in range(1<<15) if 1<=m.bit_count()<=5)
    return reps,degrees

def square_perms():
    out=set()
    for shift, direction in product(range(4),(-1,1)):
        p=tuple((shift+direction*i)%4 for i in range(4))
        for flips in product(range(2),repeat=4):
            out.add(tuple(2*p[i]+(j^flips[i]) for i in range(4) for j in range(2)))
    assert len(out)==128
    return sorted(out)
ARM_PERMS=square_perms()

def arm_relabel(e,p):
    return tuple(sorted(tuple(sorted((p[u],p[v]))) for u,v in e))

def arm_classes():
    groups=[]
    for i in range(4):
        for j in range(i,4):
            edges=tuple(sorted(BLOCK[i]+tuple((u+2,v+2) for u,v in BLOCK[j])))
            assert edges==tuple(sorted(edges))
            degeneracy=Counter(u for uv in edges for u in uv)
            demand=tuple(2-degeneracy[u] for u in range(8))
            aut=tuple(p for p in ARM_PERMS if arm_relabel(edges,p)==edges)
            assert len(aut)>0 and 128%len(aut)==0
            groups.append((NAMES[i]+NAMES[j],edges,demand,aut))
    orbit_sizes=[128//len(aut) for _,_,_,aut in groups]
    assert sum(orbit_sizes)==121
    all_arms=set()
    for _,e,_,_ in groups:
        orbit={arm_relabel(e,p) for p in ARM_PERMS}
        assert not (all_arms & orbit)
        all_arms.update(orbit)
    assert len(all_arms)==121
    return groups

def cycles(p):
    done=set()
    out=[]
    for j in range(len(p)):
        if j in done:
            continue
        c=[]
        i=j
        while i not in done:
            c.append(i)
            done.add(i)
            i=p[i]
        assert i==j
        out.append(tuple(c))
    return out

def signatures(perms,cap):
    result={}
    for p in perms:
        c=cycles(p)
        assert all(cap[j]==cap[a[0]] for a in c for j in a)
        sig=tuple(sorted((len(ca),cap[ca[0]]) for ca in c))
        result.setdefault(sig,[0,p])[0]+=1
    assert sum(freq for freq,p in result.values())==len(perms)
    return result

def fixed_matrix(rows,cols,r,c):
    """Count fixed matrices: whole row cycle is determined by its first row."""
    rowCycles=cycles(r)
    choices=[]
    for orbit in rowCycles:
        layer=Counter()
        for initial in SIX[rows[orbit[0]]]:
            v=initial
            used=[0]*6
            for _ in orbit:
                for j in v:
                    used[j]+=1
                v=tuple(sorted(c[j] for j in v))
            if v==initial and all(a<=b for a,b in zip(used,cols)):
                layer[tuple(used)]+=1
        if not layer:
            return 0
        choices.append(tuple(layer.items()))
    choices.sort(key=len)
    @lru_cache(None)
    def count(i,remaining):
        charge()
        if i==len(choices):
            return int(not any(remaining))
        v=0
        for use,n in choices[i]:
            if all(a<=b for a,b in zip(use,remaining)):
                v+=n*count(i+1,tuple(b-a for a,b in zip(use,remaining)))
        return v
    return count(0,cols)

def labeled_matrix(rows,cols):
    """Independent ordinary DP: use rows one at a time, retaining column labels."""
    @lru_cache(None)
    def f(i,rem):
        charge()
        if i==len(rows):
            return int(not any(rem))
        result=0
        for pick in combinations(range(6),rows[i]):
            if all(rem[j] for j in pick):
                q=list(rem)
                for j in pick:
                    q[j]-=1
                result+=f(i+1,tuple(q))
        return result
    return f(0,cols)

def direct_small_audit(rows,cols,rp,cp,raw,col_orbits,matrix_orbits):
    """Independent exact direct orbit audit; only call at a small fixture."""
    matrices=[]
    def visit(i,left,R):
        charge()
        if i==8:
            if not any(left):
                matrices.append(R)
            return
        for chosen in SIX[rows[i]]:
            if all(left[j] for j in chosen):
                todo=list(left)
                for j in chosen:
                    todo[j]-=1
                visit(i+1,todo,R+(sum(1<<j for j in chosen),))
    visit(0,cols,())
    assert len(matrices)==raw<=2500
    def count_orbits(Rperm,Cperm):
        pending=set(matrices)
        total=0
        while pending:
            M=min(pending);total+=1
            image=set()
            for r,c in product(Rperm,Cperm):
                out=[0]*8
                for i in range(8):
                    out[r[i]]=sum(1<<c[j] for j in range(6) if M[i]>>j&1)
                image.add(tuple(out))
            assert image<=pending
            pending.difference_update(image)
        return total
    assert count_orbits((tuple(range(8)),),cp)==col_orbits
    assert count_orbits(rp,cp)==matrix_orbits

def main():
    extra,degrees=extras_catalogue()
    assert [sum(degrees[k].values()) for k in range(1,6)]==[15,105,435,1095,1647]
    assert [len(extra[k]) for k in range(1,6)]==[1,2,4,6,7]
    expected={
        "EE": (128,90291600,6019440,128800,1352),
        "ES": (16,98055900,1932960,139035,9805),
        "EM": (32,66774780,706500,94011,3658),
        "ET": (16,29758500,318100,42255,3360),
        "SS": (8,66774780,706500,94011,12178),
        "SM": (8,30785400,179700,43025,5879),
        "ST": (4,13772700,80700,19398,5529),
        "MM": (32,9631440,42840,13377,567),
        "MT": (8,4347000,19380,6090,946),
        "TT": (8,1962900,8760,2783,473),
    }
    print("six-extra labels by edge count",*[sum(degrees[k].values()) for k in range(1,6)])
    print("six-extra isotypes by edge count",*[len(extra[k]) for k in range(1,6)])
    result={}
    cache={}
    small_audits=0
    for name,arm,row,ra in arm_classes():
        rclass=signatures(ra,row)
        r0=tuple(range(8))
        c0=tuple(range(6))
        totals=[0,0,0,0]
        for M,col,ca,N in extra[len(arm)+1]:
            cclass=signatures(ca,col)
            n=labeled_matrix(row,col)
            den=len(ca)
            a,b=0,0
            for rkey,(nr,r) in rclass.items():
                for ckey,(nc,c) in cclass.items():
                    key=(rkey,ckey)
                    if key not in cache:
                        cache[key]=fixed_matrix(row,col,r,c)
                    v=cache[key]
                    b+=nr*nc*v
                    if r==r0:
                        a+=nc*v
                        if c==c0:
                            assert v==n
            assert a%den==0 and b%(den*len(ra))==0
            co,mo=a//den,b//(den*len(ra))
            assert mo<=co<=n
            if n<=1200 and small_audits<4:
                direct_small_audit(row,col,ra,ca,n,co,mo)
                small_audits+=1
            totals=[x+y for x,y in zip(totals,(N*n,n,co,mo))]
        assert (len(ra),*totals)==expected[name]
        result[name]=totals
        print(name,"arm stabilizer",len(ra),"labeled-X / H-isotype / column-orbit / full-orbit",*totals)
    assert (len(cache),trials,small_audits)==(1047,60824,4)
    assert tuple(sum(x[i] for x in result.values()) for i in range(4))==(412155000,10014880,582785,43747)
    print("totals",*(sum(x[i] for x in result.values()) for i in range(4)))
    print("fixed-type DP classes",len(cache),"recursive states",trials,"direct small audits",small_audits)
    assert monotonic()-START<SECONDS

if __name__ == "__main__":
    main()
