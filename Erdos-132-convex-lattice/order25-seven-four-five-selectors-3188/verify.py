"""Integer interval geometry on a seven-path with four equal selections."""
from collections import Counter
from functools import lru_cache
from math import isqrt
from itertools import combinations

if not __debug__:
    raise RuntimeError("Enable assertions.")

S = 1 << 32
ONE = (S,S)
ZERO = (0,0)

# Endpoints are integers representing multiples of 1/S.
def add(x,y):
    return x[0]+y[0],x[1]+y[1]

def neg(x):
    return -x[1],-x[0]

def sub(x,y):
    return x[0]-y[1],x[1]-y[0]

def twice(x):
    return 2*x[0],2*x[1]

def mul(x,y):
    a,b = x
    c,d = y
    w = (a*c,a*d,b*c,b*d)
    return min(w)//S,-(-max(w)//S)

# At one grid endpoint p/S, give exact (cos,sin) numerators
# and denominator of k times the angle with tan(half-angle)=p/S.
@lru_cache(20000)
def powers(p):
    u,v,w = S*S-p*p,2*S*p,S*S+p*p
    x,y,z = 1,0,1
    out = [(x,y,z)]
    for _ in range(5):
        x,y,z = u*x-v*y,u*y+v*x,w*z
        out.append((x,y,z))
    return out

def combine(t,v):
    a,b,c = t
    d,e,f = v
    return a*d-b*e,b*d+a*e,c*f

def conjugate(t):
    return t[0],-t[1],t[2]

def cos_range(a,b):
    # Ordered arguments within [0,2*pi). Include -1 at pi.
    x,y,z = a
    u,v,w = b
    lo = -S if y>=0>=v else min(S*x//z,S*u//w)
    hi = max(-(-S*x//z),-(-S*u//w))
    return lo,hi

@lru_cache(20000)
def chords(T):
    p,q = map(powers,T)
    a = [ZERO]
    for k in range(1,6):
        co = cos_range(p[k],q[k])
        a.append(twice(add(ONE,co) if k%2 else sub(ONE,co)))
    return a

@lru_cache(20000)
def rotated(T,V):
    p,q = map(powers,T)
    r,s = [powers(u)[1] for u in V]
    # At k=0 the argument is y-t: minimum cosine at an endpoint;
    # use upper bound 1 when the two angular ranges intersect.
    lo = combine(conjugate(q[1]),r)
    hi = combine(conjugate(p[1]),s)
    mn = min(S*lo[0]//lo[2],S*hi[0]//hi[2])
    if T[1]<V[0]:
        mx = -(-S*lo[0]//lo[2])
    elif V[1]<T[0]:
        mx = -(-S*hi[0]//hi[2])
    else:
        mx = S
    W = [(mn,mx)]
    for k in range(1,7):
        low = combine(p[k-1],r)
        high = combine(q[k-1],s)
        if k==5 and low[1]<0:
            return None    # even the minimum 4t+y exceeds pi
        co = cos_range(low,high)
        W.append(neg(co) if k%2 else co)
    return W

def side_data(M,T,L):
    A = chords(T)
    d = mul(sub(ONE,L),sub(ONE,L))
    L2 = mul(L,L)
    U = add(d,mul(L,A[1]))
    E = {}
    for h in range(1,7-M):
        E['A'+str(h)] = A[h]
        if h<=4-M:
            E['B'+str(h)] = mul(L2,A[h])
    for h in range(6-M):
        E['C'+str(h)] = add(d,mul(L,A[h]))
    return A,d,L2,U,E

def append_cross(M,L,L2,A,U,W,E):
    for i in range(1,M+1):
        for j in range(1,7-M):
            for a in range(1+int(i<M)):
                for b in range(1+int(j<6-M)):
                    if i==j==1 and a==b==0:
                        val = mul(A[1],twice(add(ONE,W[1])))
                    else:
                        left = E[('C' if a else 'A')+str(i)]
                        right = E[('C' if b else 'A')+str(j)]
                        top = add(mul((ONE,L,L2)[a+b],W[i+j]),W[0])
                        bot = add(mul(L if a else ONE,W[i]),mul(L if b else ONE,W[j]))
                        val = sub(add(left,right),twice(sub(top,bot)))
                    if val[0]>U[1] or val[1]<=0:
                        return False
                    E[(i,j,a,b)] = max(0,val[0]),min(U[1],val[1])
    return True

def too_many(E):
    # For each strictly separated predecessor, one rank step is needed
    # for every factor of four in squared length, rounded up.
    done = []
    for low,high in sorted(set(E.values()),key=lambda w:(w[1],w[0])):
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

def inter(a,b):
    return max(a[0],b[0]),min(a[1],b[1])

def bad(a):
    return a[0]>a[1]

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

def exactly_one_high(B,d,U,P,counts):
    # Find m plus nine disjoint representatives outside [m,2m].
    K = []
    e = 4*d[1]
    if e>=S//4 or d[0]<=0:
        return False
    for l,h in sorted(set(B),key=lambda w:(w[1],w[0])):
        if l>e:
            K.append((l,h))
            e=h
    if len(K)<9:
        return False
    K=K[:9]
    C = [d]+[x for x in K if x[0]<=U[1]]
    rooms = []
    cache = {}
    def covers(Q):
        ds = []
        for w in P:
            z = inter(dist(Q,w),(d[0],U[1]))
            if bad(z):
                return False
            if all(bad(inter(z,r)) for r in C):
                ds.append(z)
        if not ds:
            return True
        for q in [None]+[a for a,b in ds if a<=4*d[1]]:
            rem = [(a,b) for a,b in ds if q is None or not a<=q<=b]
            if not rem or max(a for a,b in rem)<=min(b for a,b in rem):
                return True
        return False
    def retain(Q):
        if not covers(Q):
            return True
        if dist(Q,Q)[1]>=d[0]:
            return False
        for i,R in enumerate(rooms):
            E = tuple((min(a[0],b[0]),max(a[1],b[1])) for a,b in zip(Q,R))
            if dist(E,E)[1]<d[0]:
                rooms[i]=E
                return True
        rooms.append(Q)
        return len(rooms)<14
    def roots(A,V,G,k,r):
        g=sub(div(r,G),sq(k))
        if g[1]<0:
            return True
        x,y=V
        Y=cadd(A,cmulr(V,k))
        Z=cmulr(((-y[1],-y[0]),x),sqrt(g))
        return retain(cadd(Y,Z)) and retain(csub(Y,Z))
    def hd(a,b):
        return dist(P[a],P[b])
    def cross(v,w):
        return sub(mul(v[0],w[1]),mul(v[1],w[0]))
    def neg(a):
        return -a[1],-a[0]
    radii=[inter(x,(S//4,U[1])) for x in C if x[1]>=S//4 and x[0]<=U[1]]
    for a in (0,1):
        for b in (2,3):
            for c in (4,5):
                trio=(a,b,c)
                for i,j in combinations(trio,2):
                    key=(0,i,j)
                    if key in cache:
                        continue
                    cache[key]=True
                    V=csub(P[j],P[i]); G=hd(i,j)
                    if G[0]<=0:
                        return False
                    for r in radii:
                        for t in radii:
                            k=div(add(G,sub(r,t)),twice(G))
                            if not roots(P[i],V,G,k,r):
                                return False
                for i in trio:
                    j,k=[j for j in trio if j!=i]
                    key=(1,i,j,k)
                    if key in cache:
                        continue
                    cache[key]=True
                    V=csub(P[k],P[j]); G=hd(j,k)
                    if G[0]<=0:
                        return False
                    q=div(sub(hd(i,k),hd(i,j)),twice(G))
                    for r in radii:
                        if not roots(P[i],V,G,q,r):
                            return False
                # No known high radii: all three are the same unknown rank.
                va=csub(P[b],P[a]); vb=csub(P[c],P[a])
                det=twice(cross(va,vb))
                h=hd(a,b); j=hd(a,c)
                numx=sub(mul(h,vb[1]),mul(j,va[1]))
                numy=sub(mul(va[0],j),mul(vb[0],h))
                if det[1]<0:
                    det,numx,numy=neg(det),neg(numx),neg(numy)
                if det[0]<=0:
                    return False
                if not retain(cadd(P[a],(div(numx,det),div(numy,det)))):
                    return False
    counts['gapcap'+str(len(rooms))]+=1
    return True

def sq(x):
    a,b=x
    return (0 if a<=0<=b else min(a*a,b*b)//S,-(-max(a*a,b*b)//S))

def div(x,y):
    assert y[0]>0
    return mul(x,(S*S//y[1],-(-S*S//y[0])))

def sqrt(x):
    assert x[1]>=0
    return isqrt(max(0,x[0])*S),isqrt(x[1]*S)+1

def normpts(M,T,V,L,A):
    # Instead of dividing by D/R, normalize all squared thresholds by it,
    # and enclose point coordinates by multiplying by its reciprocal sqrt.
    n = sqrt(A)
    if n[0]<=0:
        return None
    rr=div(ONE,n)
    t=cs(T); y=cs(V)
    fix=(ONE,ZERO)
    inv=(t[0],neg(t[1]))
    b=cmul(y,inv)
    def pos(k,lam):
        v=fix
        for j in range(abs(k)):
            v=cmul(v,t if k>=0 else inv)
        v=cmulr(v,lam)
        if k%2:
            v=tuple(neg(x) for x in v)
        if k>0:
            v=cadd(fix,cmul(b,csub(v,fix)))
        return cmulr(v,rr)
    P=[pos(i-M,ONE) for i in range(7)]
    P += [pos(i-M,L) for i in range(1,6) if i!=M]
    return P

def check(M,T,V,L):
    W = rotated(T,V)
    if W is None:
        return 'turn'
    A,d,L2,U,E = side_data(M,T,L)
    if A[1][0]>2*U[1]:
        return 'diameter'
    if A[1][1]-U[0] < A[1][0]//21:
        return 'scale'
    if any(A[k][0]>U[1] for k in range(2,7-M)):
        return 'side-cap'
    if too_many(E):
        return 'side-ranks'
    if not append_cross(M,L,L2,A,U,W,E):
        return 'cross-cap'
    if any(v[1]<d[0] for v in E.values()):
        return 'minimum'
    if too_many(E):
        return 'all-ranks'
    if max(b-a for a,b in (T,V,L))<S//800:
        P=normpts(M,T,V,L,A[1])
        if P is not None:
            B=[inter(div(z,A[1]),(0,S)) for z in E.values()]
            B.append(ONE)
            nd=div(d,A[1])
            if exactly_one_high(B,nd,ONE,P,CC):
                return 'completion'
    return None

CC=Counter()

def cover(M):
    CC.clear()
    root = ((0,5*S//12+1),(0,3*S//5+1),(0,S))
    stack = [(root,0)]
    leaves = Counter()
    nodes = depth = 0
    while stack:
        box,d = stack.pop()
        nodes += 1
        depth = max(depth,d)
        why = check(M,*box)
        if why is not None:
            leaves[why] += 1
            continue
        i = max(range(3),key=lambda j:box[j][1]-box[j][0])
        a,b = box[i]
        c = (a+b)//2
        if d>=74 or nodes>600000 or not a<c<b:
            raise RuntimeError(("unresolved",M,box,d))
        for t in ((a,c),(c,b)):
            stack.append((box[:i]+(t,)+box[i+1:],d+1))
    assert nodes==2*sum(leaves.values())-1
    print("missing",M,"nodes",nodes,"max depth",depth,
          "leaves",sorted(leaves.items()),"open 0", "completion", sorted(CC.items()),flush=True)

if __name__ == "__main__":
    import sys
    for M in ([int(sys.argv[1])] if len(sys.argv)>1 else (1,2,3)):
        cover(M)
