"""Alternating bare seven-path, two equal selectors."""
from collections import Counter
from itertools import combinations
from math import isqrt

if not __debug__:
    raise RuntimeError("Enable assertions.")

S = 1 << 44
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

def rank_obstruction(E):
    # Ordered edges (larger, smaller), including true strict inequalities
    # which remain available when their enclosures overlap.
    strict = {('X','Y'),('X4','Y4'),('U','G')}
    edges = []
    for j,(lo,hi) in E.items():
        if hi<=0:
            return True
        for k,(a,b) in E.items():
            if lo<=b and (j,k) not in strict:
                continue
            if b<=0:
                return True
            weight,z = 1,4*b
            while z<lo:
                weight += 1
                z *= 4
            edges.append((j,k,weight))
    rank = {k:1 for k in E}
    for _ in range(len(E)):
        changed = False
        for j,k,w in edges:
            if rank[j]<rank[k]+w:
                rank[j] = rank[k]+w
                changed = True
                if rank[j]>=13:
                    return True
        if not changed:
            break
    return False

def cadd(x,y):
    return add(x[0],y[0]),add(x[1],y[1])
def csub(x,y):
    return sub(x[0],y[0]),sub(x[1],y[1])
def cmul(x,y):
    a,b=x; c,d=y
    return sub(mul(a,c),mul(b,d)),add(mul(a,d),mul(b,c))
def crmul(x,z):
    return mul(x[0],z),mul(x[1],z)
def dd(x,y):
    a,b=csub(x,y)
    return add(sq(a),sq(b))

def forced_partner(odd,four,T,W,E,U,d,e):
    # T is the larger turn tangent; W is the smaller one.
    ext = (1,5) if four else (1,3) if odd else (2,4)
    cand = (2,4) if odd else (1,3,5)
    ts = [(T if ((j%2)==1)==odd else W) for j in range(1,6)]
    zero=(0,0); V=[(ONE,zero)]; P=[(zero,zero),V[0]]
    for j,t in enumerate(ts,1):
        sqt=sq(t)
        ct=div(sub(ONE,sqt),add(ONE,sqt))
        st=div(twice(t),add(ONE,sqt))
        V.append(cmul(V[-1],(ct,st)))
        P.append((csub if j%2 else cadd)(P[-1],V[-1]))
    delta=sqrt(d)
    hyp=sqrt(add(ONE,sq(T)))
    co=div(ONE,hyp); si=div(T,hyp)
    cap=add(ONE,sq(T))
    rr=sub(ONE,mul(e,cap))
    if rr[1]<0:
        return False
    h=div(mul(e,cap),twice(add(ONE,sqrt(rr))))
    Y=[]
    for j in ext:
        da=crmul(cadd(V[j-1],V[j]),h)
        Y.append((csub if j%2 else cadd)(P[j],da))
    for j in cand:
        for l in (True,False):
            orient=(co,si if l else (-si[1],-si[0]))
            ray=cmul(V[j-1] if l else V[j],orient)
            if j%2:
                Z=csub(P[j],crmul(ray,delta))
            else:
                Z=cadd(P[j],crmul(ray,delta))
            en=dict(E)
            for k,w in enumerate(P+Y):
                a,b=dd(Z,w)
                a,b=max(d[0],a),min(U[1],b)
                if a>b:
                    break
                en['mixed'+str(k)]=(a,b)
            else:
                if not rank_obstruction(en):
                    return True
    return False

def check(odd,four,T,W):
    if W[0]>=T[1]:
        return 'strict-angle'
    T = (max(T[0],W[0]),T[1])
    W = (W[0],min(W[1],T[1]))
    p,r = add(ONE,sq(T)),add(ONE,sq(W))
    g = mul(p,r)
    z = mul(T,W)
    y = sub(ONE,z)
    C = div(times(sq(y),4),g)
    e = div(times(mul(z,y),8),g)
    U = sub(ONE,e)
    if 2*U[1]<S:
        return 'diameter-ratio'
    X = div(times(sq(T),4),p)
    Y = div(times(sq(W),4),r)
    X4,Y4 = mul(C,X),mul(C,Y)
    A5 = sub(U,mul(e,sub(C,twice(ONE))))
    A6 = mul(X if odd else Y,sq(sub(C,ONE)))
    f = sub(ONE,mul(e,p))
    if f[1]<0:
        return 'radicand'
    B = add(ONE,sqrt(f))
    d = div(mul(sq(e),p),sq(B))
    h = div(times(mul(mul(T,add(T,W)),y),8),mul(g,B))
    lam = sub(ONE,h)
    if lam[1]<=0:
        return 'contraction'
    F = dict(X=X,Y=Y,X4=X4,Y4=Y4,A5=A5,A6=A6,d=d,
             C2=add(d,mul(lam,Y)),C4=add(d,mul(lam,Y4)),
             C3=sub(U,mul(lam,e)),Z=mul(sq(lam),Y4 if four else Y))
    if odd:
        F['C5'] = sub(U,mul(lam,sub(ONE,A5)))
    else:
        Gdrop = div(times(mul(mul(e,W),sub(T,W)),4),mul(r,B))
        F['G'] = sub(U,Gdrop)
    E = dict(diameter=ONE,U=U)
    for k,(low,high) in F.items():
        E[k] = max(0,d[0],low),min(U[1],high)
        if E[k][0]>E[k][1]:
            return 'range'
    if rank_obstruction(E):
        return 'ranks'
    if not forced_partner(odd,four,T,W,E,U,d,e):
        return 'forced'
    return None

def run(odd,four):
    assert odd or not four
    root = ((0,3*S//5+1),)*2
    stack = [(root,0)]
    count = Counter()
    nodes = depth = 0
    while stack:
        box,d = stack.pop()
        nodes += 1
        depth = max(depth,d)
        why = check(odd,four,*box)
        if why is not None:
            count[why] += 1
            continue
        k = max(range(2),key=lambda j:box[j][1]-box[j][0])
        a,b = box[k]
        m = (a+b)//2
        if d>=100 or nodes>200000 or not a<m<b:
            raise RuntimeError(('unresolved',odd,four,d,box))
        for side in ((a,m),(m,b)):
            stack.append((box[:k]+(side,)+box[k+1:],d+1))
    assert nodes==2*sum(count.values())-1
    print('odd' if odd else 'even','lag',4 if four else 2,
          'nodes',nodes,'depth',depth,'leaves',sorted(count.items()),'open 0')

if __name__ == '__main__':
    run(False,False)
    run(True,False)
    run(True,True)
