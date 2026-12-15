"""Three equal displacements in an induced P7: missing global rank 2 (3148)."""
from collections import Counter
from functools import lru_cache
from itertools import combinations
from math import isqrt

if not __debug__:
    raise RuntimeError("Enable assertions.")

S = 1 << 32
ONE = (S,S)

# Endpoints are integers representing multiples of 1/S.
def add(x,y):
    return x[0]+y[0],x[1]+y[1]

def sub(x,y):
    return x[0]-y[1],x[1]-y[0]

def twice(x):
    return 2*x[0],2*x[1]

def mul(x,y):
    a,b = x
    c,d = y
    w = (a*c,a*d,b*c,b*d)
    return min(w)//S,-(-max(w)//S)

def sq(x):
    a,b=x
    return (0 if a<=0<=b else min(a*a,b*b)//S,-(-max(a*a,b*b)//S))

def div(x,y):
    assert y[0]>0
    return mul(x,(S*S//y[1],-(-S*S//y[0])))

def sqrt(x):
    assert x[1]>=0
    return isqrt(max(0,x[0])*S),isqrt(x[1]*S)+1

def times(x,k):
    return k*x[0],k*x[1]

def too_many(E):
    # For each strictly separated predecessor, one rank step is needed
    # for every factor of four in squared length, rounded up.
    done = []
    for low,high in sorted(set(E),key=lambda w:(w[1],w[0])):
        if high<=0:
            return True  # no positive length possible
        rank = 1
        for end,prior in done:
            if end>=low:
                break
            step = 1
            z = 4*end
            while z<low:
                z *= 4
                step += 1
            rank = max(rank,prior+step)
            if rank>=12:
                return True
        done.append((high,rank))
    return False

ZERO = (0,0)
CAP = 577*S//1000

def inter(a,b):
    return max(a[0],b[0]),min(a[1],b[1])

def bad(a):
    return a[0]>a[1]

@lru_cache(5000)
def root(k,p):
    # H(p/S,q/S)=k/S.  Choose the smaller root in [0,CAP].
    c0 = k*(S*S+p*p)
    a = 8*S*p*p+c0
    b = 8*S*p*S*S
    c = c0*S*S
    if a*CAP*CAP-b*CAP+c>0:
        return None
    s = isqrt(b*b-4*a*c)
    return max(0,(b-s-1)//(2*a)), min(CAP,-(-(b-s)//(2*a)))

def complement(K,T):
    low = root(K[0],T[1])
    if low is None:
        return None
    high = root(K[1],T[0])
    return low[0], CAP if high is None else high[1]

@lru_cache(5000)
def cs(T):
    # cos and sin of the full angle
    p,q = T
    u,v = S*S+p*p,S*S+q*q
    return ((S*(S*S-q*q)//v,-(-S*(S*S-p*p)//u)),
            (2*S*S*p//u,-(-2*S*S*q//v)))

@lru_cache(5000)
def half(T):
    # cos and sin of the half angle
    p,q = T
    u,v = S*S+p*p,S*S+q*q
    return ((isqrt(S**4//v),isqrt(S**4//u)+1),
            (isqrt(S*S*p*p//u),isqrt(S*S*q*q//v)+1))

def cmul(x,y):
    a,b = x
    c,d = y
    return sub(mul(a,c),mul(b,d)),add(mul(b,c),mul(a,d))

def cadd(x,y):
    return add(x[0],y[0]),add(x[1],y[1])

def csub(x,y):
    return sub(x[0],y[0]),sub(x[1],y[1])

def cmulr(x,a):
    return mul(x[0],a),mul(x[1],a)

def dist(x,y):
    a,b = csub(x,y)
    return add(sq(a),sq(b))

@lru_cache(5000)
def side2(x):
    return times(sq(half(x)[1]),4)

@lru_cache(5000)
def side4(x,y,z):
    co = cmul(cmul(half(x),cs(y)),half(z))[0]
    cross = times(mul(mul(half(x)[1],half(z)[1]),co),8)
    return add(add(side2(x),side2(z)),cross)

def side6(ts,p,q):
    x,y,z,v,u = ts
    co = cmul(cmul(cmul(cmul(half(x),cs(y)),cs(z)),cs(v)),half(u))[0]
    cross = times(mul(mul(half(x)[1],half(u)[1]),co),8)
    return add(sub(add(p,q),side2(z)),cross)

@lru_cache(5000)
def damage(x,y):
    c = mul(x,y)
    return div(times(mul(c,sub(ONE,c)),8),mul(add(ONE,sq(x)),add(ONE,sq(y))))

def forced_ranks(B):
    # Rank bounds on the entire palette, not just the measured subconfiguration.
    arr = sorted(set(B),key=lambda r:(r[1],r[0]))
    lo = [1]*len(arr)
    hi = [11]*len(arr)
    arcs = []
    for j,(a,b) in enumerate(arr):
        if b<=0:
            return []
        for i,(_,e) in enumerate(arr):
            if e>=a:
                break
            w,v = 1,4*e
            while v<a:
                v *= 4
                w += 1
            lo[j] = max(lo[j],lo[i]+w)
            arcs.append((i,j,w))
    for i,j,w in reversed(arcs):
        hi[i] = min(hi[i],hi[j]-w)
    if any(x>y for x,y in zip(lo,hi)):
        return []
    if max(lo)<11:
        return None
    R = [None]+[(0,S)]*11
    for e,a,b in zip(arr,lo,hi):
        if a==b:
            R[a] = inter(R[a],e)
    for j in range(10,0,-1):
        R[j] = inter(R[j],(R[j+1][0]//4,R[j+1][1]))
    for j in range(2,12):
        R[j] = inter(R[j],(R[j-1][0],4*R[j-1][1]))
    if any(bad(r) for r in R[1:]):
        return []
    return R

def vacancy(B,P,counts):
    # Called only on a still-live choice of three selectors.
    assert len(P)==10
    R = forced_ranks(B)
    if R==[]:
        counts['inconsistent'] += 1
        return True
    if R is None or 4*R[2][1]>=S:
        return False
    if max(z[1]-z[0] for z in R[3:])>S//30:
        return False  # optional width guard, no rejection
    L = [R[j] for j in (1,3,4,5,6,7,8,9,10,11)]
    saved = []
    for a in (0,1):
        for b in (3,4):
            A,C = P[a],P[b]
            H = dist(A,C)
            if H[0]<=0:
                return False
            V = csub(C,A)
            x,y = V
            W = ((-y[1],-y[0]),x)
            for r in L:
                for t in L:
                    k = div(add(H,sub(r,t)),twice(H))
                    g = sub(div(r,H),sq(k))
                    if g[1]<0:
                        continue
                    Y = cadd(A,cmulr(V,k))
                    Z = cmulr(W,sqrt(g))
                    for Q in (cadd(Y,Z),csub(Y,Z)):
                        for j,orig in enumerate(P):
                            d = dist(Q,orig)
                            if (a==1 and j==0) or (b==4 and j==3):
                                if bad(inter(d,R[2])):
                                    break
                            elif all(bad(inter(d,z)) for z in R[1:12]):
                                break
                        else:
                            saved.append(Q)
                            if len(saved)>=13:
                                return False
    # A complete list of interval tests for a possible rank-two pair.
    # In particular, two different sites may have used the very same
    # candidate box; hence the Cartesian square, not combinations.
    if any(not bad(inter(z,R[2])) for z in B):
        return False
    for Q in saved:
        for p in P+saved:
            if not bad(inter(dist(Q,p),R[2])):
                return False
    counts['miss2'] += 1
    counts['max-boxes'] = max(counts['max-boxes'],len(saved))
    return True

def check(row,x,y,counts):
    if row!=0:
        if x[1]<=y[0]:
            return 'order'
        x = (max(x[0],y[0]),x[1])
        y = (y[0],min(x[1],y[1]))
    K = inter(damage(y,y) if row in (1,2) else damage(x,y),
              (S//400,3*S//10+1))
    if bad(K):
        return 'scale'
    U = sub(ONE,K)
    if row==0:
        ts = (x,y,x,y,x)
        triples = combinations(range(5),3)
    elif row==1:
        ts = (x,y,y,y,y)
        triples = combinations(range(1,5),3)
    elif row==2:
        a = complement(K,x)
        if a is None:
            return 'comp'
        ts = (a,x,y,y,y)
        triples = [(2,3,4)]
    elif row==3:
        ts = (x,x,y,x,y)
        triples = [(0,1,3)]
    else:
        assert row==4
        ts = (y,x,x,y,x)
        triples = [(1,2,4)]

    pairs = []
    for j,k,l in triples:
        t = inter(inter(ts[j],ts[k]),ts[l])
        if not bad(t):
            pairs.append((j,k,l,t))
    if not pairs:
        return 'roster'
    left,right = side4(*ts[:3]),side4(*ts[2:])
    if left[0]>=U[1] or right[0]>=U[1]:
        return 'leg'
    E = [ONE,U,left,right,side4(*ts[1:4]),side6(ts,left,right)]
    E.extend(side2(h) for h in ts)
    if row:
        idx = 1 if row in (2,4) else 0
        E.append(sub(ONE,damage(ts[idx],ts[idx+1])))
    if any(v[0]>U[1] for v in E[2:]):
        return 'active'
    if too_many(E):
        return 'early'
    V = [(ONE,ZERO)]
    P = [(ZERO,ZERO),V[0]]
    for j,t in enumerate(ts,1):
        V.append(cmul(V[-1],cs(t)))
        P.append((csub if j%2 else cadd)(P[-1],V[-1]))
    E.extend([dist(P[0],P[5]),dist(P[1],P[6])])
    if any(v[0]>U[1] for v in E[2:]):
        return 'active'
    if too_many(E):
        return 'active-ranks'

    for j,k,l,t in pairs:
        rho = add(ONE,sq(t))
        r = sub(ONE,mul(K,rho))
        if r[1]<0:
            continue
        h = div(mul(K,rho),twice(add(ONE,sqrt(r))))
        d = div(mul(sq(K),rho),sq(add(ONE,sqrt(r))))
        B = E+[d]
        sel = []
        for idx in (j,k,l):
            vec = cmulr(cadd(V[idx],V[idx+1]),h)
            Z = (cadd if idx%2 else csub)(P[idx+1],vec)
            B.extend(dist(p,Z) for p in P)
            sel.append(Z)
        B.extend(dist(a,b) for a,b in combinations(sel,2))
        if any(z[0]>U[1] for z in B[2:]):
            continue
        if not too_many(B):
            if x[1]-x[0]<S//3000 and vacancy(B,P+sel,counts):
                continue
            return None
    return 'selectors'

def run(row):
    base = ((0,CAP),)*2
    stack = [(base,0)]
    nodes = dep = 0
    cnt,counts = Counter(),Counter()
    while stack:
        box,d = stack.pop()
        dep = max(dep,d)
        nodes += 1
        why = check(row,*box,counts)
        if why:
            cnt[why] += 1
            continue
        k = max(range(2),key=lambda j:box[j][1]-box[j][0])
        a,b = box[k]
        m = (a+b)//2
        if d>=60 or nodes>120000 or a==m:
            raise RuntimeError(('unresolved',row,nodes,d,box))
        for y in ((a,m),(m,b)):
            stack.append((box[:k]+(y,)+box[k+1:],d+1))
    assert nodes==2*sum(cnt.values())-1
    print('row',row,'nodes',nodes,'depth',dep,'open',0,
          *[k+'='+str(cnt[k]) for k in sorted(cnt)],flush=True)
    print('vacancy statistics',
          *[k+'='+str(counts[k]) for k in sorted(counts)],flush=True)
    return nodes

print('total nodes',sum(run(row) for row in range(5)))
