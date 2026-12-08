"""Certified subset-tail bounds by rejecting one-swap noncanonical embeddings."""
from functools import lru_cache
from itertools import combinations, permutations
from math import comb
from candidates import PARENT, N, perm
from time import perf_counter

def parent_score_table():
    # The rotations in the pinned exact row-29 edge-11 replay. Here indexed
    # by the first value of the row-29 word, then by its actual cut index.
    old=tuple(x for x in PARENT if x!=29)
    records=((0,11,382856256),(24,15,382327803),(17,22,381763508),
    (7,4,381126437),(13,26,380462644),(25,14,380314071),(1,10,379921240),
    (8,3,379807579),(14,25,379399600),(16,23,379016020),(27,12,378124798),
    (23,16,377574427),(2,9,377569089),(18,21,377548988),(9,2,377445941),
    (26,13,376411187),(15,24,376027275),(12,27,374420084),(19,20,373980504),
    (22,17,373908703),(6,5,373066179),(20,19,372841571),(21,18,372687109),
    (5,6,372006399),(11,28,371616559),(11,0,370588442),(4,7,369816490),
    (10,1,368776024),(3,8,368204215))
    byvalue={old[c] if g else 29:s for c,g,s in records}
    return [byvalue[x] for x in PARENT]

class BDD:
    def __init__(self, n):
        self.n = n
        self.nodes = [(n,0,0),(n,1,1)]
        self.unique = {}
        self.cache = {}
    def mk(self,v,lo,hi):
        if lo==hi:
            return lo
        key=(v,lo,hi)
        z=self.unique.get(key)
        if z is None:
            z=len(self.nodes)
            self.nodes.append(key)
            self.unique[key]=z
        return z
    def either(self,a,b):
        if a==1 or b==1: return 1
        if not a or a==b: return b
        if not b: return a
        if a>b: a,b=b,a
        key=(a,b)
        if key in self.cache: return self.cache[key]
        x,al,ah=self.nodes[a];y,bl,bh=self.nodes[b]
        if x<y: v=x;bl=bh=b
        elif y<x: v=y;al=ah=a
        else: v=x
        z=self.mk(v,self.either(al,bl),self.either(ah,bh))
        self.cache[key]=z
        return z
    def add(self,root,ones,zeros):
        assert not ones&zeros
        p=ones|zeros
        z=1
        while p:
            v=p.bit_length()-1
            bit=1<<v
            z=self.mk(v,0,z) if ones&bit else self.mk(v,z,0)
            p^=bit
        return self.either(root,z)
    def poly(self,root):
        """Count satisfying masks by cardinality exactly."""
        @lru_cache(maxsize=None)
        def binomial(d):
            return tuple(comb(d,j) for j in range(d+1))
        @lru_cache(maxsize=None)
        def count(node):
            if node<2: return (node,)
            v,lo,hi=self.nodes[node]
            result=[0]*(self.n-v+1)
            for b,z in enumerate((lo,hi)):
                child=count(z)
                free=binomial(self.nodes[z][0]-v-1)
                for i,t in enumerate(child):
                    if t:
                        for j,u in enumerate(free):
                            result[i+j+b]+=t*u
            return tuple(result)
        head=binomial(self.nodes[root][0])
        tail=count(root)
        result=[0]*(self.n+1)
        for i,t in enumerate(tail):
            for j,u in enumerate(head):
                result[i+j]+=t*u
        return result

def tails(q, cap=5, order="value"):
    """Return upper bounds by number of older selected values, new max fixed."""
    n=len(q)
    vorder=list(range(1,n)) if order=="value" else [x for x in q if x!=n]
    coord={x:i for i,x in enumerate(vorder+[n])}
    pos={x:i for i,x in enumerate(q)}
    bits={x:1<<coord[x] for x in q}
    events=set()
    for a in range(1,n):
        for b in range(a+1,n+1):
            lo,hi=sorted((pos[a],pos[b]))
            exclude=bits[a]
            for x in q[lo+1:hi]:
                exclude|=bits[x]
            for x in range(a+1,b):
                exclude|=bits[x]
            if exclude&bits[n] or exclude.bit_count()>cap: continue
            include=bits[b] if b!=n else 0
            events.add((include,exclude))
    diagram=BDD(n-1)
    root=0
    for ones,zeros in sorted(events,key=lambda e:((e[0]|e[1]).bit_count(),e)):
        root=diagram.add(root,ones,zeros)
    reject=diagram.poly(root)
    return [comb(n-1,k)-r for k,r in enumerate(reject)], len(events), len(diagram.nodes)

def inclusion_tails(q, cap=5):
    """Independent exact enumeration of cube intersections (few cubes only)."""
    n = len(q)
    by_value = {value: position for position,value in enumerate(q)}
    cubes = set()
    for a,b in combinations(range(1,n+1),2):
        lo,hi=sorted((by_value[a],by_value[b]))
        banned=frozenset(q[lo+1:hi])|frozenset(range(a,b))
        if n not in banned and len(banned)<=cap:
            required=frozenset({b}) if b<n else frozenset()
            cubes.add((required,banned))
    loss=[0]*n
    for k in range(1,len(cubes)+1):
        for subset in combinations(cubes,k):
            required=frozenset().union(*(pair[0] for pair in subset))
            banned=frozenset().union(*(pair[1] for pair in subset))
            if required&banned:
                continue
            free=n-1-len(required|banned)
            for j in range(free+1):
                loss[len(required)+j]+=(-1)**(k+1)*comb(free,j)
    return [comb(n-1,k)-v for k,v in enumerate(loss)],len(cubes)

def patterns(q):
    out=[set() for _ in range(len(q)+1)]
    for s in range(1<<len(q)):
        subseq=tuple(x for i,x in enumerate(q) if s&(1<<i))
        ranks={x:i for i,x in enumerate(sorted(subseq))}
        out[len(subseq)].add(tuple(ranks[x] for x in subseq))
    return out

def literal_unblocked(q, cap):
    n=len(q)
    pos={x:i for i,x in enumerate(q)}
    count=[0]*n
    for mask in range(1<<(n-1)):
        selected={n}|{v for v in range(1,n) if mask&(1<<(v-1))}
        rejected=False
        for b in selected:
            for a in range(1,b):
                if a in selected: continue
                interval={v for v in q if
                    min(pos[a],pos[b])<pos[v]<max(pos[a],pos[b]) or a<v<b}
                if len(interval)+1<=cap and not interval&selected:
                    rejected=True
                    break
            if rejected: break
        if not rejected:
            count[mask.bit_count()]+=1
    return count

def small_audit():
    checked=0
    for n in range(2,7):
        for p in permutations(range(1,n)):
            parent=patterns(p)
            for g in range(n):
                q=p[:g]+(n,)+p[g:]
                a=tails(q,5)[0]
                assert a==tails(q,5,"position")[0]==literal_unblocked(q,5),q
                h=patterns(q)
                for k,ub in enumerate(a):
                    assert len(h[k+1]-(parent[k+1] if k+1<len(parent) else set()))<=ub,(q,k)
                    checked+=1
    print("small literal shadow comparisons",checked)

if __name__=="__main__":
    import argparse
    ap=argparse.ArgumentParser()
    ap.add_argument("mode",choices=["audit","scan"])
    ap.add_argument("--cap",type=int,default=5)
    ap.add_argument("--target",type=int,default=768_000_000)
    ap.add_argument("--cuts",type=int,nargs="*",default=list(range(N)))
    args=ap.parse_args()
    if args.mode=="audit":
        small_audit()
    else:
        parent_scores=parent_score_table()
        alive=[]; retired=0
        t0=perf_counter()
        for c in args.cuts:
            for g in range(N+1):
                h,ev,bd=tails(perm(c,g),args.cap)
                score=parent_scores[c]+sum(h)
                if score<args.target:
                    retired+=1
                else:
                    alive.append((score,c,g))
                print(c,g,score,ev,bd,flush=True)
        print("retired",retired,"survived",len(alive),"seconds",perf_counter()-t0,
              "largest upper",sorted(alive,reverse=True)[:15])
