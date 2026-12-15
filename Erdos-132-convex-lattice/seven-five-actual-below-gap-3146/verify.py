"""Five actual selectors: bare four-switch and central split charts (3146)."""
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

def check(M,*args):
    if M==0:
        T,W = args
        K = inter(damage(T,W),(S//400,3*S//10+1))
        if bad(K):
            return 'scale'
        U = sub(ONE,K)
        ts = [T,W,T,W,T]
    else:
        assert M==3
        K,T,W = args
        U = sub(ONE,K)
        a = complement(K,T)
        b = complement(K,W)
        if a is None or b is None:
            return 'comp'
        F = inter(div(add(T,W),sub(ONE,mul(T,W))),(0,CAP))
        if bad(F):
            return 'split'
        # Raw sequence T,a,T,W,b,W; combine the middle subturns.
        ts = [T,a,F,b,W]

    mid = side4(*ts[1:4])
    if mid[0]>U[1] or (M and bad(inter(mid,U))):
        return 'mid'
    left,right = side4(*ts[:3]),side4(*ts[2:])
    if left[0]>=U[1] or right[0]>=U[1]:
        return 'leg'
    outer = side6(ts,left,right)
    if outer[0]>U[1] or (M and bad(inter(outer,U))):
        return 'outer'
    E = [ONE,U,left,right,mid,outer]+[side2(h) for h in ts]
    if M:
        E.extend([side2(T),side2(W)])
        for j in (1,2):
            E.append(sub(ONE,damage(ts[j],ts[j+1])))
    if too_many(E):
        return 'early'

    V = [(ONE,ZERO)]
    P = [(ZERO,ZERO),V[0]]
    for j,t in enumerate(ts,1):
        V.append(cmul(V[-1],cs(t)))
        P.append((csub if j%2 else cadd)(P[-1],V[-1]))
    E.extend([dist(P[0],P[5]),dist(P[1],P[6])])
    if M:
        extra = cmul(V[2],cs(T))
        X = csub(P[3],extra)
        for j in range(7):
            if j!=3:
                E.append(dist(P[j],X))
        P.append(X)
    if any(v[0]>U[1] for v in E[2:]):
        return 'active'
    if too_many(E):
        return 'active-ranks'

    # Each selector uses its own full turn; no common-q constraint.
    sel,disps = [],[]
    for j,t in enumerate(ts,1):
        rho = add(ONE,sq(t))
        r = sub(ONE,mul(K,rho))
        if r[1]<0:
            return 'radicand'
        h = div(mul(K,rho),twice(add(ONE,sqrt(r))))
        d = div(mul(sq(K),rho),sq(add(ONE,sqrt(r))))
        disps.append(d)
        vec = cmulr(cadd(V[j-1],V[j]),h)
        Z = (csub if j%2 else cadd)(P[j],vec)
        E.extend(dist(q,Z) for q in P)
        sel.append(Z)
    E.extend(dist(a,b) for a,b in combinations(sel,2))
    E.extend(disps)
    if any(v[0]>U[1] for v in E[2:]):
        return 'iso'
    if too_many(E):
        return 'ranks'
    return None

def run(M):
    base = ((S//400,3*S//10+1),(0,CAP),(0,CAP)) if M else ((0,CAP),)*2
    stack = [(base,0)]
    nodes = dep = 0
    cnt = Counter()
    while stack:
        box,d = stack.pop()
        dep = max(dep,d)
        nodes += 1
        why = check(M,*box)
        if why:
            cnt[why] += 1
            continue
        k = max(range(len(box)),key=lambda j:box[j][1]-box[j][0])
        a,b = box[k]
        m = (a+b)//2
        if d>=60 or nodes>120000 or a==m:
            raise RuntimeError(('unresolved',M,nodes,d,box))
        for y in ((a,m),(m,b)):
            stack.append((box[:k]+(y,)+box[k+1:],d+1))
    assert nodes==2*sum(cnt.values())-1
    print('M',M,'nodes',nodes,'depth',dep,'open',0,
          *[k+'='+str(cnt[k]) for k in sorted(cnt)],flush=True)
    return nodes

print('total nodes',sum(run(M) for M in (0,3)))
