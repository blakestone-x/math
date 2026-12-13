"""Supplementary exact diagnostics for the bare four-edge path.
Run: python3 -IB verify.py | cmp - replay.txt
The proofs, not any finite truncation, establish the theorem.
"""
from fractions import Fraction as F
from itertools import product,combinations

def f(x):return F(str(x))
pi_upper=F(22,7)
assert pi_upper/24<f(.131)
# 4 sin^2(pi/12) = 2-sqrt(3).
assert (2-4*f(.26)**2)**2<3
# cos^2(3 pi/16) = (2+sqrt(2-sqrt(2)))/4.
assert (2-(4*f(.83)**2-2)**2)**2>2
assert f(.83)**3+2*f(.83)**2-f(.83)-1>0
assert (2-f(.518)**2)**2<3
assert f(.518)*f(1.3)<min(2-f(1.3),f(1.3)**2-1)
for vals in [(0,.15,.988,1,1.61,1.52),(.15,.20,.979,.874,1.39,1.37),
             (.20,.23,.973,.655,1.24,1.08),(.23,.26,.965,.57,1.07,.97)]:
    lo,a,C,k,L,R=map(f,vals)
    assert C*C < 1-a*a and (k==1 or k*lo>=f(.131))
    assert 2*C*(C-4*a*(a+f(.131)))>L>R>k*(k+2/C)/(1+k)
print('rational inequalities: pass')

def edge(a,b):return (min(a,b),max(a,b))
def check(steps):
    g=1+steps.count(2)
    if g>3:return 0
    cells=[(0,0)]
    for step in steps:
        a,b=cells[-1]
        cells.append((a+(step!=1),b+(step!=0)))
    s,t=cells[-1][0]+1,cells[-1][1]+1
    c=s+t
    P,Q,T,R,V=range(5)
    X=list(range(5,5+s)); Y=list(range(5+s,5+c))
    H=[P]+X+[R,Q]+Y+[V,T]
    basic={edge(i,i+1) for i in range(4)}
    basic.update(edge(X[a],Y[b]) for a,b in cells)
    occ=[edge(Q,X[0]),edge(P,Y[0]),edge(R,Y[-1]),edge(V,X[-1]),
         edge(P,R),edge(V,Q)]
    boundaries=[edge(R,X[0]),edge(T,Y[0]),edge(Q,Y[-1]),edge(T,X[-1])]
    strip=set()
    for (a,b),(r,l) in zip(cells,cells[1:]):
        if r>a and l>b:strip.update([edge(X[a],Y[l]),edge(X[r],Y[b])])
    for (a,b),(r,l) in zip(cells,cells[2:]):
        if (r-a,l-b)==(1,1):
            strip.update([edge(X[a],Y[l]),edge(X[r],Y[b])])
    strip-=basic
    if steps:
        if steps[0]==0:strip.add(edge(Q,X[1]))
        if steps[0]==1:strip.add(edge(P,Y[1]))
        if steps[-1]==0:strip.add(edge(V,X[-2]))
        if steps[-1]==1:strip.add(edge(R,Y[-2]))
    else:strip.update([edge(P,V),edge(Q,R)])
    if min(s,t)>=2:
        assert len(strip)<=c-min(g,2)
        if g==1 and len(strip)==c-1:
            assert all(a!=b for a,b in zip(steps,steps[1:]))
    else:assert len(strip)<=2
    count=0
    for f0 in range(4-g):
        for missing in combinations(range(6),f0):
            count+=1
            mask={occ[k] for k in missing}
            high=basic|(set(occ)-mask)
            adj=[set() for _ in H]
            for a,b in high:adj[a].add(b);adj[b].add(a)
            flanks=[]
            for a in H:
                near=[b in adj[a] for b in H]
                assert sum(near[k] and not near[k-1] for k in range(len(H)))==1
                flanks.append({H[k] for k in range(len(H)) if not near[k]
                               and (near[k-1] or near[(k+1)%len(H)])})
            flank={a:F0 for a,F0 in zip(H,flanks)}
            possible={edge(a,b) for a in H for b in flank[a] if a in flank[b] and a!=b}
            allowed=strip | mask | {p for k,p in enumerate(boundaries) if k not in missing}
            assert possible<=allowed,(steps,missing,possible-allowed)
    return count
n=0
for m in range(8):
    for word in product(range(3),repeat=m):n+=check(word)
print('mutual flank inventories:',n)

# Guard the summed integer inequality and exposed overrun.
n=0
for u,v,w in product(range(2),repeat=3):
    j=u+v+w
    for g,i,fa,fc in product(range(1,4),range(3),range(3),range(3)):
        if g+i+fa+fc>j:continue
        n+=1
        bound=1-min(g,2)+fa-w+i+(g>=2 and i==1)
        assert bound<=1
        if bound>0:assert u==v==g==1 and fc==0 and i+fa==j-1
print('integer budgets:',n)
