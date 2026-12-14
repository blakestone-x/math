"""Integer interval geometry on a seven-path with four equal selections."""
from collections import Counter
from functools import lru_cache

if not __debug__:
    raise RuntimeError("Enable assertions.")

S = 1 << 22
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
@lru_cache(None)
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

@lru_cache(None)
def chords(T):
    p,q = map(powers,T)
    a = [ZERO]
    for k in range(1,6):
        co = cos_range(p[k],q[k])
        a.append(twice(add(ONE,co) if k%2 else sub(ONE,co)))
    return a

@lru_cache(None)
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

def separated(E):
    end = -1
    count = 0
    for low,high in sorted(E.values(),key=lambda x:x[1]):
        if low>end:
            count += 1
            end = high
    return count

def forced_exception(M,E):
    if M!=1:
        return None
    # Components of intersecting intervals. With eleven components,
    # every component must be monochromatic in an eleven-label set.
    end = -100*S
    count = 0
    g = {}
    for k,(lo,hi) in sorted(E.items(),key=lambda item:item[1]):
        if lo>end:
            count += 1
        end = max(end,hi)
        g[k] = count
    if count!=11 or g[(1,1,0,0)]!=g["A2"] or g["A4"]!=g["A5"]:
        return None
    if g["A3"]==g["C1"]:
        return "nonagon-I"
    if g["B1"]==g["C3"]:
        return "nonagon-II"
    return None

def check(M,T,V,L):
    W = rotated(T,V)
    if W is None:
        return 'turn'
    A,d,L2,U,E = side_data(M,T,L)
    if A[1][0]>2*U[1]:
        return 'diameter'
    if 169*d[1]<U[0]:
        return 'displacement'
    if any(A[k][0]>U[1] for k in range(2,7-M)):
        return 'side-cap'
    if separated(E)>=12:
        return 'side-count'
    if not append_cross(M,L,L2,A,U,W,E):
        return 'cross-cap'
    if separated(E)>=12:
        return 'all-count'
    return forced_exception(M,E)

def cover(M):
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
        if d>=48 or nodes>1000000 or not a<c<b:
            raise RuntimeError(("unresolved",M,box,d))
        for t in ((a,c),(c,b)):
            stack.append((box[:i]+(t,)+box[i+1:],d+1))
    assert nodes==2*sum(leaves.values())-1
    print("missing",M,"nodes",nodes,"max depth",depth,
          "leaves",sorted(leaves.items()),"open 0")

if __name__ == "__main__":
    for M in (1,2,3):
        cover(M)
