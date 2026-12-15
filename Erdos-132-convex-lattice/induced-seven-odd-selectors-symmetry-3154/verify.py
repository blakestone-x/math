"""Asymmetry of two free turns on an induced 1,3,5 selected path (3154)."""
from collections import Counter
from functools import lru_cache
from math import isqrt

if not __debug__:
    raise RuntimeError("Enable assertions.")

S = 1 << 26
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

def inter(a,b):
    return max(a[0],b[0]),min(a[1],b[1])

def bad(a):
    return a[0]>a[1]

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

@lru_cache(5000)
def damage(x,y):
    c = mul(x,y)
    return div(times(mul(c,sub(ONE,c)),8),mul(add(ONE,sq(x)),add(ONE,sq(y))))

def norm(x,y):
    return add(sq(x),sq(y))

def halve(x):
    return x[0]//2,-(-x[1]//2)

def impossible(E,strict):
    # All entries are positive nondiameters; each has global rank <= 10.
    U = E['unit']
    E = {k:inter(v,(0,U[1])) for k,v in E.items()}
    if any(bad(z) or z[1]<=0 for z in E.values()):
        return 'range'
    if any(E[x][0]>=E[y][1] for x,y in strict):
        return 'strict'
    order = sorted(E,key=lambda k:E[k][1])
    edges = []
    for y in order:
        for x in order:
            v = E[x][1]
            if v>=E[y][0]:
                break
            step = 1
            v *= 4
            while v<E[y][0]:
                v *= 4
                step += 1
            edges.append((x,y,step))
    edges.extend((x,y,1) for x,y in strict)
    rank = dict.fromkeys(E,1)
    for _ in range(12):
        changed = False
        for x,y,w in edges:
            if rank[x]+w>rank[y]:
                rank[y] = rank[x]+w
                if rank[y]>10:
                    return 'rank'
                changed = True
        if not changed:
            break
    return None

def check(T,A,B,K):
    # A and B are half-angle tangents of the two free turns, A<B.
    if A[0]>=B[1]:
        return 'order'
    A = (A[0],min(A[1],B[1]))
    B = (max(B[0],A[0]),B[1])
    t,a,b = half(T),half(A),half(B)
    l,r = cmul(t,a),cmul(t,b)
    Ch,Sh = cmul(l,r)
    Cw,Sw = cmul(b,(a[0],(-a[1][1],-a[1][0])))
    Ch = inter(Ch,(t[1][0],S))
    Sh = inter(Sh,(0,S))
    Sw = inter(Sw,(0,S))
    if bad(Ch) or bad(Sh) or bad(Sw):
        return 'angle'

    x = twice(t[1])
    X,Y,Z = sq(x),times(sq(a[1]),4),times(sq(b[1]),4)
    HL,HR = damage(T,A),damage(T,B)
    L,R = times(mul(X,sq(l[0])),4),times(mul(X,sq(r[0])),4)
    P = add(Ch,Cw)
    outer = mul(X,add(ONE,times(mul(Ch,P),4)))
    K = K[0],min(K[1],HL[1],HR[1],S-2*X[0],S-Z[0],S-L[0],S-R[0],S-outer[0])
    if bad(K):
        return 'scale'
    U = sub(ONE,K)
    c,h = t[0],sqrt(sub(U,sq(t[1])))
    delta = div(K,add(c,h))
    d = sq(delta)
    E = {'unit':U,'X':X,'Ya':Y,'Yb':Z,'outer':outer,'d':d}
    strict = [('Ya','Yb'),('La','unit'),('Lb','unit')]
    for name,z,H,J,u in [('a',l,HL,L,a),('b',r,HR,R,b)]:
        Rc = twice(u[1])
        Rh = sub(Rc,twice(mul(delta,z[1])))
        F = sub(ONE,H)
        G = add(sub(F,K),times(mul(mul(mul(delta,x),z[0]),z[1]),4))
        E['B'+name] = sq(Rh)
        E['A'+name] = add(d,mul(Rc,Rh))
        E['F'+name] = F
        E['G'+name] = G
        E['L'+name] = J
        strict.extend([('B'+name,'A'+name),('A'+name,'Y'+name),('G'+name,'F'+name)])
    strict.extend([('Ba','Bb'),('Aa','Ab'),('Fb','Fa'),('Gb','Ga'),('Lb','La')])
    for name,v in [('a',A),('b',B)]:
        if T[1]<v[0]:
            strict.append(('X','Y'+name))
        if v[1]<T[0]:
            strict.append(('Y'+name,'X'))

    for i,v in enumerate((c,h)):
        for j,z in enumerate((c,h)):
            shift = sub(mul(x,P),mul(add(v,z),Sh))
            lift = sub(mul(sub(z,v),Ch),mul(x,Sw))
            E['wide'+str(i)+str(j)] = norm(shift,lift)
        away = sub(mul(x,add(P,halve(Ch))),mul(v,Sh))
        lift = sub(mul(v,Ch),mul(x,halve(Sh)))
        E['left'+str(i)] = norm(away,sub(lift,mul(x,Sw)))
        E['right'+str(i)] = norm(away,add(lift,mul(x,Sw)))
    return impossible(E,strict)

def run():
    base = ((0,378*S//1000),(0,577*S//1000),(0,577*S//1000),(S//400,3*S//10+1))
    stack = [(base,0)]
    nodes = dep = 0
    cnt = Counter()
    while stack:
        box,d = stack.pop()
        dep = max(dep,d)
        nodes += 1
        why = check(*box)
        if why:
            cnt[why] += 1
            continue
        k = max(range(4),key=lambda j:box[j][1]-box[j][0])
        a,b = box[k]
        m = (a+b)//2
        if d>=60 or nodes>200000 or a==m:
            raise RuntimeError(('unresolved',nodes,d,box))
        for y in ((a,m),(m,b)):
            stack.append((box[:k]+(y,)+box[k+1:],d+1))
    assert nodes==2*sum(cnt.values())-1
    print('asymmetric nodes',nodes,'depth',dep,'open',0,
          *[k+'='+str(cnt[k]) for k in sorted(cnt)])

run()
