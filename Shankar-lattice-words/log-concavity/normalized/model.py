"""Exact diagnostics for sampling identities and the original descent index."""
from collections import Counter
from fractions import Fraction as F
from functools import cache
from math import comb

if not __debug__:
    raise RuntimeError("Run with assertions enabled.")


def direct(k):
    @cache
    def visit(a,b,c,last,blocked):
        if c == k:
            return Counter({0:1})
        row = Counter()
        for i,ok in enumerate((a < k and not blocked, b < a, c < b),1):
            if ok:
                for j,m in visit(a+(i == 1),b+(i == 2),c+(i == 3),i,
                                 blocked or (i == 2 and c > 0)).items():
                    row[j+(last > i)] += m
        return row
    return visit(0,0,0,0,False)


def choices(x,y,t):
    for h in range(x+1):
        for i in range(y+1):
            if 0 <= t-h-i <= x+1:
                yield h,i,comb(x,h)*comb(y,i)*comb(x+1,t-h-i)


stats = Counter()
def samples(x,y):
    # x >= y. Use the manuscript's A,B,C,E for observed counts.
    U,V = 2*x+y+1,2*y+x+1
    Fvals, errors, counts, derivatives = [],[],[],[]
    for t in range(V+1):
        m,n = U-t,V-t
        K,L = F(U+V,2),F(m+n,2)
        d = F(U-V,2)
        mass = terms = square = bdmax = vweight = total = 0
        for A,B,mx in choices(x,y,t):
            for E,C,my in choices(y,x,t):
                a,b,c,e = x-A,y-B,x-C,y-E
                u,v = A-C,E-B
                weight = mx*my
                total += weight
                mass += weight*max(u,0)*max(v,0)
                vweight += weight*(u>0)*max(v,0)
                if not t*n:
                    continue
                f,g,r,s = t*a-m*C,t*e-n*B,t*c-n*A,t*b-m*E
                bd = -(u==0)*max(v,0)*f*r-(v==0)*max(u,0)*g*s
                cross = (u>=0 and v>=0)*f*g + (u>0 and v>0)*r*s
                stats['positive boundary'] += bd>0
                stats['negative boundary'] += bd<0
                stats['positive cross'] += cross>0
                stats['negative cross'] += cross<0
                stats['states'] += 1
                terms += weight*(bd+cross)
                local = (u==0)*max(v,0)*x*x+(v==0)*max(u,0)*y*y
                assert bd*U*V <= local*d*d*t*t
                bdmax += weight*local
                sos = (n*f+m*g)**2 + (m*r+n*s)**2
                assert 4*m*n*cross <= sos
                square += weight*sos
        assert total == comb(U,t)*comb(V,t)
        Fvals.append(F(mass,total))
        assert mass%(x*y) == 0
        counts.append(mass//(x*y))
        if not t*n:
            errors.append(None)
            derivatives.append(None)
            continue
        errors.append(F(terms,total*t*t*m*n))
        derivatives.append((2*L*Fvals[t]+2*d*F(x*m,U)*F(vweight,total))/(m*n))
        mu = t*L/K
        p,q = t/K,L/K
        w,z2,delta = d/L,d*d*mu/(L*L),d/K
        R,T = U/K,V/K
        X,Y,N = x/K,y/K,1/K
        def variance(X,R,W):
            return X*(R-X)*W/(R*R*(R-N))
        xu,xd = variance(X,R,1+w),variance(X,T,1-w)
        yu,yd = variance(Y,R,1+w),variance(Y,T,1-w)
        P = p*p*((xu+yu)/(1+w)**2+(xd+yd)/(1-w)**2)+q*q*(xu+yu+xd+yd)
        Q = 4*p*q*X*Y*(1/(R*R*(R-N))+1/(T*T*(T-N)))
        sos_bound = ((P-Q)/mu+2*(4*delta**2/(R*T))**2)/4
        assert sos_bound == F(square,4*total*(t*m*n)**2)
        assert errors[t] <= sos_bound + F(bdmax,total)*d*d/(U*V*m*n)
    for t in range(1,V):
        assert errors[t] == Fvals[t-1]+Fvals[t+1]-2*Fvals[t]
        assert Fvals[t]-Fvals[t+1] <= derivatives[t]
        stats["identities"] += 1
    return counts


for k in range(1,17):
    Q = direct(k)
    D = 3*k//2-1
    assert sorted(Q) == list(range(D+1))
    if k <= 6:
        print("k",k,"row",[Q[j] for j in range(D+1)])
    S = Counter()
    for x in range((k+1)//2,k):
        for t,count in enumerate(samples(x,k-x)):
            S[t] += count*(1+(2*x>k))
    for j in range(D+2):
        t = j+1
        correction = comb(k,t)*comb(2*k-1,j)
        if j:
            correction -= comb(k,t+1)*comb(2*k-1,j-1)
        assert Q[j] == S[t]+2*comb(k,t)*comb(k,j)//k-correction
        if 0 < j < D:
            assert Q[j]**2*j*(D-j) > Q[j-1]*Q[j+1]*(j+1)*(D-j+1)
print("Sample totals, correction, word recursion and normalized index agree for k=1..16.")
for key in sorted(stats):
    assert stats[key] > 0
    print(key,stats[key])
