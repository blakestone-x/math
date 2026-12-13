"""Independent checks: derive marks by crossings, then screen directly.
Use sine half-angles and trisect the larger width for the last test."""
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
    D={(i,i+1) for i in range(1,7)}|{(-k,x) for k,x in enumerate(shifts)}
    rank={i:3*i for i in range(1,8)}
    rank.update({-k:3*(x-1)+k+1 for k,x in enumerate(shifts)})
    odd={1,3,5,7}|{-k for k,x in enumerate(shifts) if x%2==0}
    names=sorted(rank,key=lambda w:(w not in odd,rank[w]))
    for d in D:
        assert any(all(x==y or edge(x,y) not in D for x in d for y in f)
                   for f in D if set(d).isdisjoint(f))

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
    expect={(1,7),(2,6)}
    for j in range(2,6):
        x=names[names.index(j+1)-1]
        y=names[names.index(j)+1]
        expect.add(edge(x,y))
    assert len(marks)==6 and marks==expect
    keep=[x for x in names if x>0]
    gaps={edge(keep[k-1],x) for k,x in enumerate(keep)}
    assert not gaps & (D|marks) and len(gaps)==7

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


def placements(D,t):
    # First arrange the retained letters in path order, requiring just
    # diameter separation. Then assign the inserted vertex to any
    # available position, including either end, testing its own edge.
    gap=5 if t==4 else 6
    def grow(prefix):
        if len(prefix)==7:
            for k in range(10):
                if k not in prefix and abs(k-prefix[t-1])>=gap:
                    yield (k,*prefix)
            return
        for k in range(10):
            if k in prefix: continue
            if prefix and abs(k-prefix[-1])<gap: continue
            yield from grow(prefix+[k])
    rows=list(grow([]))
    for P in rows:
        assert len(set(P))==8 and all(abs(P[x]-P[y])>=gap for x,y in D)
    return rows


def ledger():
    raw=Counter()
    final=Counter()
    for u in (1,2):
        a=7+u
        for shifts in combinations_with_replacement(range(2,7),u):
            D,marks,gaps,tests=fan(shifts)
            interior=set(shifts)&{3,4,5}
            if u==1 and interior:
                paths=placements(D,shifts[0])
                print('diameter-assignment prefix',shifts,len(paths))
            # In a fan with l leaves, at most l-1 adjacent sibling edges.
            eps=0
            for t in range(2,7):
                leaves=shifts.count(t)+int(t in (2,6))
                eps+=max(0,leaves-1)
            assert eps==u-len(interior)
            for M in subsets(marks):
                for J in subsets(gaps):
                    if len(M)+len(J)<=a: continue
                    if any(block & M and req<=J for req,block in tests):
                        continue
                    S={x for x in range(2,7) if (x-1,x+1) in J}
                    o=len(J)-len(S)
                    slots={(x,y) for x in S for y in {x-1,x+1}
                           if y in {2,6}|interior and 2<=y<=6}
                    for i in range(20-a):
                        b=19-a-i
                        if len(J)>b or b+len(M)+len(J)<20: continue
                        raw[u,i]+=1
                        assert i<=2 and b+3*i+i*(i-1)//2+2+u+eps<20
                        # Test existence of an attachment count F, path
                        # count k and actual sibling count g. No algebraic
                        # use of the paper's compressed incidence rule.
                        allowed=False
                        for f,k,g in product(range(min(a,b-o)+1),range(1,b+1),range(eps+1)):
                            if f+b-k+3*i+g<20: continue
                            if 2*len(S)>2*k+2*(b-f)+len(slots): continue
                            allowed=True
                            if u==1 and interior and i==1:
                                assert f==8 and k==1
                            if u==2 and not interior:
                                assert 2*len(S)==2*k+2*(b-f)+2 and len(slots)==2
                        if not allowed: continue
                        if u==2:
                            assert len(M)==6 and o==1 and len(S)==3+i and {3,5}<=S
                            if interior:
                                assert any(set(range(l,l+4))<=S for l in (2,3))
                                final['run']+=1
                            else:
                                final['terminals']+=1
                            continue
                        pivot=shifts[0]
                        if i==2:
                            assert pivot in (3,5) and len(M)==6 and {pivot-1,pivot,pivot+1}<=S
                            final['bisected']+=1
                            continue
                        assert i==1
                        if interior:
                            unit=4 if pivot==4 else 5
                            for P in paths:
                                if all(abs(P[x]-P[y])>=unit for x,y in M):
                                    assert any(abs(P[x]-P[y])<=1 for x,y in combinations(S,2))
                            final['zig']+=1
                            continue
                        reverse=lambda x:8-x if x and pivot==6 else x
                        ms={edge(reverse(x),reverse(y)) for x,y in M}
                        ss={reverse(x) for x in S}
                        assert 2 in ss
                        assert {(1,7),(2,6),(0,4)}<=ms
                        if len(ms)==6:
                            if ss & {4,6}:
                                final['subturn']+=1
                            else:
                                assert ss=={2,3,5}
                                final['xxyxy']+=1
                        else:
                            assert len(ms)==5
                            if (2,5) not in ms:
                                assert ss=={2,3,4,6}
                                final['xxxyx']+=1
                            else:
                                assert (4,7) not in ms and ss=={2,3,5,6}
                                final['xxyxx']+=1
    print('first',sorted(raw.items()),sum(raw.values()))
    print('survivors',sorted(final.items()),sum(final.values()))
    assert raw=={(1,0):817,(1,1):104,(1,2):4,(2,0):756,(2,1):72,(2,2):2}
    assert final==dict(zig=82,bisected=4,subturn=10,run=6,terminals=10,
                       xxyxy=4,xxxyx=4,xxyxx=4)


ledger()


def scalars():
    # Direct rational checks using 8-term Taylor lower bounds and
    # upper and lower decimal enclosures for radicals.
    def co(x):
        p=total=F(1)
        for k in range(1,8):
            p=-p*x*x/(2*k*(2*k-1))
            total+=p
        return total
    for h,g,t,k in [(1200,411,585,0),(1174,387,551,1),
                    (1144,356,507,2),(1160,373,531,3)]:
        D=F(h,1000)
        x=F(g,1000)
        y=F(t,1000)
        assert co(x)>(D+1)/(2*D) and co(y)>1/D
        z=F(31416,10000)-2*y
        if k==1:
            z-=(D-1)/D
        assert (24,24,36,32)[k]*x*x>z*z
        if k>0:
            w=F(1962,10000)
            assert D*D-F(1,4)<(w+F(866025,1000000))**2
        if k>=2:
            for b in ([D/7,F(1,6)] if k==2 else [D/6,F(1,5)]):
                assert D*D-1<b*b+F(173205,100000)*b
    print('four projective bounds and attachment scales passed')


scalars()
Q=1<<44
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


def check(x,y,word):
    if y[0]>x[1]:
        return 'outside'
    a=rt(add(one,neg(sq(x)))),x
    b=rt(add(one,neg(sq(y)))),y
    v=prod(prod(x,y),cmul(a,b)[0])
    h=(8*v[0],8*v[1])
    L=add(one,neg(h))
    if 110*h[1]<Q or 400*L[1]<289*Q:
        return 'scale'
    dx=rt(add(sq(a[0]),neg(h)))
    den=add(dx,a[0])
    assert den[0]>0
    m=(Q*h[0]//den[1],-((-Q*h[1])//den[0]))
    turns={'x':cmul(a,a),'y':cmul(b,b)}
    factors={key:(neg(t[0]),neg(t[1])) for key,t in turns.items()}
    points=[(zero,zero),(one,zero)]
    v=(one,zero)
    doubles=[]
    for char in word:
        if char=='x':
            bx,by=cmul(a,v)
            doubles.append(csub(points[-1],(prod(m,bx),prod(m,by))))
        v=cmul(factors[char],v)
        points.append((add(points[-1][0],v[0]),add(points[-1][1],v[1])))
    for first,last in [(0,6),(1,5)]:
        p,q=distance(points[first],points[last])
        if q<L[0] or p>L[1]:
            return 'ordinary'
    sorted_intervals=sorted([distance(u,v) for u,v in combinations(points+doubles,2)],
                            reverse=True)
    last=L[0]
    count=0
    for l,r in sorted_intervals:
        if r<last and l>0:
            count+=1
            last=l
    if count>=8:
        return 'eight'


def cover(word):
    start=(0,Q//2)
    todo=[(start,start,0)]
    leaves=Counter()
    deepest=0
    while todo:
        x,y,depth=todo.pop()
        proof=check(x,y,word)
        if proof:
            leaves[proof]+=1
            deepest=max(deepest,depth)
            continue
        assert depth<50, (word,x,y,depth)
        xwide=(x[1]-x[0]>=y[1]-y[0])
        lo,hi=x if xwide else y
        assert hi-lo>=3
        p=[lo,(2*lo+hi)//3,(lo+2*hi)//3,hi]
        for a,b in zip(p,p[1:]):
            todo.append(((a,b),y,depth+1) if xwide else (x,(a,b),depth+1))
    print(word,sorted(leaves.items()),'max trisection depth',deepest)


for word in ('xxyxy','xxxyx','xxyxx'):
    cover(word)
