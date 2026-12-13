"""Exact rational certificate for the fixed-rank profile theorem.
Python 3.10+, standard library only. No floating-point inputs or outputs.
"""
from fractions import Fraction as F
from math import comb
from itertools import combinations_with_replacement
if not __debug__:
    raise SystemExit("Run without -O: assertions are required.")

def T(n):
    return n*(n+1)//2

def volume(q):
    """P_i = i! times the ordered volume. First failed test split."""
    P=[F(1)]
    for i,r in enumerate(q,1):
        P.append(r**i-sum(comb(i,h)*P[h]*(r-q[h])**(i-h) for h in range(i)))
    return P

def f(q):
    return sum(p/x**j for j,(p,x) in enumerate(zip(volume(q),q),1))

def grad(q):
    """Differentiate the recurrence in the open strictly ordered chamber."""
    assert all(0<x<y for x,y in zip(q,q[1:]))
    P=volume(q)
    ans=[]
    for b in range(len(q)):
        G=[F(0)]
        for i,r in enumerate(q,1):
            dr=int(b==i-1)
            a=i*r**(i-1)*dr
            for h in range(i):
                u=r-q[h]
                m=i-h
                a-=comb(i,h)*(G[h]*u**m + P[h]*m*u**(m-1)*(dr-int(h==b)))
            G.append(a)
        ans.append(sum(G[j-1]/x**j-j*int(j==b+1)*P[j-1]/x**(j+1)
                       for j,x in enumerate(q,1)))
    assert sum(x*g for x,g in zip(q,ans))==-f(q)
    return ans

def certified(label,x,digits=14):
    y=x*10**digits
    k=y.numerator//y.denominator
    assert k<=y<k+1
    print(label,': floor(10^'+str(digits)+' * value) =',k)

def profile(n):
    if n==5:
        return tuple(F(v,10**4) for v in (16821,23194,29500,36261,44224))
    if n==6:
        return tuple(F(v,10**12) for v in
                     (1818748209875,2479091041953,3116443352617,
                      3773853974301,4486509022774,5325354398480))
    a=F(1) if n<=4 else F(7,4)
    return tuple((a+j)/(1+2*a/(n+1)) for j in range(1,n+1))

def bounds():
    y=profile(6)
    c=min(-x for x in grad(y))
    L=21*c
    H=f(y)
    assert F(13037406288,10**10)<L<=H<F(13037406289,10**10)
    certified('6 lower',L)
    certified('6 upper',H)
    for k in range(1,6):
        Y=sum(y[:k])
        t=T(k)
        assert Y>t
        reject=c*(Y**2/t+(21-Y)**2/(21-t))
        assert reject>H
        certified('6 excluded prefix '+str(k)+' lower',reject)
    for n in range(1,8):
        x=profile(n)
        assert 0<x[0] and all(a<b for a,b in zip(x,x[1:]))
        assert sum(x)==T(n) and all(sum(x[:j])>T(j) for j in range(1,n))
        if n!=6:
            assert f(x)<F(1303,1000)<L
            certified('other '+str(n)+' upper',f(x))
    a=F(7,4)
    s=sum((j+a)**-2 for j in range(1,8))
    assert (1+2*a/8)*(1+a)*s==f(profile(7))
    assert 2*a*s>F(9,8)
    certified('decreasing tail, 2a S_7',2*a*s)
    # RHS = 1+(n+1-a^2)/(n+1+a)^2 <= 1+1/(n+1) <= 9/8.
    certified('gap to 1303/1000',L-F(1303,1000))

def independent_checks():
    """Direct mean recurrence on remaining slots; test all small ties and scales.
    If a rank falls in (q_{i-1},q_i], greedy deletes slot i.
    Ranks above the last threshold do nothing.
    """
    from functools import cache
    @cache
    def clock(q):
        if not q:return F(0)
        return (1+sum((q[i]-(q[i-1] if i else 0))*clock(q[:i]+q[i+1:])
                      for i in range(len(q))))/q[-1]
    cnt=0
    for n in range(1,9):
        for p in combinations_with_replacement(range(1,8),n):
            q=tuple(F(t,7) for t in p)
            assert clock(q)==f(q)
            cnt+=1
    for n in range(1,8):
        q=tuple(x/T(n) for x in profile(n))
        assert q[-1]<=1 and clock(q)==f(q)
        cnt+=1
    print('exact greedy state recursions:',cnt)
    cnt=0
    for i in range(1,30):
        for a in (F(-1,2), F(0), F(1), F(7,4), F(21,5)):
            q=tuple(j+a for j in range(1,i+1))
            assert volume(q)[-1]==(1+a)*(i+1+a)**(i-1)
            cnt+=1
    print('progression volumes:',cnt)

if __name__=='__main__':
    bounds()
    independent_checks()
    print('PASS')
