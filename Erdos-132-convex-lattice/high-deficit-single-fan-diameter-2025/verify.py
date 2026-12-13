"""Exact auxiliary inequalities and reduced seam ledgers, not a realization search."""
from fractions import Fraction as F
from itertools import product


def guards():
    a = F(18, 25)
    # G(a,b)<c by clearing the positive square root.
    def cap(b, c):
        return 1+a*b-a*a/4 < (1+a*c/2)**2
    assert (1+a)**2 < 3
    assert cap(a, F(1, 2))
    assert cap(1, F(73, 100))
    assert F(51, 100)**2*(4-(1-a)**2)>1
    assert 1+a*a > F(6, 5)**2
    assert (2-F(6,5))/(2+F(6,5)) == F(1,4)
    assert F(101,100)/(1-F(51,200)) < F(136,100)
    assert F(73,100)*F(136,100)<1
    # Square comparison at small a, in the monomial basis.
    p = [1, F(1,2), -F(1,6)]
    coeff = [sum(x*y for i,x in enumerate(p) for j,y in enumerate(p) if i+j==k)
             for k in range(5)]
    assert coeff == [1,1,-F(1,4)+F(1,6),-F(1,6),F(1,36)]
    print("angle guards: all rational inequalities passed")


def ledger():
    margins=[]
    # Equation (13), 2*w=0,1,2.
    for b,m,cost in product(range(3),range(2),range(3)):
        debit=m
        if b==2 and cost==1:
            debit=2*m
        if b==2 and cost==2:
            debit+=1+m
        margin=8-2*m+debit-2*(b+1)-cost
        assert margin>=1
        margins.append(margin)
    print("last vacancy rows",len(margins),"minimum doubled spare",min(margins))
    # Verify coefficients of the final sum by standard-basis tests:
    # c,e,i,h,v,a,L,f,j,sigma and constant.
    for k in range(11):
        c,e,i,h,v,a,L,f,j,s,u=[int(z==k) for z in range(11)]
        first=c+e+3*(h-v)-L-a+f+j+s
        second=c-(h-v)+a+2*h+u+e+2*i+2*v-f-j+u-s
        assert first+second==2*(2*h+u+c+e+i)-L
    print("final coefficients",11)


def compressed():
    # A0,H rational, x^2=4(1-A0^2), Z chosen on U circle.
    # Endpoints A0,H are synthetic local parameters only.
    zero=neg=0
    for j,k,m in product(range(90,100),range(1,6),range(0,5)):
        a=F(j,100)
        h=a+F(k,100)
        y=-F(m,100)
        if h-y>1:
            continue
        p=h*h-a*a
        x2=4*(1-a*a)
        zx2=1-(h-y)**2
        delta=1-zx2-(a-y)**2
        if 1-delta < x2:
            continue
        assert 0<=zx2<x2/4 and 0<p<=delta
        assert delta==p-2*(h-a)*y
        assert (delta==p)==(y==0)
        zero+=(y==0)
        neg+=(y<0)
    assert zero and neg
    print("compressed coordinates: equality",zero,"strict",neg)


if __name__=="__main__":
    guards()
    ledger()
    compressed()
