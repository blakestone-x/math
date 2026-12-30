"""Exact finite dynamic-programming diagnostic for D and G.
Uses integer membership computation and Fraction arithmetic only.
"""
from fractions import Fraction as Q
from math import gcd
from argparse import ArgumentParser
parser=ArgumentParser()
parser.add_argument('--max',type=int,default=30)
N=parser.parse_args().max
ct=pairs=0
for a in range(2,N+1):
    for b in range(a+1,N+1):
        if gcd(a,b)>1:continue
        pairs+=1
        F0=a*b-a-b
        B=[False]*(F0+1);B[0]=True
        for m in range(1,F0+1):
            B[m]=(m>=a and B[m-a]) or (m>=b and B[m-b])
        g0=sum(not z for z in B)
        assert g0==(a-1)*(b-1)//2
        for i in range(1,a):
            for j in range(1,b):
                if i*b>=j*a:continue
                c=a*j-b*i
                assert not B[c]
                C=B.copy()
                for m in range(c,F0+1):C[m]=C[m] or C[m-c]
                g=sum(not z for z in C)
                F=max((m for m,z in enumerate(C) if not z),default=-1)
                x,y=Q(i,a),Q(j,b)
                q=2
                while True:
                    p=(q*x.numerator+x.denominator-1)//x.denominator
                    if Q(p,q)<=y:break
                    q+=1
                r=pow(p,-1,q);s=q-r;l=(p*r-1)//q;h=p-l
                U=q*(r*x-l);V=q*(h-s*y)
                assert Q(l,r)<x<=Q(p,q)<=y<Q(h,s)
                d=Q((r-1)*(s-1),r*s);al=Q(s-1,r*q);be=Q(r-1,s*q)
                G=d+al*U+be*V+U*V/q
                D=d+al*U+be*V+min(U,V)/q
                assert G==Q(2*(g0-g),a*b)
                assert D==Q(F0-F,a*b)
                assert 0<=D-G<=Q(1,8)
                ct+=1
print(f'PASS: {pairs} coprime pairs, {ct} gaps; exact Frobenius and genus formulas')
