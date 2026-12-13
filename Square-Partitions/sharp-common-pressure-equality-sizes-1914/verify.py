"""Exact finite diagnostics for common-pressure equality sizes. No random or floating point steps."""
from fractions import Fraction as F
from itertools import product, combinations
from functools import lru_cache


# Pairs represent a+b sqrt(3) over rationals, and sites are vectors of such pairs.
def q(a, b=0):
    return F(a), F(b)


def plus(x, y):
    return x[0]+y[0], x[1]+y[1]


def minus(x, y):
    return x[0]-y[0], x[1]-y[1]


def mul(x, y):
    a,b = x
    c,d = y
    return a*c+3*b*d, a*d+b*c


def pos(x):
    a,b = x
    if b == 0:
        return a > 0
    if a == 0:
        return b > 0
    if a*b > 0:
        return a > 0
    return a*a > 3*b*b if a > 0 else 3*b*b > a*a


def add(*vs):
    x,y=q(0), q(0)
    for a,b in vs:
        x,y=plus(x,a),plus(y,b)
    return x,y


def sub(u,v):
    return minus(u[0],v[0]),minus(u[1],v[1])


def scale(t,v):
    return mul(t,v[0]),mul(t,v[1])


def dot(u,v):
    return plus(mul(u[0],v[0]),mul(u[1],v[1]))


def cross(u,v):
    return minus(mul(u[0],v[1]),mul(u[1],v[0]))


def square(u):
    return dot(u,u)


def turn(u, t):
    # t=(cos,sin)
    return minus(mul(t[0],u[0]),mul(t[1],u[1])),plus(mul(t[1],u[0]),mul(t[0],u[1]))


r3=q(0,1)
h=F(1,2)
half3=q(0,h)
C,S=F(60,61), F(11,61)
F0,G=F(24,25), F(7,25)
origin=(q(0),q(0))


@lru_cache(None)
def piece(shape, facing, both=False):
    """Relative site data; return sites, (tip,direction) and hidden index set."""
    if shape=='flower':
        assert square(facing)==q(1)
        ring=[turn(facing,(half3,q(h)))]
        for _ in range(5):
            ring.append(turn(ring[-1], (q(h),half3)))
        tips=[(scale(r3,facing),facing)]
        if both:
            tips.append(tuple(scale(q(-1),v) for v in tips[0]))
        sites=[origin]+ring+[p for p,_ in tips]
    else:
        r,sign=shape, facing
        R=q(0,F(r,3))
        u=(q(0),q(sign))
        U=(half3,q(-sign*h))
        V=(q(0,-h),q(-sign*h))
        tips=[(scale(R,v),v) for v in (V,U,u)]
        sites=[]
        for i in range(r+1):
            for j in range(r-i+1):
                sites.append(scale(q(F(1,r)),add(*(scale(q(k),p) for (p,_),k in zip(tips,(i,j,r-i-j))))))
    assert len(set(sites))==len(sites)
    assert all(p in sites for p,_ in tips)
    neighbors={p:set() for p in sites}
    for p,t in combinations(sites,2):
        d2=square(sub(p,t))
        if d2==q(1):
            neighbors[p].add(t)
            neighbors[t].add(p)
        else:
            assert pos(minus(d2,q(1)))
    assert {p for p in sites if len(neighbors[p])==2}=={p for p,_ in tips}
    assert all(len(N) in (2,3,4,6) for N in neighbors.values())
    hidden={p for p in sites if len(neighbors[p])==6}
    assert hidden==({origin} if shape in ('flower',3) else set())
    offsets={p:(F(4,3) if p in hidden else F(1)) for p in sites}
    for p in sites:
        for t in neighbors[p]:
            opp=neighbors[p]&neighbors[t]
            assert len(opp) in (1,2)
            num=1+offsets[p]+offsets[t]-sum(offsets[w] for w in opp)
            if len(opp)==1:
                assert p not in hidden and t not in hidden
            assert num>0
    for p,u in tips:
        for t in sites:
            if t==p:
                continue
            v=sub(p,t)
            assert pos(dot(v,u)) and not pos(minus(mul(q(F(3,4)),square(v)),mul(dot(v,u),dot(v,u))))
    return tuple(sites),tuple(tips)


def assemble(word,extra):
    """Construct every position from the formulas, then match tips independently by unit distance."""
    k=len(word)
    sides=[3]+list(word)+[3]
    X=q(0)
    start=None
    data=[]
    for i,r in enumerate(sides):
        sign=(-1)**i
        if i:
            X=plus(X,q(F(r+sides[i-1],2)+C))
        R=q(0,F(r,3))
        center=(X,q(sign*S/2,sign*F(r,6)))
        if i in (0,k+1):
            radial=(q(0,h if i==0 else -h),q(-sign*h))
            data.append((center,piece('flower',radial,i==0 and extra>0)))
            if i==0:
                start=center
                axis=scale(q(-1),radial)
        else:
            data.append((center,piece(r,sign)))
            T=add(center,(q(0),q(sign,sign*F(r,3))))
            toward=(q(-G),q(-sign*F0))
            data.append((sub(T,scale(r3,toward)),piece('flower',toward)))
    for j in range(1,extra+1):
        cen=add(start,scale(q(j,2*j),axis))
        data.append((cen,piece('flower',scale(q(-1),axis),j<extra)))
    blocks=[tuple(add(o,v) for v in sites) for o,(sites,_) in data]
    tips=[(i,add(o,T),u) for i,(o,(_,ts)) in enumerate(data) for T,u in ts]
    matched=[0]*len(tips)
    links=set()
    for a,b in combinations(range(len(tips)),2):
        i,p,u=tips[a]
        j,t,w=tips[b]
        if i==j:
            continue
        v=sub(t,p)
        if square(v)!=q(1):
            continue
        assert pos(minus(dot(v,u),half3)) and pos(minus(dot(scale(q(-1),v),w),half3))
        for node,tip,d in ((i,p,v),(j,t,scale(q(-1),v))):
            for site in blocks[node]:
                if site!=tip:
                    assert pos(minus(dot(d,sub(tip,site)),q(h)))
        matched[a]+=1; matched[b]+=1
        assert (i,j) not in links
        links.add((i,j))
    assert set(matched)=={1} and len(links)==len(blocks)-1
    reached={0}
    for _ in blocks:
        for i,j in links:
            if i in reached or j in reached:
                reached.update((i,j))
    assert len(reached)==len(blocks)
    non=0
    for i,j in combinations(range(len(blocks)),2):
        if (i,j) in links:
            continue
        for p,t in product(blocks[i],blocks[j]):
            dif=sub(p,t)
            assert pos(minus(square(dif),q(4)))
            non+=1
    n=sum(map(len,blocks))
    assert n==16+9*extra+sum({1:11,2:14,3:18}[j] for j in word)
    return n,len(links),non


def arith():
    assert C*C+S*S==F0*F0+G*G==1 and 0<S<G<h
    assert 2*C+F(3,2)-F0-G*F(7,4)>2
    assert 1+F(5,6)+S>2 and 2+2*C-2*F0>2
    assert C>F(7,8) and C+F(5,6)+3+h-F0-F(7,4)*G>2
    assert F(7,4)*G<F0 and F(5,3)*F0>1
    for z in (F(9,10),F(1)):
        X=F(7,36)
        assert z/7<X<(2*z-F(1,4))/7
        mn=z+F(3,2)-X
        mx=2*z+F(5,4)-X
        assert mx-mn==z-F(1,4)
        assert all(mn<y<mx for y in (z+F(3,2), z+F(7,4),F(3,2)+6*X))
        low=z+F(3,2)-(2*z-F(1,4))/7
        assert 12*low+3*(z+F(7,4))-(F(3*15,2)+F(3,4)+12*z)==3*(1-z)/7
        assert 6*(low-F(3,2))>3*z
        assert F(9,4)-z>z-F(1,4) and z+F(3,4)>F(3,2)
        assert 3*z+1-(2*z+F(5,4))==z-F(1,4)
    vals={11*b+14*c for b,c in product(range(5),range(4)) if 11*b+14*c<=44}
    least=[min(v for v in vals if v%9==i) for i in range(9)]
    assert least==[0,28,11,39,22,14,33,25,44]
    assert 16+max(least)-9==51
    return least


if __name__=='__main__':
    if not __debug__:
        raise RuntimeError("enable assertions")
    print("Least nonnegative representatives:",arith())
    totals=[0,0,0]
    count=0
    for k in (1,2,3):
        for word in product((1,2,3),repeat=k):
            for ext in (0,1,2):
                totals=[x+y for x,y in zip(totals,assemble(word,ext))]
                count+=1
    print("Assemblies / sites / bridges / nonincident site pairs:",count,*totals)
    print("Local pieces and strict clearances: PASS")
