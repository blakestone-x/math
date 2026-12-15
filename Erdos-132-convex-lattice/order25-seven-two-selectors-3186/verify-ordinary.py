"""Exact rank exclusion for a missing switch or one split fan (3137)."""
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
            if rank>=13:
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

def check(split,M,K,T,W):
    U = sub(ONE,K)
    a = complement(K,T) if M>1 else None
    b = complement(K,W)
    if (M>1 and a is None) or b is None:
        return 'comp'
    raw = []
    for j in range(1,6+split):
        if j<=M:
            raw.append(T if (M-j)%2==0 else a)
        else:
            raw.append(W if (j-M-1)%2==0 else b)
    if split:
        F = inter(div(add(T,W),sub(ONE,mul(T,W))),(0,CAP))
        if bad(F):
            return 'split'
        ts = raw[:M-1]+[F]+raw[M+1:]
    else:
        ts = raw
        if damage(T,W)[1]<=K[0]:
            return 'switch'
    assert len(ts)==5
    pairs = []
    for j,k in combinations(range(5),2):
        z = inter(ts[j],ts[k])
        if not bad(z):
            pairs.append((j,k,z))
    if not pairs:
        return 'roster'
    if bad(inter(side4(*ts[1:4]),U)):
        return 'mid'
    left,right = side4(*ts[:3]),side4(*ts[2:])
    if left[0]>=U[1] or right[0]>=U[1]:
        return 'leg'
    if bad(inter(side6(ts,left,right),U)):
        return 'outer'
    return reached(split,M,K,U,T,W,ts,pairs,left,right)

def ordinary(B,points,U):
    # Separate existential tests; no assumptions on the distance
    # between the two ordinary junctions are required.
    for a,b in ((0,5),(6,1)):
        H = dist(points[a],points[b])
        if H[0]<=0:
            continue
        h = sub(div(U,H),(S//4,S//4))
        if h[1]<0:
            return False
        x,y = csub(points[a],points[b])
        v = cmulr(((-y[1],-y[0]),x),sqrt(h))
        mid = cmulr(cadd(points[a],points[b]),(S//2,S//2))
        for Z in (csub(mid,v),cadd(mid,v)):
            added = [dist(Z,w) for w in points]
            if any(z[0]>U[1] for z in added):
                continue
            if not too_many(B+added):
                break
        else:
            return False
    return True

def reached(split,M,K,U,T,W,ts,pairs,left,right):
    E = [ONE,U,left,right]+[side2(h) for h in ts]
    if split:
        E.extend([side2(T),side2(W)])
    for j in range(4):
        if (split and j+1 in (M-1,M)) or (not split and j+1==M):
            E.append(sub(ONE,damage(ts[j],ts[j+1])))
    if too_many(E):
        return 'early'

    V = [(ONE,ZERO)]
    P = [(ZERO,ZERO),V[0]]
    for j,t in enumerate(ts,1):
        V.append(cmul(V[-1],cs(t)))
        P.append((csub if j%2 else cadd)(P[-1],V[-1]))
    E.extend([dist(P[0],P[5]),dist(P[1],P[6])])
    if split:
        extra = cmul(V[M-1],cs(T))
        X = (csub if M%2 else cadd)(P[M],extra)
        for j in range(7):
            if j!=M:
                E.append(dist(P[j],X))
        P.append(X)
    if any(v[0]>U[1] for v in E[2:]):
        return 'active'
    if too_many(E):
        return 'active-ranks'

    for j,k,t in pairs:
        rho=add(ONE,sq(t))
        r=sub(ONE,mul(K,rho))
        if r[1]<0:
            continue
        den=add(ONE,sqrt(r))
        h=div(mul(K,rho),twice(den))
        d=div(mul(sq(K),rho),sq(den))
        B=E.copy()
        B.append(d)
        sel=[]
        for idx in (j,k):
            vec=cmulr(cadd(V[idx],V[idx+1]),h)
            Z=(cadd if idx%2 else csub)(P[idx+1],vec)
            B.extend(dist(p,Z) for p in P)
            sel.append(Z)
        B.append(dist(*sel))
        B=B[:2]+[inter(x,(d[0],U[1])) for x in B[2:]]
        if any(bad(x) for x in B) or too_many(B):
            continue
        choices=[]
        for a,b in ((0,5),(6,1)):
            H=dist(P[a],P[b])
            if H[0]<=0:
                return None
            h=sub(div(U,H),(S//4,S//4))
            if h[1]<0:
                break
            x,y=csub(P[a],P[b])
            v=cmulr(((-y[1],-y[0]),x),sqrt(h))
            mid=cmulr(cadd(P[a],P[b]),(S//2,S//2))
            opts=[]
            for Z in (csub(mid,v),cadd(mid,v)):
                addm=[inter(dist(Z,w),(d[0],U[1])) for w in P+sel]
                if not any(bad(x) for x in addm) and not too_many(B+addm):
                    opts.append((Z,addm))
            if not opts:
                break
            choices.append(opts)
        if len(choices)!=2:
            continue
        for X,A in choices[0]:
            for Y,C in choices[1]:
                xy=inter(dist(X,Y),(d[0],U[1]))
                if not bad(xy) and not too_many(B+A+C+[xy]):
                    return None
    return 'selectors'

def run(split,M):
    base = ((S//21,3*S//10+1),(0,CAP),(0,CAP))
    stack = [(base,0)]
    nodes = dep = 0
    cnt = Counter()
    while stack:
        box,d = stack.pop()
        dep = max(dep,d)
        nodes += 1
        why = check(split,M,*box)
        if why:
            cnt[why] += 1
            continue
        k = max(range(3),key=lambda j:box[j][1]-box[j][0])
        a,b = box[k]
        m = (a+b)//2
        if d>=60 or nodes>500000 or a==m:
            raise RuntimeError(('unresolved',split,M,nodes,d,box))
        for y in ((a,m),(m,b)):
            stack.append((box[:k]+(y,)+box[k+1:],d+1))
    assert nodes==2*sum(cnt.values())-1
    print('split',split,'M',M,'nodes',nodes,'depth',dep,'open',0,
          *[k+'='+str(cnt[k]) for k in sorted(cnt)],flush=True)
    return nodes

rows = [(0,1),(0,2),(1,1),(1,2),(1,3)]
print('total nodes',sum(run(*row) for row in rows))
