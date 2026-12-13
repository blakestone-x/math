"""Exact finite tests for mixed_v1. Run without -O.
No simulations; these are not a proof of any asymptotic estimate."""
from collections import Counter, defaultdict
from itertools import combinations, permutations, product
from math import comb, factorial as F
from fractions import Fraction as Q
from functools import lru_cache
from bisect import bisect_left as rank
if not __debug__:
    raise RuntimeError('Use Python with assertions enabled')

def sets(a,d):
    return (frozenset(s) for s in combinations(sorted(a),d))

def val(q,p):
    r=0
    while q%p==0:
        q//=p
        r+=1
    return r

def detect(A,Y,runs):
    """Canonical selected subset, two gap indices per point."""
    v,w=(len({v[j] for v in runs.values()}) for j in (0,1))
    if v+w!=len(A)+1:return None
    cells={runs[z] for z in A}
    if len(cells)!=len(A) or cells!={runs[z] for z in Y}:return None
    connected={next(iter(cells))}
    while True:
        new={pair for pair in cells if any(pair[0]==u or pair[1]==v for u,v in connected)}
        if new==connected:break
        connected=new
    if len(connected)<len(cells):return None
    # Enumerate all realized tuples in the actual orders, check activity.
    src=sorted(A)
    options=[[x for x in A|Y if runs[x]==runs[y]] for y in src]
    used=set()
    ways=0
    for t in product(*options):
        if any(x[0]>y[0] for x,y in zip(t,t[1:])):continue
        if any((src[i][1]<src[j][1])!=(t[i][1]<t[j][1])
               for i,j in combinations(range(len(t)),2)):continue
        ways+=1
        used.update(t)
    if used!=A|Y:return None
    assert 2<=ways<=2**len(Y)
    return len(A),len(Y),v,w,ways

def placements(S,Y):
    b=len(Y)
    for a in range(1,min(len(S),b)+1):
        for A in sets(S,a):
            F=S-A
            orders=[sorted(t[j] for t in F) for j in (0,1)]
            runs={x:tuple(rank(orders[j],x[j]) for j in (0,1)) for x in A|Y}
            shape=detect(A,Y,runs)
            if shape is None:continue
            # Independently test source recovery and both rank conditions.
            for y in Y:
                anchors=[x for x in A if runs[x]==runs[y]]
                assert len(anchors)==1
                x=anchors[0]
                for j in (0,1):
                    assert sum(min(x[j],y[j])<u[j]<max(x[j],y[j]) for u in S)<b
            yield shape

def templates():
    # Erase the fixed labels. Force nonempty runs by explicit cut gaps.
    hist=Counter()
    for b in range(1,4):
        for a in range(1,b+1):
            N=a+b
            cuts=[(l,r) for v in range(1,a+1)
                  for l in combinations(range(1,N),v-1)
                  for r in combinations(range(1,N),a-v)]
            for pi in permutations(range(N)):
                W=frozenset(enumerate(pi))
                for l,r in cuts:
                    runs={x:(sum(x[0]>=z for z in l),sum(x[1]>=z for z in r)) for x in W}
                    if len(set(runs.values()))!=a:continue
                    for A in sets(W,a):
                        key=detect(A,W-A,runs)
                        if key:hist[key]+=1
    totals=Counter()
    for (a,b,v,w,d),t in hist.items():
        totals[b,d]+=Q(t,F(v)*F(w))
    reference={(1,2):4,(2,3):42,(2,4):32,(3,4):480,(3,5):320,(3,6):864,(3,8):384}
    assert totals==reference
    print('active templates, sum of weights by cost and choices:',sum(hist.values()),
          {k:int(totals[k]) for k in sorted(totals)})
    return hist

def small(hist):
    placements_tested=masks=0
    for n in range(2,7):
        for b in range(1,min(n,4)):
            k=n-b
            observed=Counter()
            for pi in permutations(range(n)):
                W=frozenset(enumerate(pi))
                for Y in sets(W,b):
                    S=W-Y
                    hits=list(placements(S,Y))
                    assert len(hits)<=(2*b)**b
                    observed.update(hits)
                    placements_tested+=len(hits)
                    masks+=1
            predicted=Counter()
            for (a,B,v,w,d),count in hist.items():
                if B!=b or a>k:continue
                weight=Q(F(k)*F(b)*F(k-a),F(k+b)**2)*comb(k-a+1,v)*comb(k-a+1,w)
                predicted[a,b,v,w,d]=weight*count*F(n)*comb(n,b)
            assert observed==predicted
    print('host-mask checks of exact template counts, plantings:',masks,placements_tested)

def ranks():
    # Old and fresh order interleavings: every possible old y, both directions.
    params=words=side_tests=0
    for K in range(2,10):
        for N in range(1,9):
            for b in range(1,min(K,N,4)+1):
                sums=[[0,0] for _ in range(K)]
                for old in combinations(range(K+N),K):
                    # fresh points between old labels i and j: distance minus |i-j|
                    for i,j in combinations(range(K),2):
                        if old[j]-old[i]-(j-i)<b:
                            sums[i][1]+=1
                            sums[j][0]+=1
                    words+=1
                denominator=comb(K+N,K)
                for L,R in sums:
                    assert max(L,R)*(N+1)<=b*K*denominator
                    side_tests+=2
                params+=1
    print('rank lemma shapes, interleavings, directional checks:',params,words,side_tests)

def hybrid():
    # Two masks on a common host; m' common independent switches. The two
    # choices for each coordinate are fixed and tied values are excluded.
    S=frozenset([(20,20),(50,65),(80,45),(105,100)])
    T=frozenset([(20,20),(51,66),(80,45),(98,95)])
    switches=[((21,22),(8,85)),((52,19),(102,16)),((19,18),(7,48)),
              ((49,64),(90,87)),((53,69),(82,46)),((81,42),(60,7))]
    m=len(switches); size=2**m; index=range(m)
    for axis in (0,1):
        pts=list(S|T)+[u for pair in switches for u in pair]
        assert len({x[axis] for x in pts})==len(pts)
    @lru_cache(None)
    def kernel(A,Y,p):
        return sum(val(d,p) for a,b,v,w,d in placements(A,Y))
    def alphabet(A,p,b):
        values=[]; costs=[]
        for i in range(size):
            ys=[switches[j][(i>>j)&1] for j in index]
            cost=[0]*m;total=0
            for Y in combinations(index,b):
                q=kernel(A,frozenset(ys[j] for j in Y),p)
                for j in Y:cost[j]+=q
                total+=q
            values.append([1,1j,-1,-1j][total%4])
            costs.append(cost)
        for i in range(size):
            for j in index:
                ip=i^(1<<j)
                lhs=values[i]-values[ip]
                assert lhs.real**2+lhs.imag**2<=4*(costs[i][j]+costs[ip][j])**2
        assert len(set(values))>1
        return values
    # Values are Gaussian integers with small coordinates; the complex
    # arithmetic below stays exactly integral throughout (<2^16).
    lists=[[alphabet(A,p,b) for p,b in ((2,1),(3,2),(5,3))] for A in (S,T)]
    count=nonzero=0
    for f,g in product(*lists):
        left=2*(size*sum(x*y for x,y in zip(f,g))-sum(f)*sum(g))
        right=0
        for i in range(size):
            for j in range(size):
                mix=i
                for h in index:
                    change=(i^j)&(1<<h)
                    right+=(f[i]-f[i^change])*(g[mix]-g[mix^change])
                    mix^=change
                assert mix==j
                count+=1
        assert left==right
        nonzero+=int(left!=0)
    print('paired hybrid inputs, nonzero covariance identities:',count,nonzero)

if __name__=='__main__':
    small(templates())
    ranks()
    hybrid()
