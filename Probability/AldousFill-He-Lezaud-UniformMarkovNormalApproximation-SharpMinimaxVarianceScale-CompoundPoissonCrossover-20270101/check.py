#!/usr/bin/env python3
"""Exact rational check of the three-state spectrum and variance decomposition."""
from fractions import Fraction as F
import json
checks=0
cases=0
for d in range(3,65):
    for num in range(1,(d+1)//2):
        p=F(num,d)
        for M in map(F,[1,2,7,31,101]):
            pi=[p,F(1,2)-p,F(1,2)]
            a,b=pi[1]/(1-p),pi[2]/(1-p)
            mu=a-b
            Q=[[p-1,(1-p)*a,(1-p)*b],
               [p,-p-M*b,M*b],
               [p,M*a,-p-M*a]]
            g=[F(1),F(1),F(-1)]
            f=[F(1),-p/(1-p),-p/(1-p)]
            k=[x-y for x,y in zip(g,f)]
            dot=lambda u,v:sum(pi[i]*u[i]*v[i] for i in range(3))
            mul=lambda u:[sum(Q[i][j]*u[j] for j in range(3)) for i in range(3)]
            one=[F(1)]*3
            for i in range(3):
                assert sum(Q[i])==0
                checks+=1
                for j in range(3):
                    assert pi[i]*Q[i][j]==pi[j]*Q[j][i]
                    checks+=1
            assert dot(g,one)==0 and dot(g,g)==1
            assert dot(f,k)==0 and dot(f,one)==0 and dot(k,one)==0
            assert mul(f)==[-x for x in f]
            assert mul(k)==[-(M+p)*x for x in k]
            assert dot(f,f)==p/(1-p)
            assert dot(k,k)==(1-2*p)/(1-p)
            sigma2=2*(p/(1-p)+(1-2*p)/((1-p)*(M+p)))
            h=[f[i]+k[i]/(M+p) for i in range(3)]
            assert mul(h)==[-x for x in g]
            assert 2*dot(g,h)==sigma2 and 0<sigma2<=2
            assert a+b==1 and mu==-p/(1-p)
            checks+=10
            cases+=1
print(json.dumps({"rational_parameter_cases":cases,"exact_checks":checks,"status":"PASS"},indent=2))
