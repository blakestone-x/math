"""Exact marked scores, threshold, breadth and decoding checks."""
from itertools import combinations,product
from fractions import Fraction as F

def typ(x):
    rank={v:j for j,v in enumerate(sorted(x),1)}
    return tuple(rank[v] for v in x)

def marked(p):
    return {(typ(tuple(p[i] for i in X)),sum(i<c for i in X),c)
            for h in range(len(p)+1) for X in combinations(range(len(p)),h)
            for c in range(len(p)+1)}

def scores(p):
    col=[0]*(len(p)+1)
    for _,_,c in marked(p): col[c]+=1
    return col

P=(1,5,8,4,6,2,7,3)
Q=[P[:g]+(9,)+P[g:] for g in range(9)]
base=scores(P)
rows=list(map(scores,Q))
print("P ",*base)
for g,row in enumerate(rows):print("Q"+str(g),*row)
assert max(base)==138
assert rows[6][4]==278
assert max(v for g,row in enumerate(rows) for c,v in enumerate(row) if (g,c)!=(6,4))==272
rho=lambda t: (1-F(8*t,2**t))**4
assert 278*rho(16)<276<278*rho(17)

def U(t):
    return tuple(2*t*r-c for c in range(2*t) for r in range(1,2*t+1))

def pad(t):
    u=U(t)
    return tuple(v+j*len(u) for j in (1,3,0,2) for v in u)

def circle_breadth(w):
    m=len(w)
    return min(d+abs(w[i]-w[(i+d)%m]) for i in range(m) for d in (1,2))

for t in (17,18,31):
    A=pad(t); N=len(A)
    assert N==16*t*t and sorted(A)==list(range(1,N+1))
    assert circle_breadth(A+tuple(N+x for x in P))==3
    winner=tuple(N+x for x in Q[6][4:])+A+tuple(N+x for x in Q[6][:4])
    assert winner[2:4]==(N+9,N+7)
    assert typ([x for x in winner if x not in (N+8,N+9)])==typ([x for x in winner if x not in (N+8,N+7)])
print("PASS: strict margin at t=17; circular breadth and two-deletion witnesses.")

# Exhaustively check the ample-selection decoding claim on the 4x4 grid.
t=2; u=U(t); seen=set()
blocks=[(i,j) for i in (0,2) for j in (0,2)]
checks=[tuple(4*(i+d)+j+e for e in range(2)) for i,j in blocks for d in range(2)]
checks+=[tuple(4*(i+e)+j+d for e in range(2)) for i,j in blocks for d in range(2)]
for mask in range(1<<16):
    if all(any(mask>>x&1 for x in pair) for pair in checks):
        v=typ([a for i,a in enumerate(u) if mask>>i&1])
        assert v not in seen
        seen.add(v)
assert len(seen)==7**4
A=pad(5)
count=0
for W in [P]+Q:
    for w,r,c in marked(W):
        out=typ(tuple(len(A)+x for x in w[r:])+A+tuple(len(A)+x for x in w[:r]))
        i,j=0,len(out)
        while out[i]>len(out)-9:i+=1
        while out[j-1]>len(out)-9:j-=1
        assert len(out)-j==r and out[i:j]==A and typ(out[j:]+out[:i])==w
        count+=1
print("PASS:",len(seen),"ample selections;",count,"marked boundary decodings.")
