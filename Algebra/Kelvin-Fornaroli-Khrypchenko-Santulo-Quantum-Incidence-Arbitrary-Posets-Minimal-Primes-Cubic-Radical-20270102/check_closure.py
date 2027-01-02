"""Independent exhaustive finite checks for rectangle closure and multidegree table."""
from functools import lru_cache
from itertools import combinations, permutations
from collections import defaultdict
import json
def check_closure(n):
    cells=[(i,j) for i in range(n) for j in range(n)]
    idx={x:1<<(x[0]*n+x[1]) for x in cells}
    rules=[(idx[(i,l)]|idx[(k,j)],idx[(i,j)]|idx[(k,l)]) for i,k in combinations(range(n),2) for j,l in combinations(range(n),2)]
    @lru_cache(None)
    def direct(mask):
        orig=mask
        while True:
            nxt=mask
            for trigger,add in rules:
                if mask&trigger==trigger:nxt|=add
            if nxt==mask:return nxt
            mask=nxt
    def formula(mask):
        active=[x for x in cells if mask&idx[x]]
        out=0
        for i in {i for i,j in active}:
            L=min(j for k,j in active if k>=i)
            H=max(j for k,j in active if k<=i)
            for j in {j for k,j in active}:
                if L<=j<=H:out|=idx[(i,j)]
        return out
    for mask in range(1<<(n*n)):
        assert direct(mask)==formula(mask),(n,mask,direct(mask),formula(mask))
    return 1<<(n*n)

# Coeffs as polynomial in kappa encoded (column permutation, power)
@lru_cache(None)
def normalize(w):
    for p in range(len(w)-1):
        a,b=w[p],w[p+1]
        if a[0]>b[0]:
            base=w[:p]+(b,a)+w[p+2:]
            out=defaultdict(int,normalize(base))
            if b[1]<a[1]:
                corr=w[:p]+((b[0],a[1]),(a[0],b[1]))+w[p+2:]
                for (s,k),v in normalize(corr).items():out[(s,k+1)]+=v
            return dict(out)
    return {(tuple(j for i,j in w),0):1}
def words():
    ret={}
    for sigma in [(0,1,2),(2,1,0)]:
        for roworder in permutations(range(3)):
            w=tuple((r,sigma[r]) for r in roworder)
            d=normalize(w)
            ret[''.join(map(str,sigma))+'/'+''.join(map(str,roworder))]={f"{''.join(map(str,s))}*k^{k}":v for (s,k),v in sorted(d.items())}
    assert ret['012/210']['210*k^1']==1 and ret['012/210']['210*k^3']==1
    return ret

if __name__=='__main__':
    print(json.dumps({"status":"PASS","closure_diagrams":sum(check_closure(n) for n in (1,2,3,4)),"center_containing_words":words()},indent=2))
