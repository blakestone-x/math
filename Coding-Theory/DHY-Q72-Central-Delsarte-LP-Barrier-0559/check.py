"""Exact supplementary all-degree recurrence checks. No LP solver required."""
from fractions import Fraction
for s in range(4,42,2):
    n=12*s*s
    M=(n**3-100*n*n)//6
    w=(M-n)//6
    A0=M-1-2*w
    assert M%6==0 and (M-n)%6==0 and min(w,A0)>=0
    a,b,c=6*s*s-3*s,6*s*s,6*s*s+3*s
    assert min(a,b,c)>0 and c<=n and all(d%2==0 for d in (a,b,c))
    assert (Fraction(b*c,(b-a)*(c-a)), Fraction(a*c,(a-b)*(c-b)), Fraction(a*b,(a-c)*(b-c)))==(2*s*s+s,1-4*s*s,2*s*s-s)
    Kx=[1,6*s]; K0=[1,0]; Kn=[1,n]
    for j in range(1,n//2):
        for seq,t in [(Kx,6*s),(K0,0),(Kn,n)]:
            v=t*seq[j]-(n-j+1)*seq[j-1]
            assert v%(j+1)==0
            seq.append(v//(j+1))
    B=[]
    for j in range(n//2+1):
        z=Kn[j] if j%2 else Kn[j]+2*w*Kx[j]+A0*K0[j]
        assert z>=0,(s,n,j,z)
        B.append(z)
    assert B[0]==M and B[2]==0
    assert 72*B[4]==n**3*(4*n-109)
    assert 432*B[6]==n**3*(51*n*n+52*n-712)
    co={6:720,4:24*(9*n-40),2:4*(9*n*n-51*n+68),0:2*n*(3*n*n-9*n+8)}
    assert min(co.values())>0
    for seq,t in [(Kx,6*s),(K0,0),(Kn,n)]:
        assert sum(co[j]*seq[j] for j in co)==t*t*(t*t-3*n)**2
    print(f"s={s:2d} n={n:5d} all j<=n/2 checked (mirror handles rest), PASS")
print("All 19 lengths passed; low-index formulas, LRS, and dual identities checked.")
