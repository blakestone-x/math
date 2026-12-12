"""Independent exact, directed rational corner bounds for rectangle theorem.
No interval class, floating point, math.isqrt or optimizer. pi/4=atan(1/2)+atan(1/3).
All lower bounds round down; upper bounds round up.
"""
from fractions import Fraction as F

def atan_partial(d,n):
    return sum(F((-1)**i, (2*i+1)*d**(2*i+1)) for i in range(n))
pl,ph=[4*(atan_partial(2,n)+atan_partial(3,n)) for n in (50,51)]

def lo(x):
    x=F(x)
    assert 0 <= x <= 100
    L,U=0,11*10**20
    while U-L>1:
        m=(L+U)//2
        if m*m*x.denominator<=x.numerator*10**40: L=m
        else: U=m
    return F(L,10**20)
def hi(x): return lo(x)+F(1,10**20)

cl,ch = pl/6+lo(3)/4, ph/6+hi(3)/4
al,ah=1-ch/2,1-cl/2
K=2*lo(pl/3-hi(3)/4)
assert F("1.565082783764") < 3*al <= 3*ah < F("1.565082783765")
assert F(2,3)<cl<ch<1 and 1-cl<1/ph<1/pl<F(1,3)
assert 2*hi(ph/3-lo(3)/4)<lo(pl)
assert lo(pl)/3-F(3,2)*hi(F(11,100))>F(9,100)
assert 1-(4-pl)*F(1001,1000)**2>F(13,100)
assert (F(137,100)**2)/2<F(94,100)
assert F(501,1000)<3*lo(1-F(501,1000)**2)
assert 2/ph-ph/6+lo(3)/4>0 # h positive
res=[]
for D, pairs in [(F(".05"), ((1/ph,1/pl),(F(".4"),F(".4")))),(F(".11"),((F(".4"),F(".4")),(al,ah)))]:
    for a,b in pairs:
        S=lo(pl*a)
        M=2*b+ch
        for delta in (0,D):
            T=lo(pl*(a-delta))
            P=min(1,T)
            R=lo(pl*delta)/3
            row=(
                F("1.45")+2*S-2*M,
                (lo(2)+1)*S+1-2*M,
                lo(pl*(a-D))+lo(pl*D)+S+1-2*M,
                a/2-D,
                1 + K*lo(a-delta)+R-M,
                P+T+R-M,
                (1+lo(2))*T+P+2*R-2*M,
                F(".87")+T-M)
            res.append(row)
            print(D,str(a*1000000//1).rjust(6),str(delta).rjust(6),' '.join(str(g*1000000//1).rjust(6) for g in row))
mins=[min(col) for col in zip(*res)]
assert all(g>F(th) for g,th in zip(mins,[".01",".09",".005","0",".13",".19",".09",".007"]))
print("Independent floor bounds in millionths:",*[int(g*1000000) for g in mins])
