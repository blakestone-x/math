"""Exact finite arithmetic replay of rank-five leave formulas and deficits.

This verifies residue calculations over a complete common period, not the
universal design existence or asymptotic greedy arguments in the proof.
"""
from fractions import Fraction as F
from math import comb


def D(m):
    leave={0:m//2,1:0,2:m//2,3:0,4:(m+2)//2,5:4}[m%6]
    if (comb(m,2)-leave)%3:raise ValueError("D residue")
    return (comb(m,2)-leave)//3


def J5(n):
    return n*((n-1)*D(n-2)//4)//5


def bound(n):
    if n%6 in (3,5):return F(0)
    if n%6 in (2,4):return F(comb(n,3),4)
    if n%6==1:return F(2*comb(n,2),3)
    s=1 if n%12==6 else 3
    return F(n*comb(n,2),12)+F(s*n,4)


def main():
    checks=0
    for n in range(600,720):
        # 120 consecutive orders cover every residue needed for rank5.
        lmin=bound(n)
        if n%6==0:
            s=1 if n%12==6 else 3
            T=(comb(n,2)+3*s*n//2)//3
            if 3*T!=comb(n,2)+3*s*n//2:raise ValueError("triangle count")
            Tv=(n-1+3*s)//2
            if 2*Tv!=n-1+3*s:raise ValueError("target vertex")
            if (comb(n,3)+2*T)%4 or (comb(n-1,2)+2*Tv)%3:raise ValueError("K4 divisibility")
            if (n-2+2)%2 or (n-2+8)%2:raise ValueError("pair parity")
            if lmin!=F(comb(n,3)+2*T,4):raise ValueError("edge count")
            if (comb(n-1,3)-(n*(n-1)//6+s))%4:raise ValueError("K5 vertex")
            if (comb(n-2,2)-n//2)%3:raise ValueError("K5 pair")
            if (n-3-1)%2:raise ValueError("K5 triple")
            jupper=F(comb(n,4),5)-F(n*comb(n,2),60)
            if jupper-(F(comb(n,4),5)-lmin/5)!=F(s*n,20):raise ValueError("gap")
            if J5(n)>jupper:raise ValueError("Johnson")
            checks+=9
        elif n%6==1:
            m=n%48+48
            if (n-1)%6 or (n-m)%6 or (comb(n,2)-comb(m,2))%24:raise ValueError("graph H divisor")
            leave=F(2*(comb(n,2)-comb(m,2)),3)+comb(m,4)
            if leave-lmin!=comb(m,4)-F(2*comb(m,2),3):raise ValueError("hole size")
            for i in range(1,4):
                if (comb(n-i,4-i)-comb(m-i,4-i))%(5-i):raise ValueError("local hole divisor")
            if (comb(n-1,3)%4) or ((comb(n-2,2)-4)%3) or ((n-3-2)%2):raise ValueError("cross-polytope divisor")
            checks+=5
        else:
            v=n+1 if n%6 in (2,4) else n
            m=v%30+30
            for i in range(1,4):
                if comb(v-i,4-i)%(5-i) or comb(m-i,4-i)%(5-i):raise ValueError("constant hole local")
            if (comb(v,4)-comb(m,4))%5:raise ValueError("constant hole total")
            if J5(n)>(F(comb(n,4))-lmin)/5:raise ValueError("Johnson")
            checks+=4
    # correction complete 4-graph on 9 vertices
    if any(comb(9-i,4-i)%(5-i) for i in range(1,4)) or comb(9,4)%5!=1:
        raise ValueError("gadget")
    # Stronger loading surplus and final deficit algebra.
    for n in range(62,1000):
        eps4=F(n-49,8);eta=F(n-57,10)
        if 4*eps4/5-F(4,5)!=eta:raise ValueError("source eta")
        for f in (4,5,n-1):
            S=F(5*(f-4),4)+F(n-f,2)
            if S < F(n,2)-2:raise ValueError("extra load")
        if eta+(F(n,2)-2)/5 != F(n,5)-F(61,10):raise ValueError("strong deficit")
        checks+=3
    print("PASS",checks,"exact congruence and bound arithmetic checks")


if __name__=="__main__":main()
