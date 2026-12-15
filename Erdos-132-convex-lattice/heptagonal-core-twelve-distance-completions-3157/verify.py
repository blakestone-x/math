"""Exact extension classification for a selected seven-path with heptagonal core."""
from functools import cmp_to_key
from itertools import combinations, permutations, product
from math import gcd
from collections import Counter

if not __debug__:
    raise RuntimeError('Run with assertions enabled.')

# Tuples (a,b,c,d) mean (a+b*w+c*w^2)/d in Q[w]/(w^3+w^2-2*w-1).
def canon(a,b=0,c=0,d=1):
    assert d
    h = gcd(a,b,c,d)*(1 if d>0 else -1)
    return a//h,b//h,c//h,d//h

Z,E,W,V = canon(0),canon(1),canon(0,1),canon(0,0,1)

def add(x,y):
    a,b,c,d = x
    e,f,g,h = y
    return canon(a*h+d*e,b*h+d*f,c*h+d*g,d*h)

def sub(x,y):
    a,b,c,d = x
    e,f,g,h = y
    return canon(a*h-d*e,b*h-d*f,c*h-d*g,d*h)

def mul(x,y):
    a,b,c,d = x
    e,f,g,h = y
    t = b*g+c*f
    u = c*g
    return canon(a*e+t-u,a*f+b*e+2*t-u,a*g+b*f+c*e-t+3*u,d*h)

def inv(x):
    a,b,c,d = x
    # The last two rows (p,q) of the numerator multiplication matrix.
    i,j,k = b,a+2*c,2*b-c
    l,m,n = c,b-c,a-b+3*c
    u,v,z = j*n-k*m,k*l-i*n,i*m-j*l
    r = canon(d*u,d*v,d*z,a*u+c*v+(b-c)*z)
    assert mul(x,r)==E
    return r

def sq(x):
    return mul(x,x)

def twice(x):
    return add(x,x)

def half(x):
    a,b,c,d=x
    return canon(a,b,c,2*d)

# A point (x,y) denotes real coordinates (x, y*sin(2*pi/7)).
J = sub(E,half(half(V)))
O = (Z,Z)
I = (E,Z)
root = (half(W),E)

def scale(P,t):
    return mul(P[0],t),mul(P[1],t)

def diff(P,Q):
    return sub(P[0],Q[0]),sub(P[1],Q[1])

def rotate(P):
    x,y=P
    return sub(mul(x,root[0]),mul(y,J)),add(x,mul(y,root[0]))

def dot(P,Q):
    return add(mul(P[0],Q[0]),mul(J,mul(P[1],Q[1])))

def distance(P,Q):
    R=diff(P,Q)
    return dot(R,R)

def lengths(points):
    return {distance(P,Q) for P,Q in combinations(points,2) if P!=Q}

A=[I]
for i in range(6):
    A.append(rotate(A[-1]))
assert rotate(A[-1])==I and len(set(A))==7
assert all(dot(P,P)==E for P in A)
B=[scale(P,W) for P in A]
core=A+B[4:]
assert len(set(core))==10
q = sq(sub(W,E))
a = sub(twice(E),W)
b = sub(canon(4),V)
c = add(E,add(W,V))
D = add(c,E)
base=[q,a,E,mul(V,a),b,twice(V),c,D]
old=set(base)
assert len(old)==8 and lengths(core)==old

# Direct exact checks of all roles on the original ten sites.
path = [A[0],B[4],A[1],B[5],A[2],B[6],A[3]]
sels = {1:A[4],3:A[5],5:A[6]}
for i,j in combinations(range(7),2):
    r=distance(path[i],path[j])
    assert (r==D)==(j==i+1)
    assert (r==c)==((i,j) in [(0,6),(1,5)])
for i,Y in sels.items():
    assert distance(path[i],Y)==q
    assert {P for P in path if distance(P,Y)==c}=={path[i-1],path[i+1]}
    assert all(distance(P,Y)!=D for P in core)

def triples():
    for P,Q,R in combinations(A,3):
        (u,v),(h,k) = diff(Q,P),diff(R,P)
        rec = inv(sub(mul(u,k),mul(v,h)))
        yrec = mul(rec,inv(J))
        for r,s,t in permutations(base,3):
            f,g = half(sub(r,s)),half(sub(r,t))
            X = mul(rec,sub(mul(f,k),mul(g,v)))
            Y = mul(yrec,sub(mul(u,g),mul(h,f)))
            if distance((X,Y),P)==r:
                assert distance((X,Y),Q)==s and distance((X,Y),R)==t
                yield X,Y

def onlines():
    yield O
    for V0 in A:
        proj={dot(V0,P) for P in A}
        assert len(proj)==4
        other={dot(V0,P) for P in B[4:]}
        assert len(other)>=2 and not proj&other
        for p,h in combinations(sorted(proj),2):
            rec=inv(twice(sub(h,p)))
            for r,s in permutations(base,2):
                t=mul(sub(r,s),rec)
                if sub(add(sq(t),E),twice(mul(t,p)))==r:
                    yield scale(V0,t)
        for p,h in combinations(sorted(other),2):
            rec=inv(twice(sub(h,p)))
            for r,s in permutations(base,2):
                t=mul(sub(r,s),rec)
                if sub(add(sq(t),V),twice(mul(t,p)))==r:
                    yield scale(V0,t)
        for p,outer in product(sorted(proj),sorted(other)):
            rec=inv(twice(sub(outer,p)))
            for r,s in product(base,repeat=2):
                t=mul(add(sub(V,E),sub(r,s)),rec)
                if sub(add(sq(t),E),twice(mul(t,p)))==r:
                    yield scale(V0,t)
            t=mul(sub(V,E),rec)
            yield scale(V0,t)

def collect(rows):
    exact=set(rows)
    viable={P for P in exact if P not in core and len(old|{distance(P,Q) for Q in core})<=12}
    print('distinct candidates',len(exact),'viable extensions',len(viable))
    return viable

off=collect(triples())
axis=collect(onlines())
allpoints=off|axis


# The 60 allowed sets of extras, represented as frozensets.
def shifts(t):
    return [scale(P,t) for P in A]

U = shifts(sub(W,E))
Vx = shifts(sub(sub(E,W),V))
T = shifts(sub(V,twice(E)))
star = scale(A[5],sub(sub(V,W),E))

def subsets(points):
    return {frozenset(row) for k in range(len(points)+1)
            for row in combinations(points,k)}

small = subsets([O]+B[:4])
eleven = (subsets([U[5]])|subsets(Vx[1:3]))-{frozenset()}
single = ([scale(A[5],twice(E)),scale(A[5],add(E,W)),star]
          +[T[i] for i in (0,1,2,3,5)]+[U[i] for i in (1,2,4,6)]
          +[Vx[i] for i in (0,3)]
          +[scale(A[i],t) for t in (sub(Z,add(W,V)),sub(W,V)) for i in (1,2)])
pair = [(T[0],T[3]),(Vx[2],B[0]),(Vx[1],B[3]),
        (Vx[2],Vx[3]),(Vx[1],Vx[0]),(O,U[5])]
twelve = {frozenset([P]) for P in single}|{frozenset(row) for row in pair}
assert (len(small),len(eleven),len(twelve))==(32,4,24)
assert len(allpoints)==26 and allpoints==set().union(*small,*eleven,*twelve)

# Enumerate every extension by increasing candidate index.
def search(chosen,labels,remaining):
    yield frozenset(chosen),labels
    for i,X in enumerate(remaining):
        more=labels|{distance(X,Q) for Q in core+chosen}
        if len(more)<=12:
            yield from search(chosen+[X],more,remaining[i+1:])

sets=dict(search([],old,sorted(allpoints)))
assert len(sets)==60 and set(sets)==small|eleven|twelve
assert {k for k,L in sets.items() if len(L)<=10}==small
assert {k for k,L in sets.items() if len(L)==11}==eleven
assert {k for k,L in sets.items() if len(L)==12}==twelve

# Exact signs by a rational isolating interval for the chosen cubic root.
den=10**6
lo,hi=1246979,1246980
def poly(k):
    return k**3+den*k*k-2*den**2*k-den**3

assert poly(lo)<0<poly(hi)
def positive(x):
    a,b,c,d=x
    bound=a*den**2+min(b*lo,b*hi)*den+min(c*lo*lo,c*hi*hi)
    return bound>0

def order(x,y):
    if x==y:
        return 0
    if positive(sub(y,x)):
        return -1
    assert positive(sub(x,y))
    return 1

def ratio(labels):
    # Largest consecutive ratio of SQUARED lengths, not lengths.
    L=sorted(labels,key=cmp_to_key(order))
    assert positive(L[0]) and all(positive(sub(y,x)) for x,y in zip(L,L[1:]))
    ratios=[mul(y,inv(x)) for x,y in zip(L,L[1:])]
    return max(ratios,key=cmp_to_key(order))

assert sorted(base,key=cmp_to_key(order))==base
assert len({k for k in sets if len(k)==5})==1 and max(map(len,sets))==5
r0=mul(a,inv(q))
r1=mul(b,c)
r2=c
assert r0==canon(3,5,2) and r1==canon(4,3,1)
assert all(positive(sub(y,x)) for x,y in zip([r2,canon(4),r1],[canon(4),r1,r0]))
rat={k:ratio(L) for k,L in sets.items()}
assert {rat[k] for k in small}=={r0}
assert {k for k in eleven if rat[k]==r1}=={frozenset([U[5]])}
assert all(order(r1,rat[k])<=0 for k in eleven)
assert {k for k in sets if order(rat[k],canon(4))<=0}=={frozenset([star])}
assert rat[frozenset([star])]==r2
assert sets[frozenset([star])]-old=={mul(q,c),twice(mul(V,a)),canon(1,-1,2),canon(-4,-5,9)}
assert all(positive(sub(c,distance(star,Q))) for Q in core)
assert all(positive(sub(c,distance(U[5],Q))) for Q in core)
byrank=Counter(len(L) for L in sets.values())
print('extra sites',len(allpoints),'sets',len(sets),'by ranks',sorted(byrank.items()))
print('max order',10+max(map(len,sets)),'unique','squared ratio minima',r0,r1,r2)
print('all successive ratios <= 2: unique completion by (w^2-w-1) A5')
