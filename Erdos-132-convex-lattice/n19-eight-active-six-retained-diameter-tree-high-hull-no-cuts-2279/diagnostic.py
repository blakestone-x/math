"""Independent checks: derive marks by crossings, then screen directly.
Use sine half-angles and trisect the larger width for the interval tests."""
from itertools import combinations, combinations_with_replacement, product
from collections import Counter
from math import isqrt
from fractions import Fraction as F

if not __debug__:
    raise RuntimeError("Assertions required.")


def edge(x,y):
    return min(x,y),max(x,y)


def subsets(items):
    for size in range(len(items)+1):
        yield from map(set, combinations(sorted(items),size))


def fan(shifts):
    D={(i,i+1) for i in range(1,6)}|{(-k,x) for k,x in enumerate(shifts)}
    rank={i:3*i for i in range(1,7)}
    rank.update({-k:3*(x-1)+k+1 for k,x in enumerate(shifts)})
    odd={1,3,5}|{-k for k,x in enumerate(shifts) if x%2==0}
    names=sorted(rank,key=lambda w:(w not in odd,rank[w]))
    # Every retained pair not sharing a mate admits nonadjacent
    # mates or a separate witnessing edge. Even 25 has the first.
    for i,j in combinations(range(1,7),2):
        if (i,j) in D or j==i+2: continue
        good=False
        for a,b in product(range(1,7),repeat=2):
            if edge(i,a) not in D or edge(j,b) not in D: continue
            good |= (edge(a,b) not in D or
                     any(all(edge(y,k) not in D and y!=k
                             for y in (a,b) for k in (t,t+1)) for t in range(1,6)))
        assert good

    def possible(p):
        for d in D:
            if not set(p).isdisjoint(d):
                continue
            a,b,c,f=sorted(p+d,key=names.index)
            diag={edge(a,c),edge(b,f)}
            if d not in diag and not diag<=D:
                return False
        return True

    marks={edge(x,y) for x,y in combinations(names,2)
           if edge(x,y) not in D and possible(edge(x,y))}
    expect={(1,5),(2,6)}
    for j in range(2,5):
        x=names[names.index(j+1)-1]
        y=names[names.index(j)+1]
        expect.add(edge(x,y))
    assert len(marks)==5 and marks==expect
    keep=[x for x in names if x>0]
    gaps={edge(keep[k-1],x) for k,x in enumerate(keep)}
    assert not gaps & D and (gaps & marks)<={(2,5)} and len(gaps)==6

    # Three unordered diameters with six distinct endpoints; then choose
    # the first letter and orientation for every admissible hexagon.
    tests=[]
    for ds in combinations(D,3):
        ends=set().union(*ds)
        if len(ends)<6: continue
        seq=sorted(ends,key=names.index)
        for k,step in product(range(6),(1,-1)):
            b,p,v,f,q,w=[seq[(k+t*step)%6] for t in range(6)]
            assert {edge(b,f),edge(p,q),edge(v,w)}==set(ds)
            need={edge(b,p),edge(f,q),edge(p,v)}
            if need <= gaps:
                tests.append((need,{edge(b,q),edge(p,f)}))
    return D,marks,gaps,tests



def incidence():
    tally=Counter()
    for split in combinations_with_replacement(range(2,6),2):
        D,marks,gaps,tests=fan(split)
        for M in subsets(marks):
            for J in subsets(gaps):
                if len(M)+len(J)<9: continue
                if any((M & ban) and need<=J-M for need,ban in tests): continue
                selected={j for j in range(2,6) if (j-1,j+1) in J}
                s=len(selected)
                l=M & {(1,5),(2,6)}
                z=M & {(2,5)}
                assert s in (2,3,4)
                if s==2:
                    assert len(J)==4 and len(l)==2 and z
                if s==3:
                    assert len(l)+len(z)>=2
                    if len(l)==1:
                        assert len(M)==4 and set(split)<={2,5}
                        if len(set(split))==1: assert split[0] in selected
                # In the geometric equal-turn case every retained hinge is low;
                # 25 cannot be marked, even if combinatorially admitted.
                if s==4 and not l and not z:
                    assert len(M)==3 and set(split)&{3,4}
                for i in range(12):
                    b=11-i
                    if b>=len(J) and b+len(M)+len(J)>=20:
                        tally[s,i]+=1
                        assert i<=2 and 2+b+3*i+i*(i-1)//2<20
                        assert 30-b+11+4+2<40
    print('incidence',sorted(tally.items()))
    assert tally=={(2,0):16,(3,0):100,(3,1):8,(4,0):86,(4,1):15,(4,2):1}


incidence()

def bounds():
    # Alternating Taylor enclosures on [0,1.30].
    def co(x,length=7):
        p=total=F(1)
        for k in range(1,length+1):
            p=-p*x*x/(2*k*(2*k-1))
            total+=p
        return total
    top=F(31416,10000)
    D=F(1261,1000)
    t,r=F(4588,10000),F(655,1000)
    assert co(t)>(1+1/D)/2 and co(r)>1/D and 4*t+2*r>top
    assert (D+F(2,5))**2<3
    lo=F(6,5)
    t,r=F(411,1000),F(585,1000)
    assert co(t)>(1+1/lo)/2 and co(r)>1/lo
    m=F(199,1000)
    assert 4*t+2*r+2*m/lo>top
    assert 2*t*(1+F(1414,1000))+2*r+m/D>top
    assert 6*t+2*r>top
    D=F(1197,1000)
    p=D*D-1
    s=D-1
    assert co(F(581,1000))>1/D
    t=F(827,1000)
    assert top/2-F(581,1000)-s/D<t
    assert t+(top/3-p/lo)/2<lo
    assert F(1732,1000)**2<3
    b=F(98,100)
    assert (2*p+F(1732,1000)*s)*co(lo/2)>b
    assert co(F(129,100),8)<(2-lo**2)/2
    v=(1+lo*lo-b*b)/2
    assert v/lo<co(F(67,100)) and v<F(74,100)
    x=F(73,100)
    assert (lo-1)**2+lo*F(62,100)**2<x*x
    assert x-p/x<s
    assert p>F(4,5)*v-F(4,25)
    assert 1-(1-p)**2/4>F(19,20)**2
    for width in (1-2*p,F(3,5)-p):
        assert width**2+F(1,20)**2<s*s
    assert F(1732,128000)/D**2>F(1,112)
    # Four-turn final case: sin(pi/10)=(sqrt(5)-1)/4.
    assert 5<(1+F(5,4))**2
    print('independent scale, asymmetric hinge and both cap guards passed')


bounds()

Q=1<<47
one=(Q,Q)
zero=(0,0)


def add(*t):
    return sum(p for p,q in t),sum(q for p,q in t)


def neg(t):
    return -t[1],-t[0]


def prod(a,b):
    z=[x*y for x in a for y in b]
    return min(z)//Q,-((-max(z))//Q)


def sq(a):
    top=max(map(abs,a))
    low=0 if a[0]<=0<=a[1] else min(map(abs,a))
    return low**2//Q,-((-top**2)//Q)


def rt(a):
    return isqrt(Q*max(0,a[0])),1+isqrt(Q*a[1])


def cmul(u,v):
    x,y=u
    a,b=v
    return add(prod(x,a),neg(prod(y,b))),add(prod(x,b),prod(y,a))


def csub(u,v):
    return add(u[0],neg(v[0])),add(u[1],neg(v[1]))


def distance(u,v):
    x,y=csub(u,v)
    return add(sq(x),sq(y))



def scale(k,v):
    return (k*v[0],k*v[1]) if k>=0 else (k*v[1],k*v[0])


def inv(x):
    assert x[0]>0
    return Q*Q//x[1],1+(Q*Q)//x[0]


def dmul(x,p):
    return prod(x,p[0]),prod(x,p[1])


def cplus(p,q):
    return add(p[0],q[0]),add(p[1],q[1])


def half(x):
    return x[0]//2,-((-x[1])//2)


def cap(L):
    # L = (second length/diameter)^2. Deliberately use
    # slightly wider endpoints than the supplied implementation.
    return max(L[0],Q*1000000//1197**2),min(L[1],Q-Q//112)


def reject(L):
    return L[1]<L[0]


def rotation(x):
    return add(one,scale(-2,sq(x))),scale(2,prod(x,rt(add(one,neg(sq(x))))))


def even(x,y):
    cx=rt(add(one,neg(sq(x))))
    cy=rt(add(one,neg(sq(y))))
    h=scale(8,prod(prod(x,y),add(prod(cx,cy),neg(prod(x,y)))))
    return add(one,neg(h))


def points(a,b,S):
    # In the two-turn case use the 25-axis, directed to the right.
    # 3,4,1,6 are in the lower half-plane. The signed direction
    # carrying 23 to this frame is the conjugate of the unit 25 ray.
    if len(S)==2:
        L=cap(even(a,b))
        if reject(L): return
        U=rt(L)
        t=add(inv(L),neg(one))
        f=half(add(one,neg(t)))
        u=add(one,neg(f))
        H=rt(add(one,neg(prod(L,sq(u)))))
        A=(prod(U,u),neg(H))
        B=(zero,zero)
        E=(U,zero)
        F=(prod(U,f),neg(H))
        az,bz=rotation(a),rotation(b)
        raw=csub((one,zero),az)
        w=cplus(raw,cmul(az,bz))
        C=dmul(inv(U),(w[0],neg(w[1])))
        D=cmul(raw,C)
        p,q=half(U),half(prod(U,t))
        J25=(p,neg(rt(add(L,neg(sq(p))))))
        J16=(p,add(rt(add(L,neg(sq(q)))),neg(H)))
        return L,[A,B,C,D,E,F],[J25,J16]
    # Three turns; recurrence for the rescaled path.
    x=(one,zero)
    P=[(zero,zero),x]
    for j in range(2,6):
        y=cmul(x,rotation(a if j in S else b))
        x=neg(y[0]),neg(y[1])
        P.append(cplus(P[-1],x))
    return (0,Q),P,[]


def check(a,b,S,M):
    made=points(a,b,S)
    if made is None: return 'unit'
    L,P,C=made
    units=[L]+[distance(P[j-1],P[k-1]) for j,k in M]
    L=cap((max(t[0] for t in units),min(t[1] for t in units)))
    if reject(L): return 'unit'
    z=[distance(P[j-2],P[j]) for j in S]
    if len(S)==3: z.append(scale(4,sq(a)))
    common=max(0,max(t[0] for t in z)),min(L[1],min(t[1] for t in z))
    if reject(common): return 'seams'
    # v = h/(c+sqrt(c^2-h)), and direction to the support midpoint.
    c2=add(one,neg(half(half(common))))
    h=add(one,neg(L))
    c=rt(c2)
    v=prod(h,inv(add(c,rt(add(c2,neg(h))))))
    alpha=prod(v,inv(c))
    for j in S:
        m=dmul(half(one),cplus(P[j-2],P[j]))
        C.append(cplus(P[j-1],dmul(alpha,csub(m,P[j-1]))))
    U=P+C
    distances=[distance(U[i],U[j]) for i,j in combinations(range(len(U)),2)
               if not (j<6 and i+1==j)]
    if any(l>L[1] or r<sq(v)[0] for l,r in distances): return 'distance'
    # Reverse greedy: take the largest available lower endpoint first.
    last=L[0]
    k=0
    for l,r in sorted(distances,reverse=True):
        if l>0 and r<last:
            k+=1
            last=l
    if k>=8: return 'palette'


def even4(a):
    y=scale(2,a)
    C=rt(add(one,neg(sq(a))))
    l=add(one,neg(sq(y)))
    W=prod(y,add(one,l))
    L=cap(sq(W))
    if reject(L) or l[0]>=W[1]: return 'scale'
    h=add(one,neg(L))
    v=prod(h,inv(add(C,rt(add(sq(C),neg(h))))))
    r=add(L,neg(sq(v)))
    # Test squared inequalities; use r=L-v^2.
    if r[0]>0:
        cuts=[scale(4,sq(v))]
        for u in (y,l):
            cuts.extend([sq(prod(r,u)),add(sq(v),prod(r,sq(u))),sq(u)])
        if all(t[1]<z[0] for t,z in zip(cuts,cuts[1:])):
            return 'ratio'
    if sq(y)[1]>4*h[0] or l[0]<=0: return
    f=prod(h,inv(l))
    ok=0
    for p,q in [(l,f),(f,l)]:
        width=add(p,scale(-2,q))
        if width[1]<=0: continue
        ok+=1
        # Rationalize depth to avoid endpoint cancellation.
        loss=sq(half(add(p,neg(q))))
        depth=prod(loss,inv(add(rt(L),rt(add(L,neg(loss))))))
        if width[1]**2+depth[1]**2>=v[0]**2: return
    if ok<=1: return 'caps'


def verify(S,M):
    d=1 if len(S)==4 else 2
    start=[(0,Q*5//16)] if d==1 else [(0,Q//2)]*2
    stack=[(start,0)]
    count=Counter()
    deepest=0
    while stack:
        box,k=stack.pop()
        what=even4(box[0]) if d==1 else check(*box,S,M)
        if what:
            count[what]+=1
            deepest=max(deepest,k)
        else:
            j=max(range(d),key=lambda i:box[i][1]-box[i][0])
            a,b=box[j]
            assert b-a>=3 and k<48,(S,M,k,box)
            cuts=[a,(2*a+b)//3,(a+2*b)//3,b]
            for l,r in zip(cuts,cuts[1:]):
                child=box.copy()
                child[j]=(l,r)
                stack.append((child,k+1))
    print('trisection',S,M,sorted(count.items()),deepest,flush=True)


unit=((1,5),(2,5),(2,6))
verify((2,3,4,5),())
for S in [(2,3),(2,4),(2,5),(3,4)]: verify(S,unit)
for S in [(2,3,4),(2,3,5)]:
    for M in combinations(unit,2): verify(S,M)
