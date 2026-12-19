"""Exact finite tests of crowded-index estimates. No external packages."""
from fractions import Fraction as Q
from itertools import combinations
from random import Random

if not __debug__:
    raise RuntimeError("Enable assertions")


def crossing(a,b):
    if a[0]==b[0]:
        return None
    return Q(b[1]-a[1],a[0]-b[0])


def eval_line(line,t):
    s,b=line[:2]
    return s*t+b


def check(lines,A):
    N=len(lines)
    V=max(s for s,b,c in lines)
    assert all((s<t) for s,b,c in lines for t,d,e in lines if c<e)
    # h=A*(1-|t|) on [-1,1]. Use H=N*A, m=N.
    split={Q(-1),Q(0),Q(1)}
    jump=0
    for a,b in combinations(lines,2):
        t=crossing(a,b)
        if t is not None and -1<t<1:
            split.add(t)
            if a[2]!=b[2]:
                jump+=2*A*(1-abs(t))
    cuts=sorted(split)
    for u,v in zip(cuts,cuts[1:]):
        h=(A if v<=0 else -A,A)
        order=sorted(lines,key=lambda l:eval_line(l,(u+v)/2))
        # Detect all possible changes of the maximizing index in Z_k
        translated=[(s-j*h[0],b-j*h[1]) for j,(s,b,c) in enumerate(order)]
        for a,b in combinations(translated,2):
            t=crossing(a,b)
            if t is not None and u<t<v:
                split.add(t)
    cuts=sorted(split)
    area=0
    def excesses(order,t):
        result=[]
        h=A*(1-abs(t))
        for j,l in enumerate(order):
            if j==0:result.append(0)
            else:
                gap=eval_line(l,t)-eval_line(order[j-1],t)
                result.append(max(0,result[-1]+h-gap))
        return result
    def potential(order,t):
        return sum(x[2]*z for x,z in zip(order,excesses(order,t)))
    total=0
    for u,v in zip(cuts,cuts[1:]):
        t=(u+v)/2
        order=sorted(lines,key=lambda l:eval_line(l,t))
        n=sum(z>0 for z in excesses(order,t))
        area+=n*(v-u)
        delta=potential(order,v)-potential(order,u)
        assert abs(delta)<=(V+N*A)*n*(v-u)
        total+=delta
        positions=[eval_line(l,t) for l in order]
        assert sum(max(0,2*A+b-c)**2 for b,c in zip(positions,positions[1:]))>=n*A*A
    assert jump==-total
    assert area*(V+N*A)>=jump


if __name__=="__main__":
    rnd=Random(12934)
    check([(k,0,-1 if k<=6 else 1) for k in range(1,13)],Q(1,7))
    check([(1,-2,-1)]*4+[(5,-2,1)]*6,Q(3,4))
    count=2
    for _ in range(150):
        n=rnd.randrange(3,10)
        slopes=[rnd.randrange(9) for j in range(n)]
        lines=[(s,rnd.randrange(-4,5),-1 if s<4 else 1) for s in slopes]
        check(lines,Q(rnd.randrange(1,8),7))
        count+=1
    print(f"PASS {count} exact crossing tests including coincident lines")
