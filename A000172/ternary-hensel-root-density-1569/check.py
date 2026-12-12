from math import comb
from fractions import Fraction
K,J = 11,16
M = 3**K
D = Fraction(518,14348907)

def split(x):
    h=0
    while x%3 == 0:
        h+=1
        x//=3
    return h,1 if x%3==1 else -1

def ratios(n, rev):
    d,e=divmod(n,2)
    h,u=0,1
    ans=[(h,u)]
    for j in range(1,J+1):
        if rev:
            top=(2,d-j+1,d-j+1,2*d+2*j-1+2*e)
            bot=(d+j+e,2*j+e,2*j+e-1)
        else:
            top=(n-j+1,n-2*j+2,n-2*j+1)
            bot=(2,j,j,2*n-2*j+1)
        for sg, factors in [(1,top),(-1,bot)]:
            for x in factors:
                v,w=split(x)
                if v>=K: return None
                h+=sg*v
                u*=w
        ans.append((h,u))
    return ans

def inspect(A):
    # 0 = excluded; 1 = unresolved; 2 = simple residual root.
    if A is None: return 1
    cap=max(-h//j for j,(h,u) in enumerate(A) if j)
    status=0
    for z in range(1,cap+1):
        m=min(h+j*z for j,(h,u) in enumerate(A))
        f=[u if h+j*z==m else 0 for j,(h,u) in enumerate(A)]
        for a in (-1,1):
            v=sum(c*a**j for j,c in enumerate(f))
            derivative=sum(j*c*a**(j-1) for j,c in enumerate(f) if j)
            if v%3==0:
                if derivative%3: return 2
                status=1
    return status

def row(n):
    A,B=(inspect(ratios(n,s)) for s in (False,True))
    if 2 in (A,B): return 2
    return max(A,B)

def main():
    for n in range(2*J,161):
        F=[comb(n,j)**2*comb(2*n-2*j,n) for j in range(n//2+1)]
        for s in (False,True):
            A=F[::-1] if s else F
            h0,u0=split(A[0])
            L=[(h-h0,u*u0) for h,u in map(split,A[:J+1])]
            assert ratios(n,s)==L
    table=[[0]*3 for _ in range(3)]
    for r in range(2,2*M,2):
        if r%3: table[row(r+2*M+2)][row(r+2*M+3)]+=1
    expected=[[55289,28,18147],[733,1491,20476],[24,29,21881]]
    assert table==expected
    T=2*M//3
    print(table)
    plus2=sum(table[2]); plus3=sum(a[2] for a in table)
    either=plus2+plus3-table[2][2]
    both=table[2][2]
    for name,k in [('+2',plus2),('+3',plus3),('either',either),('both',both)]:
        f=Fraction(k,T)-D
        print(name,k,f,float(f))
    assert Fraction(plus3,T)-D>Fraction(512,1000)
    assert 1-Fraction(either,T)+D<Fraction(488,1000)
if __name__=='__main__': main()
