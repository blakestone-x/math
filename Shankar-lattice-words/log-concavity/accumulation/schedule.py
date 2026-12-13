"""All obstructions up to the first accumulation and the next stage, stdlib only."""
from fractions import Fraction as F
from functools import cache
from math import comb, factorial
from pathlib import Path

if not __debug__:
    raise RuntimeError("Run with assertions enabled.")

A = F(31,16)
initial = {(2,1),(4,2),(6,2),(4,3),(6,3),(4,1),(8,3),(8,9),
           (10,11),(10,12),(12,14),(12,13)}
isolated = {(10,3),(12,15),(8,2),(14,15),(8,4),(16,18),(10,4),(14,18),
            (12,3),(18,21),(16,17),(20,24),(12,4)}
odd = (37,39,41,43,45)
# Binomial basis, order r columns at k=2n, starting at n=7.
def differences(values):
    while values:
        yield values[0]
        values = [y-x for x,y in zip(values,values[1:])]


def make_columns():
    full = {}
    for line in Path("full.txt").read_text().splitlines():
        k,zero,*nums = line.split()
        full[int(k)] = [int(v,16) for v in reversed(nums)]
    return full,{r:list(differences([full[2*n][3*n-1-r//2] for n in range(7,8+r)]))
                 for r in (4,6,8,10)}


full,columns=make_columns()


def Q(r,n):
    assert n >= 7
    return sum(comb(n-7,i)*a for i,a in enumerate(columns[r]))


def ratio(r,n):
    j = 3*n-1-r//2
    return F(Q(r,n)**2,Q(r-2,n)*Q(r+2,n)),F((j+1)*(r+2),j*r)


# Alternative vacancy computation of all leading coefficients.
@cache
def lead(r):
    n = r+2
    w = [sum((l-2*a)*comb(l,a) for a in range((l+1)//2)) for l in range(n+1)]
    total = sum(comb(n,l)*comb(n-l,m)*w[l]*w[m]*2**(n-l-m)
                for l in range(n+1) for m in range(n-l+1))
    return F(total,2**r*factorial(n))


@cache
def limit(r):
    return lead(r)**2/(lead(r-2)*lead(r+2)),F(r//2+1,r//2)


SCALE = 10**15

def logbounds(x):
    z = (x-1)/(x+1)
    assert 0<z<1
    n,d = z.numerator,z.denominator
    # Outward rounding in fixed units at each term and at the remainder.
    unit = 10**28
    lo = sum((2*unit*n**i)//(i*d**i) for i in range(1,101,2))
    err = (2*unit*n**101)//(101*d**99*(d*d-n*n)) + 1
    return lo,lo+50+err


def floor(r,b):
    x,X=logbounds(r)
    y,Y=logbounds(b)
    n=SCALE*x//Y
    assert n*Y < SCALE*x and SCALE*X < (n+1)*y
    return n


def digits(n):
    return f'{n//SCALE}.{n%SCALE:015d}'


@cache
def third(n):
    return floor(*ratio(6,n))


def insert_before(v):
    # First n with the third-from-last exponent larger than v.
    lo,hi = 6,7
    while third(hi) < v:
        lo,hi = hi,2*hi
    while lo+1<hi:
        mid=(lo+hi)//2
        if third(mid)<v: lo=mid
        else: hi=mid
    assert (lo==6 or third(lo)+1<v) and v+1<third(hi)
    return hi


def schedule():
    assert all(a==b for a,b in zip([floor(*ratio(6,n)) for n in [7,8]], [1923413360292553,1925648652690134]))
    base = []
    for r in odd+(8,6):
        R,B=limit(r)
        f=floor(R,B)
        print('Limit r',r,'ratio',R,'base',B,'truncated',digits(f))
        if r != 6:
            base.append((f,'O'+str(r//2) if r!=8 else 'E4-tail','',''))
    for k,j in sorted(isolated):
        row=full[k]
        D=len(row)-1
        R=F(row[j]**2,row[j-1]*row[j+1])
        B=F((j+1)*(D-j+1),j*(D-j))
        print('Singleton',k,j,'ratio',R,'base',B,'truncated',digits(floor(R,B)))
        if (k,j)==(10,3):
            assert (R,B)==(F(2363320996,1149644725),F(16,11))
        base.append((floor(R,B),'finite',k,j))
    v4=floor(*limit(8))
    v3=floor(*limit(6))
    n=7
    while True:
        x=floor(*ratio(8,n))
        if x>v4:break
        assert x+1<v4
        base.append((x,'finite',2*n,3*n-5))
        n+=1
    assert n==461
    print('First E4 index above limit',n,'previous and current',digits(floor(*ratio(8,n-1))),digits(x))
    assert x>v4+1
    base.sort()
    final=base.pop()
    assert final[2:]==(12,4) and v3+1<final[0] and final[0]+1<A*SCALE
    assert base[-1][0]+1<v3
    assert all(a[0]+1<b[0] for a,b in zip(base,base[1:]))
    assert base[0][2:]==(10,3) and third(7)+1<base[1][0]
    assert third(7)>F(19,10)*SCALE
    assert base[0][0]>F(123,64)*SCALE
    text=['rank\tkind\tk\tj\texponent_truncated\tprior_E3']
    counts=[]
    for i,(v,kind,k,j) in enumerate(base,1):
        count=insert_before(v)-7
        rank=count+i
        counts.append(count)
        text.append(f'{rank}\t{kind}\t{k}\t{j}\t{digits(v)}\t{count}')
        if kind!='finite' or rank<10 or i>=len(base)-2:print('Rank',text[-1])
    assert counts==sorted(counts)
    assert len(base)==472 and rank==27103 and count==26631
    print('Number of entries outside E3',len(base),'last rank',rank)
    print('Subsequent E3 starts at n',count+7,'k',2*(count+7))
    print('At omega',final[2:],digits(final[0]))
    print('Next finite E3 test at n=7',ratio(6,7),digits(third(7)))
    k,j=19,4
    row=full[k]
    R=F(row[j]**2,row[j-1]*row[j+1])
    B=F((j+1)*(len(row)-j),j*(len(row)-1-j))
    assert floor(R,B)>A*SCALE and floor(R,B)+1<floor(*limit(47))
    print("Next upper bound at (19,4)",R,B,digits(floor(R,B)),"O23",digits(floor(*limit(47))))
    Path('schedule.tsv').write_text('\n'.join(text)+'\n')


if __name__=='__main__':
    schedule()
