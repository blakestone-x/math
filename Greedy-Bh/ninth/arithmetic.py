"""Exact polynomial checks and period calculations. Standard library."""
from ninth import (LABEL,E,START,base,basis,denom,digits,ninth,old,rays,require,weights)
from fractions import Fraction
from math import comb,gcd
from collections import Counter
import audit as prior

P = 54000
S = P*4050000


def constituents():
    # Each old coefficient list is in descending order.
    result = {}
    periods = [600*denom(j) for j in LABEL]
    for j,e in E.items():
        L = 600*denom(j)
        for r in rays(j):
            w = [
                ((1,),1), ((1,1),1), ((1,1,1),1),
                ((1,3,3,1) if r%2 else (1,2,3,2),2),
                ((2,)+prior.FIVE[r%6],6),
                (prior.SIX[r%30][1:],90),
                (prior.SEVEN[r%300][1:],27000),
                (prior.ROWS[r%600][1:],4050000)
            ]
            a = [0]*9
            for i,((coeff,divisor),x,y) in enumerate(zip(w,base(r),e,strict=True)):
                require(len(coeff)==i+1 and S%(divisor*L)==0)
                for k,c in enumerate(reversed(coeff)):
                    z = c*(S//(divisor*L))
                    a[k+1] += y*z
                    a[k] += (L*x-r*y)*z
            result[r] = tuple(a)
    require(len(result)==4300)
    return [result[h%periods[h%600]] for h in range(P)]


def least(rows):
    # The least cyclic period divides the length.
    return next(d for d in range(1,P+1) if P%d==0 and rows[d:]==rows[:-d])


def diff(a,b):
    """Ascending coefficients of f(h)-g(h+1)."""
    return tuple(a[k]-sum(comb(i,k)*b[i] for i in range(k,9)) for k in range(9))


def signed(v):
    """Strict positivity of +/-v on h >= START by shifted coefficients."""
    y = list(v)
    while y and not y[-1]:
        y.pop()
    require(y)
    s = 1 if y[-1]>0 else -1
    # Horner bounds on all real h>=START, including the constant.
    x = 0
    for c in reversed(y):
        x = x*START+s*c
        require(x>0,y)
    return len(y)-1,s


def check_values():
    cnt = 0
    for j in E:
        L = 600*denom(j)
        for r in rays(j):
            H = START+(r-START)%L
            def margins(h):
                w,d,B = weights(h),digits(h),basis(h)
                for a in d:
                    yield a+1
                    yield h-a+1
                for i in range(7):
                    yield (B[i][i]+1)*w[i]-w[i+1]
                    yield w[i+1]-sum(a*b for a,b in zip(w[:i+1],d[:i+1]))
                yield d[-1]-1
                yield 4*d[-1]-h
            for seq in zip(*(margins(H+k*L) for k in range(9)),strict=True):
                require(seq[0]>0 and min(old.differences(seq))>=0,r,seq)
            cnt+=1
    print('canonical expansions, diagonal bounds, q>1 and 4q>h:',cnt,'rays')


def main():
    polys = constituents()
    print('scale',S,'common factor',gcd(S,*(gcd(*p) for p in polys)))
    print('periods by degree descending',*(least([v[k] for v in polys]) for k in reversed(range(9))))
    print('least period',least(polys))
    print('leading',Counter(str(Fraction(p[-1],S)) for p in polys))
    changes = [signed(diff(a,b)) for a,b in zip(polys,polys[1:]+polys[:1])]
    print('degrees and signs',sorted(Counter(changes).items()))
    signs = [s for k,s in changes]
    p = least(signs)
    print('sign period',p,'decrease density',Fraction(signs.count(1),P))
    print('starts of decreases in one period',*[r for r,s in enumerate(signs[:p]) if s==1])
    check_values()
    for h in range(START,START+P):
        a = 0
        for c in reversed(polys[h%P]):
            a = h*a+c
        require(a==ninth(h)*S,h)
    print('calculator matches polynomial expansion on a full period')


if __name__=='__main__':
    main()
