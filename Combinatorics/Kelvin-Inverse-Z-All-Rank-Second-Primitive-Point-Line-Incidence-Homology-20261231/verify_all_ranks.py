"""Exact modular top-homology rank test.

If point/line rank-selected complexes are CM over Q and F_p, their top
cycle dimensions agree by Euler characteristic. Full rank of the induced
map mod p therefore verifies surjectivity over Q on each tested fixture.
"""
import itertools
from functools import lru_cache


def sparse_rank(cols, p):
    basis = {}
    for col in cols:
        v = {k: x % p for k, x in col.items() if x % p}
        while v:
            k = min(v)
            a = v[k]
            if k not in basis:
                inv = pow(a, -1, p)
                basis[k] = {j: x * inv % p for j, x in v.items()}
                break
            for j, x in basis[k].items():
                t = (v.get(j, 0) - a*x) % p
                if t:
                    v[j] = t
                else:
                    v.pop(j, None)
    return len(basis)


def all_chains(F, ranks):
    if not ranks:
        yield ()
        return
    def visit(prefix, i):
        if i == len(ranks):
            yield prefix
            return
        for x in F[ranks[i]]:
            if not prefix or x & prefix[-1] == prefix[-1]:
                yield from visit(prefix+(x,), i+1)
    yield from visit((), 0)


def top_test(F, r, p=1009):
    # This also handles r=5, where the boundary is augmentation.
    points, lines = F[1], F[2]
    tops = list(all_chains(F, tuple(range(4, r))))
    if r < 5: raise ValueError("use rank >= 5")
    point_cols = []
    line_cols = []
    stack_cols = []
    for ch in tops:
        for q in points:
            if q & ch[0] == q:
                point_cols.append({(q,ch[:i]+ch[i+1:]):(-1)**i for i in range(len(ch))})
        for l in lines:
            if l & ch[0] == l:
                v = {(0,l,ch[:i]+ch[i+1:]):(-1)**i for i in range(len(ch))}
                line_cols.append(v)
                stack_cols.append({**v, **{(1,q,ch):1 for q in points if q&l==q}})
    rp=sparse_rank(point_cols,p)
    rl=sparse_rank(line_cols,p)
    # Fixture-independent identity rank(A|ker d_L) = rank(d_L,A)-rank(d_L).
    ra=sparse_rank(stack_cols,p)-rl
    hp=len(point_cols)-rp
    hl=len(line_cols)-rl
    if ra != hp:
        raise ValueError((r, len(tops), hp,hl,ra))
    # Euler-characteristic check on top homology dimensions, including augmentation.
    ecP,ecL=-len(points),-len(lines)
    ranks=tuple(range(4,r))
    for size in range(1,len(ranks)+1):
        for S in itertools.combinations(ranks,size):
            for ch in all_chains(F,S):
                ecP+=(-1)**(size-1)*sum(q&ch[0]==q for q in points)
                ecL+=(-1)**(size-1)*sum(l&ch[0]==l for l in lines)
    if ((-1)**(r-5)*ecP,(-1)**(r-5)*ecL)!=(hp,hl):
        raise ValueError((r,ecP,ecL,hp,hl))
    return len(tops),hp,hl,ra


def uniform(r,n):
    return {i:[sum(1<<j for j in S) for S in itertools.combinations(range(n),i)]
            for i in range(1,r)}


def represented(vectors,p,r):
    n=len(vectors)
    @lru_cache(None)
    def rank(mask):
        B={}
        for i,v in enumerate(vectors):
            if not mask>>i&1:continue
            v=list(v)
            for j,u in sorted(B.items()):
                c=v[j];v=[(a-c*b)%p for a,b in zip(v,u)]
            if any(v):
                j=next(i for i,x in enumerate(v) if x);c=pow(v[j],-1,p)
                B[j]=[(x*c)%p for x in v]
        return len(B)
    if rank((1<<n)-1)!=r:return None
    flats={k:[] for k in range(1,r)}
    for mask in range(1<<n):
        k=rank(mask)
        if k in flats and all(rank(mask|1<<i)>k for i in range(n) if not mask>>i&1):
            flats[k].append(mask)
    return flats


def main():
    count=0
    for r,n in [(5,5),(5,7),(6,6),(6,7),(6,8),(7,7),(7,8)]:
        ans=top_test(uniform(r,n),r)
        print('uniform',r,n,*ans,flush=True)
        count+=1
    # Nonuniform GF(2)-represented examples, intentionally with short circuits.
    for r,more in [(5,(3,7,12)),(6,(3,7,12)),(7,(3,7,12))]:
        vs=[1<<j for j in range(r)]+list(more)
        F=represented([tuple((v>>j)&1 for j in range(r)) for v in vs],2,r)
        ans=top_test(F,r)
        print('binary',r,more,*ans,flush=True)
        count+=1
    print('PASS',count,'exact top rank surjectivity tests')
if __name__=='__main__':main()
