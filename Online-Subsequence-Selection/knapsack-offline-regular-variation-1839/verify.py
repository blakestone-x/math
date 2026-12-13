"""Exact rational diagnostics. Surrogate tents in the last checks replace
the Gaussian only to test integration and clock identities without rounding.
They are NOT used to deduce a Gaussian law or any asymptotic assertion.
Run python3 -IB verify.py. Standard library only.
"""
from collections import Counter
from fractions import Fraction as Q
from itertools import product
from math import floor,ceil

zero,one=Q(0),Q(1)
count=Counter()


def mass(law,t):
    return sum(x*p for x,p in law if x<=t)


def rank(law,v):
    t=min(x for x,p in law if mass(law,x)>=v)
    tie=sum(p for x,p in law if x==t)
    b=sum(x*p for x,p in law if x<t)
    f=(v-b)/(t*tie)
    assert 0<f<=1
    return t,f


def soft(law,v):
    t,f=rank(law,v)
    return tuple(sum(p*(x**r)*(1 if x<t else f if x==t else 0)
                     for x,p in law) for r in range(3))


def dual(word):
    return min((z+sum(max(zero,1-z*x) for x in word),z)
               for z in [zero]+[1/x for x in word])


def block(word):
    value,z=dual(word)
    conventional=max(j for j in range(len(word)+1) if sum(sorted(word)[:j])<=1)
    assert floor(value)==conventional
    for h in range(1,len(word)):
        old,c=dual(word[h:])
        A=lambda t:sum(max(zero,1-x*t) for x in word[:h])
        assert A(z)<=value-old<=A(c)
        count['dual block squeezes']+=1
    return value


def integral(law,n):
    assert n*mass(law,1)>=2
    u=Q(1,n)
    prices=sorted({zero,one}|{1/x for x,p in law})
    rows=[(z,z-w,n*mass(law,1/z)) for w,z in zip(prices,prices[1:])]
    H=sum(dz*min(1,mu) for z,dz,mu in rows)
    c,m,q=soft(law,u)
    assert m==u and H==n*c and n*q-u>=0
    for x,p in law:
        if mass(law,x)<=one and x<=1:
            # Lift all breakpoints, not just those around the central rank.
            assert soft(law,mass(law,x))[2]==sum(y*y*r for y,r in law if y<=x)
    central=[(z,dz,mu) for z,dz,mu in rows if z>1 and Q(1,2)<=mu<=2]
    for z,dz,mu in central:
        t,_=rank(law,u)
        var=n*sum(x*x*p for x,p in law if z*x<=1)-mu*mu/n
        assert abs(var-(n*q-u))<=(max(t,1/z)+(mu+1)/n)*abs(mu-1)
        count['variance replacements']+=1
    # Positive-part kernel at each offset e. Integrate the inverse graph
    # exactly as a step function, retaining half-open endpoints.
    for e in (Q(1,20),Q(1,8),Q(1,4),Q(2,5),Q(1,2)):
        left=sum(dz*max(zero,e-abs(mu-1)) for z,dz,mu in central)
        grid=sorted({zero,e}|{abs(mu-1) for z,dz,mu in rows if abs(mu-1)<e})
        right=zero
        for a,b in zip(grid,grid[1:]):
            x=(a+b)/2
            lo=1/rank(law,u*(1+x))[0]
            hi=1/rank(law,u*(1-x))[0]
            empirical=sum(dz for z,dz,mu in rows if z>1 and 1-x<=mu<1+x)
            assert empirical==hi-lo
            right+=(b-a)*(hi-lo)
            count['inverse slices']+=1
        assert left==right
        count['integrated tents']+=1
    return H,rows


def lp_tests():
    support=(Q(1,5),Q(2,5),Q(4,5),Q(1))
    for masses in ((1,1,1,1),(1,2,4,2),(2,3,1,5),(5,5,2,2),(1,1,8,12)):
        law=tuple((s,Q(a,sum(masses))) for s,a in zip(support,masses))
        for n in range(3,43):
            if n*mass(law,1)<2:
                continue
            H,rows=integral(law,n)
            if n>5:
                continue
            avg=pint=zero
            for picks in product(law,repeat=n):
                w=one
                word=[]
                for x,p in picks:
                    w*=p
                    word.append(x)
                frac=block(word)
                profile=sum(dz*min(1,sum(x for x in word if z*x<=1))
                            for z,dz,mu in rows)
                assert profile==frac
                avg+=w*frac
                pint+=w*floor(frac)
                count['sample LPs']+=1
            assert zero<=H-avg<=H-pint<=H-avg+1
            count['iid laws by horizon']+=1


def period(h,b):
    # Integrate a Rademacher phase sum exactly at every linear breakpoint,
    # both coarser and finer than the kernel scale.
    def tent(x):
        return max(zero,h-abs(x))/2
    L=ceil(h/b)+2
    knots={zero,one}
    def values(t):
        return b*sum(tent((i-t)*b) for i in range(-L,L+1))
    for i,j in product(range(-L,L+1),(-1,0,1)):
        x=i+j*h/b
        if 0<=x<=1:
            knots.add(x)
    grid=sorted(knots)
    a=sum((v-u)*(values(v)+values(u))/2 for u,v in zip(grid,grid[1:]))
    assert a==h*h/2
    if 2*h<b:
        assert values(zero)>values(Q(1,2))
        count['nonconstant phase profiles']+=1
    count['exact period averages']+=1


def clocks():
    # Synthetic rank clocks h_j=j^(alpha(d+1)), with alpha even.
    # Direct pulse window sum of the tent versus its change-of-time area.
    for alpha,d,j in product((4,6,8),(1,2),(3,4,5,8,16,32)):
        h=j**(alpha*(d+1))
        q=j**(alpha//2)
        W=h//q
        assert W*q==h
        assert h+W<(j+1)**(alpha*(d+1))-(j+1)**(alpha*(d+1)-alpha//2)
        # sum_{r=-W}^W (1-|r|/W)_+ = W
        area=Q(2*W+1)-Q(2*W*(W+1),2*W)
        assert Q(alpha*q,j)*area/2==Q(alpha*h,2*j)
        count['pulse clock identities']+=1


if __name__=="__main__":
    lp_tests()
    for h,b in product((Q(1,3),Q(3,4),Q(5,6),Q(1),Q(3,2)),
                       (Q(1,7),Q(1,4),Q(1,2),Q(1),Q(7,4),Q(3),Q(4),Q(6))):
        period(h,b)
    clocks()
    assert min(count.values())>0
    for k,v in sorted(count.items()):
        print(k,v)

