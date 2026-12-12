"""Independent full-space computation, including zero mode. Run after bounds.py."""
from pathlib import Path
from fractions import Fraction as Q

def direct(n,m):
    N=1<<n
    E=(n+1)*m-2*N
    r=n%4
    D=(n*(n-5)+9) if r else n-5
    # Use full-space powers v_k=f^T(PB)^k f. Isolate S in v2=S+4(E+N).
    # v3 = g^T P h + f^T P g + 4(n+1)(E+N)
    # v4 = ||Bg||^2 + 4(n+1)^2(E+N)
    # Sharp endpoint used for v1 = 2m + f^T P g.
    if r:
        polynomial=lambda t:(t+1)*(t-3)*(n-3-t)*(n-1+t)
        v=[m,2*m,4*(E+N),0,4*(n+1)**2*(E+N)+(n+1)*(m-E)//2-m]
        coeff=[-(3*(n-3)*(n-1)), -2*n*(n-4), D+n+1,0,-1]
    else:
        polynomial=lambda t:(t-1)*(t+3)*(n-3-t)
        v=[m,2*m+E,4*(E+N),E+4*(n+1)*(E+N)]
        coeff=[-3*(n-3),2*n-3,n-5,-1]
    for j in range(n+1):
        p=[1]
        for i in range(n):
            s=-1 if i<j else 1
            p=[x+s*y for x,y in zip(p+[0],[0]+p)]
        t=p[n-1]+p[n]
        assert sum(c*t**k for k,c in enumerate(coeff))==polynomial(t)
        if j:assert polynomial(t)>=0
        else:constant=polynomial(t)
    L=Q(constant*m*m,N)-sum(c*b for c,b in zip(coeff,v))
    # Unbounded-knapsack DP with periodicity detection, original doubled cost.
    items=[(3*k-(k%2)*(k+2), k*(k-1)) for k in range(2,n)]
    H=3*E-m
    period,gain=items[-1]
    width=max(c for c,b in items)
    dp=[0]
    i=0
    streak=0
    while i<H and streak<width:
        i+=1
        dp.append(max([dp[-1]]+[dp[i-c]+b for c,b in items if c<=i]))
        streak=streak+1 if i>=period and dp[i]==dp[i-period]+gain else 0
    # A full recurrence window of equal increments propagates by induction.
    jumps=(H-i+period-1)//period
    U=E+dp[H-jumps*period]+jumps*gain
    return N*(L-D*U)

if __name__=='__main__':
    rows=Path(__file__).with_name('bounds.txt').read_text().splitlines()[1:]
    assert len(rows)==17
    for idx,line in enumerate(rows):
        length,_,_,bound,margin=line.split()
        assert int(length)==8+2*idx
        assert direct(int(length),int(bound)-1)==int(margin)>0
    print('Verified all 17 full-space margins and knapsack budgets.')
