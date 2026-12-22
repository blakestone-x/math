"""Exact counters for mesh statistics on the unique binary signed-cut tree."""
from collections import defaultdict, Counter
from itertools import combinations

MASKS = {
"S3": ("00","02","11","20","22"), "S4": ("01","10","12","21"),
"S6": ("00","02","20","22"), "S7": ("11",), "S8": (),
"S15–S16": ("10","12"), "S81–S84": ("00","11","12","20"),
"S85–S88": ("00","11","20"), "S89–S92": ("00","12","20"),
"S93–S96": ("00","20"), "S97–S100": ("01","10","11","21"),
"S101–S104": ("01","10","21"), "S105–S108": ("10","11"),
"S109–S112": ("10",),
}
def mask(cells): return frozenset((int(x[0]),int(x[1])) for x in cells)
def setup(R, pattern=(1,2)):
    k=len(pattern)
    spans=[]
    for i in range(k):
        for j in range(i+1,k+1):
            lo=min(pattern[i:j])-1; r=j-i
            if max(pattern[i:j])-1-lo!=r-1:continue
            S=frozenset((a-i,b-lo) for a,b in R if i<=a<=j and lo<=b<=lo+r)
            spans.append((i,j,lo,r,S,tuple(x-lo for x in pattern[i:j])))
    idx={(i,j):v for v,(i,j,lo,r,S,p) in enumerate(spans)}
    full=idx[0,k]
    transitions={}
    for sign in (1,-1):
        ops=[]
        for i,j,lo,r,S,p in spans:
            terms=[]
            for a in range(r+1):
                b=r-a
                if a and b:
                    if sign==1 and max(p[:a])>=min(p[a:]):continue
                    if sign==-1 and min(p[:a])<=max(p[a:]):continue
                    terms.append((idx[i,i+a],idx[i+a,j]))
                elif a==0:
                    corner=(0,0) if sign==1 else (0,r)
                    if corner not in S:terms.append((None,idx[i,j]))
                else:
                    corner=(r,r) if sign==1 else (r,0)
                    if corner not in S:terms.append((idx[i,j],None))
            ops.append(terms)
        transitions[sign]=ops
    leaf=tuple(int(r==1) for i,j,lo,r,S,p in spans)
    return spans,full,transitions,leaf

def join(ops,a,b,cap=None):
    out=tuple(sum((a[i] if i is not None else 1)*(b[j] if j is not None else 1) for i,j in terms) for terms in ops)
    return out if cap is None else tuple(min(cap,x) for x in out)

def literal(p, pattern, R):
    cnt=0;k=len(pattern)
    for inds in combinations(range(len(p)),k):
        vals=[p[i] for i in inds]
        if tuple(1+sum(t<v for t in vals) for v in vals)!=pattern:continue
        if any((sum(i<j for i in inds),sum(v<p[j] for v in vals)) in R for j in range(len(p)) if j not in inds):continue
        cnt+=1
    return cnt

def perms(n):
    H={1:{0:{(1,)},1:set(),-1:set()}}
    for m in range(2,n+1):
        H[m]={0:set(),1:set(),-1:set()}
        for i in range(1,m):
            for s in (1,-1):
                for a in H[i][0]|H[i][-s]:
                    for b in set.union(*H[m-i].values()):
                        if s==1:p=a+tuple(x+i for x in b)
                        else:p=tuple(x+m-i for x in a)+b
                        assert p not in H[m][s]
                        H[m][s].add(p)
    return H

def dist(n,pattern,R,cap=None):
    spans,full,T,leaf=setup(R,pattern)
    H={1:{0:Counter({leaf:1}),1:Counter(),-1:Counter()}}
    for m in range(2,n+1):
        H[m]={0:Counter(),1:Counter(),-1:Counter()}
        for i in range(1,m):
            for s in (1,-1):
                A=H[i][0]+H[i][-s]
                B=H[m-i][0]+H[m-i][1]+H[m-i][-1]
                for a,c in A.items():
                    for b,d in B.items():
                        H[m][s][join(T[s],a,b,cap)]+=c*d
    out={}
    for m,h in H.items():
        o=Counter()
        for a,c in (h[0]+h[1]+h[-1]).items():o[a[full]]+=c
        out[m]=o
    return out

def reachable(pattern,R,cap):
    spans,full,T,leaf=setup(R,pattern)
    states={0:{leaf},1:set(),-1:set()}
    while True:
        new={0:{leaf},1:set(states[1]),-1:set(states[-1])}
        for s in (1,-1):
            for a in states[0]|states[-s]:
                for b in set.union(*states.values()):
                    new[s].add(join(T[s],a,b,cap))
        if new==states:break
        states=new
    return states, full
def main():
    H=perms(7)
    for name,cells in MASKS.items():
        R=mask(cells); ds=dist(7,(1,2),R)
        for n in range(1,8):
            exact=Counter(literal(p,(1,2),R) for p in set.union(*H[n].values()))
            assert ds[n]==exact,(name,n,ds[n],exact)
        s,ix=reachable((1,2),R,1)
        small=[ds[n][0] for n in range(1,8)]
        print(name, "reachable",sum(map(len,s.values())), "avoid",small)
    # More general tests; bounded number of patterns and masks sampled exactly.
    import random
    from itertools import permutations
    rng=random.Random(2258)
    for k in (1,3,4):
        for i in range(5):
            p=tuple(rng.sample(range(1,k+1),k))
            R=frozenset((a,b) for a in range(k+1) for b in range(k+1) if rng.randrange(4)==0)
            ds=dist(6,p,R)
            for n in range(1,7):
                exact=Counter(literal(q,p,R) for q in set.union(*H[n].values()))
                assert ds[n]==exact,(p,R,n)
    print("PASS all 14 distributions through n=7 and 15 general tests through n=6")
if __name__=="__main__":main()
