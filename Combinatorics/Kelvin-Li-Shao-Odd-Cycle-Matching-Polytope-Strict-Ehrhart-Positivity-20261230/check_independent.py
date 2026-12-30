from collections import defaultdict
from fractions import Fraction
from math import factorial

def count(d,t):
    cap=((d-1)//2)*t
    ans=0
    for a in range(t+1):
        states={(a,a):1}
        for _ in range(d-1):
            nexts=defaultdict(int)
            for (b,s),v in states.items():
                for c in range(min(t-b,cap-s)+1):
                    nexts[c,s+c]+=v
            states=nexts
        ans+=sum(v for (b,s),v in states.items() if b+a<=t and s<=cap)
    return ans

def fit(values,d):
    # Newton forward interpolation, with monomials as exact fractions.
    coeff=[Fraction(0)]*(d+1)
    basis=[Fraction(1)]
    row=list(values[:d+1])
    for j in range(d+1):
        for i,b in enumerate(basis): coeff[i]+=row[0]*b
        row=[v-u for u,v in zip(row,row[1:])]
        nxt=[Fraction(0)]*(len(basis)+1)
        for i,b in enumerate(basis):
            nxt[i]-=j*b/(j+1)
            nxt[i+1]+=b/(j+1)
        basis=nxt
    return coeff

def eval_poly(c,t):
    acc=0
    for a in reversed(c): acc=acc*t+a
    return acc

if __name__=='__main__':
    fixtures=positive=held=0
    for d in range(3,14,2):
        values=[count(d,t) for t in range(d+3)]
        c=fit(values,d)
        assert c[0]==1 and all(x>0 for x in c)
        assert all(eval_poly(c,t)==values[t] for t in [d+1,d+2])
        fixtures+=len(values);positive+=len(c);held+=2
        print(d,len(values),min(c),values[:3])
    print('PASS',fixtures,positive,held)

