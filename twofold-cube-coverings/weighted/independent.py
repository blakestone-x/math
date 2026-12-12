"""Audit the six-column table on standard input. Integer arithmetic throughout."""
import sys
from math import gcd

def maximize(cap,items):
    # Unbounded knapsack with unit slack and exact integer costs.
    # Once the Bellman vector repeats up to translation, every later one does.
    width=max(w for w,v in items)
    period=1
    # Determine a maximum-density item by cross multiplication.
    gain=0
    for w,v in items:
        if v*period>gain*w:
            period,gain=w,v
    dp=[0]
    streak=0
    for t in range(1,cap+1):
        best=dp[-1]
        for w,v in items:
            if w<=t:
                best=max(best,dp[t-w]+v)
        dp.append(best)
        if t>=period and best==dp[t-period]+gain:
            streak+=1
        else:
            streak=0
        if streak>=width:
            jumps=(cap-t)//period+1
            return dp[cap-jumps*period]+jumps*gain
    return dp[-1]

def margin(n,h,m):
    N=1<<n
    excess=(n+1)*m-h*N
    cap=(h+1)*excess-m
    if cap<0:
        return -cap,h
    s=(-1)**(1+n//2)
    # Homogeneous quadratic correction, numerator over N.
    def quadratic(x,y):
        return (y-s*x)**2-4*x*x
    lowerN=N*(3*m-(1-s)*excess)+quadratic(m,excess)
    # Directional derivative of quadratic along (-1,-n-1).
    deriv=(quadratic(m-1,excess-n-1)-quadratic(m+1,excess+n+1))//2
    A=n*(h+1)
    U=N*A
    Cnum=max(0,(6+2*h*s)*U+(1-s)*h*N*n-deriv*A-h*(n+1)*N)
    # Every g>=2, including positive even values, competes in the DP.
    # Reward denominator U*A. Charges in units of 1/h.
    items=[]
    for g in range(2,n+2-h):
        cost=h*(g-1) if g%2 else (h+1)*g
        weight=(g-1)*(g+h)
        profit=U*(A*g*(g-1)-g*weight)+Cnum*weight
        items.append((cost,profit))
    optimum=maximize(cap,items)
    return (lowerN-excess*N)*A*A-optimum,U*A

def reduced(pair):
    a,b=pair
    d=gcd(a,b)
    return a//d,b//d

def check(data):
    assert next(data).split()==['n','h','parity','lower','gain','exclusion_margin']
    seen=set()
    print('n h excluded exclusion_margin next_gap')
    for row in data:
        if not row.strip():continue
        n,h,base,lower,gain=map(int,row.split()[:5])
        assert (n,h) not in seen
        seen.add((n,h))
        assert lower==base+gain
        def capacity(m):return ((n+1)*m-h*(1<<n))*(h+1)-m
        assert capacity(base-1)<0<=capacity(base)
        num,den=reduced(margin(n,h,lower-1))
        nxt,div=reduced(margin(n,h,lower))
        assert num>0 and nxt<=0
        given=list(map(int,row.split()[5].split('/')))
        if len(given)==1:given.append(1)
        assert given==[num,den],(n,h,num,den,given)
        print(n,h,lower-1,f'{num}/{den}',f'{-nxt}/{div}')
    assert seen=={(n,h) for n in range(8,43,2) for h in [2,4,6]}
    print(len(seen),'rows passed')

if __name__=='__main__':check(iter(sys.stdin))
