"""Exact finite checks of the moving-pole coefficient ranks (Python 3.10+).

Use reduction at a primitive 2n-th root modulo p. Full column rank over
that finite field certifies full rank over the complex cyclotomic field.
A reduction with a zero minor need not imply complex rank loss.
"""
from argparse import ArgumentParser
from math import isqrt


def root(n):
    # u represents exp(pi*i/n), zeta=u^2, rho=u for this check.
    for m in range(max(1,100000//(2*n)),1000000):
        p = 2*n*m + 1
        if any(p%a==0 for a in range(2,isqrt(p)+1)):
            continue
        for candidate in range(2,p):
            u = pow(candidate,m,p)
            if all(pow(u,2*n//a,p)!=1 for a in range(2,2*n+1) if 2*n%a==0):
                return p,u
    raise ArithmeticError(n)


def rank_three(rows,p):
    # Each equation has three entries. Use exact cross-multiplication.
    a=b=None
    for x in rows:
        if not any(x):
            continue
        if a is None:
            a=x
            continue
        if b is None:
            cross=[(a[i-2]*x[i-1]-a[i-1]*x[i-2])%p for i in range(3)]
            if any(cross):
                b=cross
        elif sum(v*w for v,w in zip(x,b))%p:
            return True
    return False


def certify(n):
    p,u = root(n)
    table = [pow(u,i,p) for i in range(2*n)]
    def z(i):
        return table[i%(2*n)]
    count = 0
    for j in range(2,n):
        for a in range(1,j):
            tag=[]
            bond=[]
            for shift in (0,n):
                exponents = (shift-j,shift+2*a-j,shift+j)
                H=[]
                S=[]
                for r,s in zip(exponents,exponents[1:]+exponents[:1]):
                    H.append((2+z(r-s)+z(s-r)-z(r)-z(-r)-z(s)-z(-s))%p)
                    S.append((z((r-s)//2)*(1-z(-r))*(1-z(s)))%p)
                if H[0]==H[1] and j!=2*a:
                    raise ArithmeticError(('unexpected equality',n,a,j))
                for row in ([1]*3,[(sum(H)-h)%p for h in H],
                            [H[i-1]*H[i-2]%p for i in range(3)]):
                    tag.append(row)
                    bond.append([x*y%p for x,y in zip(row,S)])
            if j==2*a:
                tag.append([1,-1,0])
                bond.append([1,-1,0])
            if not rank_three(tag,p) or not rank_three(bond,p):
                raise ArithmeticError(('failed reduction',n,a,j,p))
            count += 1
    return count


if __name__ == '__main__':
    parser=ArgumentParser(description=__doc__)
    parser.add_argument('--limit',type=int,default=60)
    lim=parser.parse_args().limit
    count = sum(certify(n) for n in range(3,lim+1))
    print('Exact tag and mixed-bond rank checks passed for',
          count,'triples, lengths 3 through',lim)
