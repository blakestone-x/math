"""Eleven realized lengths; zero-based rank indices."""
from fractions import Fraction as F
from math import isqrt
from collections import Counter
assert __debug__

# Rational guards for q boundary q=1/M and chord x=X.
def guard(M,X):
    q,x=1/F(M),F(X)
    def sqrtlo(t):
        return F(isqrt((t.numerator*10**18)//t.denominator),10**9)
    p=q*q+2*q*sqrtlo(1-x*x/4)
    z=sqrtlo(p)
    s=10*(z-z**3/3+z**5/5-z**7/7)+x/(1+q)
    assert 0<z<1 and s>F(22,7)
    print('q>=1/'+M,'x>=',X,'excluded: lower bound in millionths',int(s*10**6))
guard('19','0')
guard('26','.47')
guard('20.456','.09')

K=1024000
def run(R):
    stats=Counter()
    survivors=[]
    def inspect(e,A):
        stats['words']+=1
        if sum(j-e[j] for j in range(11))<11:
            return
        stats['enough_pairs']+=1
        C=[0]*8+[(R*10-11)*(K//10),R*K,(100*R+86)*(K//100)]
        for i in range(10,0,-1):
            C[i-1]=max(C[i-1],C[i]//2)
            if e[i]<i:
                C[e[i]]=max(C[e[i]],C[i]-K)
        for j in range(1,11):
            C[j]=max(C[j-1],C[j])
        if any(l>u for l,u in zip(C,A)):
            return
        stats['intervals']+=1
        cap=[0]
        t=e[10]
        for i in range(11):
            w=i-e[i]
            if R==19 and t<=i<10:
                w=max(0,t-e[i])
            v=cap[i]+2*w
            for j in range(i):
                if C[j]*5>=4*(R+1)*K:
                    cross=sum(max(0,j-e[k]) for k in range(j,i+1))
                    v=min(v,cap[j]+2*cross+(i+1-j)**2//2)
            if 20*A[i]<17*R*K:
                s=sum(b+A[i]>=R*K+86*(K//100) for b in A)
                if R==19 and 4*A[i]<=R*K and 100*C[0]>=18*K:
                    s-=9-t
                omit=(R==19 and 47*A[i]<97*K)
                s-=omit
                v=min(v,s*s-2+omit)
            cap.append(v)
        stats['max']=max(stats['max'],cap[11])
        if cap[11]>=21:
            key=''.join(map(str,e))
            survivors.append(key)
            print(key,'caps',*cap[1:])
            assert R==19 and C[1]>K
            k,cap0={'00014566668':(5,10),'00134555557':(6,4),'00222267778':(4,14),'00224555557':(6,4)}[key]
            assert cap[11-k]==cap0 and cap[-1]==22 and e[11-k]==11-k and 5*C[11-k]>=4*(R+1)*K
            if key=='00014566668':
                assert A[2]<=2*K and C[3]>2*K
                assert 5*C[6]>=4*(R+1)*K and e[6]==6
            elif key=='00134555557':
                assert C[4]==9*K and C[4]*100>47*R*K
                assert 5*C[5]>=4*(R+1)*K and e[5]==5 and cap[5]<=4
            else:
                assert 1000*A[9]==20456*K
                j=7 if key=='00222267778' else 5
                assert 5*C[j]>=4*(R+1)*K and e[j]==j
                assert cap[j]+2+(10-j)**2//2<21
    def gen(e,A):
        i=len(e)
        if i==11:
            inspect(e,A)
            return
        for j in range(e[-1],min(i,9)+1):
            a=A[-1]*1932//1000 if i==1 else 2*A[-1]
            if j<i:
                a=min(a,A[j]+K)
            gen(e+[j],A+[a])
    gen([0],[K])
    print('R',R,dict(stats),'survivors',len(survivors))
    return survivors

assert run(26)==[]
assert run(19)==['00014566668','00134555557','00222267778','00224555557']
