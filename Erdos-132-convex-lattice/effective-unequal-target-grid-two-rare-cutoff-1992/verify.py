"""Exact scalar and finite unequal-shell diagnostics. No floating-point test."""
from fractions import Fraction as F
from collections import defaultdict,Counter
from itertools import product,combinations
from math import gcd,factorial

def constants():
    n=10**36
    q=25600
    assert 2**96*15**6<n
    assert F(65,100)/q>F(1,40000)
    assert 2*(n-1)**2>F('1.99')*n*(n+2)
    assert 2*(F('.65')+F('.35')/15)<F('1.347')
    assert 2/F('1.65')+F(1,15)<F('1.279')
    assert (10**12)**3==n and 16**3==8**4
    assert 1<=F('.01')*10**24
    assert F('16.01')*40000<F('.001')*10**12
    assert 8<F('.001')*16*10**24
    assert 4*F('4.001')<F('16.01')
    assert 2*F('1.001')**8*F('4.001')**3<F('3.4')**4
    assert F('16.01')**2*q*q<F('.17')*10**12
    assert F('3.4')/8==F('.425')
    a=F('1.347')+F('.17')+F('.425')
    b=F('1.279')+4*F('.17')/F('1.65')**2+F('.425')
    assert a<F('1.99') and b<F('1.99')
    print('large-circle cutoff:',2**96*15**6)
    print('normalized one/two-target slacks:',F('1.99')-a,F('1.99')-b)

def norm(x): return sum(a*a for a in x)
def minus(x,y): return tuple(a-b for a,b in zip(x,y))
def circle(r):
    return sorted(((x,y) for x in range(-r,r+1) for y in range(-r,r+1)
                   if x*x+y*y==r*r),key=lambda p:(p[1]<0,-p[0] if p[1]>=0 else p[0]))
def triple(A,B,C):
    a,b,c=A; d,e,f=B; g,h,i=C
    return a*(e*i-f*h)-b*(d*i-f*g)+c*(d*h-e*g)
def affine(P,Q,R,S):
    M=[minus(Q,P),minus(R,P),minus(S,P)]
    return any(triple(*[[row[j] for j in J] for row in M]) for J in combinations(range(4),3))
def canonical(p,q,c):
    row=tuple(2*x for x in p)+tuple(-2*y for y in q)+(c,)
    d=gcd(*row)
    if next(x for x in row if x)<0: d=-d
    return tuple(x//d for x in row)
def tests():
    # Integral target coordinates. Pin labels need not belong to either
    # tested target shell. Include proportional unmatched equations.
    P={p for p in product(range(-4,5),repeat=2) if any(p)}
    P|={(a,0) for a in (5,10,13,15,17,20,25,30,35,39,45,50,60,65,75,85)}
    pins=sorted(P)
    tested=eqs=cells=quadtests=tied=0
    largest=0
    for a,b in ((65,65),(25,65),(65,25),(65,85),(85,65)):
        A,B=circle(a),circle(b)
        def tabs(S):
            out={}
            for p in pins:
                T=defaultdict(list)
                for i,x in enumerate(S): T[norm(minus(x,p))].append(i)
                out[p]=T
            return out
        TA,TB=tabs(A),tabs(B)
        lines=Counter()
        samples={}
        for p,q in product(pins,repeat=2):
            if sorted((a*a,norm(p)))==sorted((b*b,norm(q))): continue
            tested+=1
            c=a*a-b*b+norm(p)-norm(q)
            line=canonical(p,q,c)
            lines[line]+=1
            matches=[(i,j) for d in TA[p].keys() & TB[q].keys()
                     for i,j in product(TA[p][d],TB[q][d])]
            eqs+=len(matches)
            if not matches: continue
            vertices=[A[i]+B[j] for i,j in matches]
            assert all(sum(z*t for z,t in zip(x,line))==line[-1] for x in vertices)
            largest=max(largest,len(matches))
            for t in (1,2,3,5,9,14):
                visited={(i*t//len(A),j*t//len(B)) for i,j in matches}
                assert len(visited)<=4*t+8
                cells+=1
            if len(matches)>4 and len(samples)<20 and line not in samples:
                samples[line]=vertices
        assert max(lines.values())<=2
        tied+=sum(x==2 for x in lines.values())
        for V in samples.values():
            s=len(V); independent=0
            for inds in combinations(range(s),3):
                dep=0
                for k in range(s):
                    if k in inds: continue
                    if affine(*(V[i] for i in inds),V[k]): independent+=factorial(3)
                    else: dep+=1
                assert dep<=1
            assert independent>=(s-4)**4
            quadtests+=1
    assert tied>0 and largest>=5 and quadtests>0
    print('unmatched ordered pins, solutions, grid counts:',tested,eqs,cells)
    print('double hyperplanes, maximum solutions, quadruple certificates:',tied,largest,quadtests)

if __name__=='__main__':
    constants()
    tests()
