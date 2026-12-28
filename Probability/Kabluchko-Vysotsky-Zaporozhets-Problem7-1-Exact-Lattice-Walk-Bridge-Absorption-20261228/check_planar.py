"""Exact planar SSRW cycle-index coefficients and independent bridge enumeration."""
from collections import defaultdict
from math import factorial, gcd

N = 12
DIRS = ((1,0),(-1,0),(0,1),(0,-1))
HORIZONTAL = (1,0)
VERTICAL = (0,1)
ZERO = (0,0)
FULL = None

def line(v):
    x,y=v
    if v==ZERO: return ZERO
    g=gcd(x,y)
    x,y=x//g,y//g
    return (-x,-y) if x<0 or (x==0 and y<0) else (x,y)

def convolution(h):
    steps=[v for v in DIRS if h is None or line(v)==h]
    out=[{ZERO:1}]
    for k in range(1,N+1):
        row=defaultdict(int)
        for (x,y),c in out[-1].items():
            for a,b in steps: row[x+a,y+b]+=c
        out.append(dict(row))
    return out

H=(FULL,HORIZONTAL,VERTICAL,ZERO)
S={h:convolution(h) for h in H}
LINES=sorted({line(v) for row in S[FULL] for v in row if v!=ZERO})
F=[factorial(i) for i in range(N+1)]

def coeff_walk(h,u,sign):
    weight=[0]+[sum(row.values())+sign*sum(c for v,c in row.items()
                if u is None or v==ZERO or line(v)==u) for row in S[h][1:]]
    out=[1]
    for n in range(1,N+1):
        out.append(sum(2**(k-1)*(F[n-1]//F[n-k])*weight[k]*out[n-k]
                       for k in range(1,n+1)))
    return out

def coeff_bridge(h,u,sign):
    kernels=[{v:c for v,c in row.items() if u is None or v==ZERO or line(v)==u}
             for row in S[h]]
    out=[{ZERO:1}]
    for n in range(1,N+1):
        row=defaultdict(int)
        for k in range(1,n+1):
            factor=sign*(F[n-1]//F[n-k])
            for (x,y),a in kernels[k].items():
                for (r,s),b in out[n-k].items(): row[x+r,y+s]+=factor*a*b
        out.append(dict(row))
    return [row.get(ZERO,0) for row in out]

def rank_parity(coeff,h,sign):
    zero=coeff(h,ZERO,sign)
    total=coeff(h,FULL,sign)
    for line_u in LINES:
        row=coeff(h,line_u,sign)
        total=[a-2*(b-c) for a,b,c in zip(total,row,zero)]
    return total

def full_rank(coeff):
    rows=[rank_parity(coeff,h,1) for h in H]
    return [a-b-c+d for a,b,c,d in zip(*rows)]

def integer_div(a,b):
    assert a%b==0,(a,b)
    return a//b

p=rank_parity(coeff_walk,FULL,-1); q=full_rank(coeff_walk)
table=[]
for n in range(1,N+1):
    scale=8**n*F[n]
    table.append((integer_div((scale-p[n])*4**n,scale),
                  integer_div(q[n]*4**n,scale)))
source_table=[(0,0),(4,0),(16,0),(84,0),(344,0),(1560,64),
              (6360,504),(27468,3248),(111552,18096),(470608,90712)]
assert table[:10]==source_table
print("Walk closed/interior absorption counts:",table)

pb=rank_parity(coeff_bridge,FULL,-1); qb=full_rank(coeff_bridge)
bridge_table=[]
for n in range(2,11,2):
    ret=S[FULL][n][ZERO]
    bridge_table.append((n,ret+integer_div(pb[n],F[n]),integer_div(qb[n],F[n]),ret))

def brute_bridge(n):
    """Independent exact geometric check; enumerate only returning paths."""
    closed=interior=return_count=0
    points=[]
    def rec(k,x,y):
        nonlocal closed,interior,return_count
        if k==n:
            assert (x,y)==ZERO
            return_count+=1
            nonzero=[v for v in points if v!=ZERO]
            if len(nonzero)<len(points):
                closed+=1
            elif not any(all(a*d-b*c>0 or
                             (a*d-b*c==0 and a*c+b*d>0)
                             for c,d in points) for a,b in nonzero):
                closed+=1
            if nonzero and not any(all(a*d-b*c>=0 for c,d in points)
                                   for a,b in nonzero):
                interior+=1
            return
        for a,b in DIRS:
            p,q=x+a,y+b
            if abs(p)+abs(q)>n-k-1: continue
            if k<n-1: points.append((p,q))
            rec(k+1,p,q)
            if k<n-1: points.pop()
    rec(0,0,0)
    return (n,closed,interior,return_count)

assert bridge_table==[brute_bridge(n) for n in range(2,11,2)]
print("Bridge n, closed/interior numerator, return denominator:",bridge_table)
print("PASS")
