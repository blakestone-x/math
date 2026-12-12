"""Independent check by Jensen over Bernstein coefficients. Supply path to lower*.txt directory."""
from pathlib import Path
from math import comb
from fractions import Fraction as Q
import sys
def square(a):
    n=len(a)-1
    return [sum(a[i]*a[h-i]*comb(n,i)*comb(n,h-i) for i in range(max(h-n,0),min(h,n)+1))/comb(2*n,h) for h in range(2*n+1)]
def diff(a):
    return [(v-u)*(len(a)-1) for u,v in zip(a,a[1:])]
def norm(a):return sum(square(a))/(2*len(a)-1)
def average_inverse(a,n):
    if n==0:
        if min(a)<=0: raise ArithmeticError()
        return sum((10**30+v-1)//v for v in a)
    left=[];right=[]
    while a:
        left.append(a[0]);right.append(a[-1])
        a=[(x+y)//2 for x,y in zip(a,a[1:])]
    return average_inverse(left,n-1)+average_inverse(right[::-1],n-1)
def check(B,n=9):
    rows=[list(map(int,line.split())) for line in (Path(sys.argv[1])/f'lower{B}.txt').read_text().splitlines()]
    ks=rows.pop(0)
    assert min(ks)>0 and not any(rows[0]) and rows[-1][0]==5*10**13 and not any(rows[-1][2::2])
    assert all(len(row)==1+2*len(ks) for row in rows)
    cells=[]
    E=Q(0)
    for row,nextrow in zip(rows,rows[1:]):
        d=Q(nextrow[0]-row[0],10**14)
        assert d>0
        q=[0]*7
        for i,k in enumerate(ks):
            a,b,c,e=[Q(x,10**18) for x in row[1+2*i:3+2*i]+nextrow[1+2*i:3+2*i]]
            w=[a,a+d*b/3,c-d*e/3,c]
            q=[x+y for x,y in zip(q,square(w))]
            E+=2*(d*k*k*norm(w)+2*norm(diff(w))/d+norm(diff(diff(w)))/(d**3*k*k))
        cells.append((d,q))
    E=Q(-((-E*10**34)//1),10**34)
    R=0
    for d,q in cells:
        a=[((1+x*B**2/(2*E))*10**15)//1 for x in q]
        R+=2*d*average_inverse(a,n)/(7*2**n*10**15)
    print(B,'E scaled up',int(E*10**34),'R upper',R,'Nu lower, millionths',10**6//R)
if __name__=='__main__':
    if not __debug__: raise RuntimeError()
    for B in [100,1000]:check(B)
