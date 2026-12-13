"""Auxiliary nonauthor checks for the one-split P7 proof. Python 3.10+."""
from collections import Counter
from itertools import product, combinations
from fractions import Fraction as Q

# Create occupancy first from a list of NONVERTEX doubles, then
# separately place T on a free ordinary gap if doubled. Use one
# mark mask (ordinary bits low, four actual hinges high).
counts=Counter()
for j in [4,5]:
    for occupied in combinations(range(7),j):
        # Positions 0 and 1 ordinary, positions 2..6 seam pivots.
        S=set(occupied)-{0,1}
        for h in range(3):
            extra=[p for p in (0,1) if p not in occupied] if h==2 else [None]
            for el,t,mask in product(extra,range(3),range(64)):
                O=(set(occupied)|{el})&{0,1}
                i=t+int(h==0)
                ea=mask.bit_count()
                e=h+ea
                if i==0 or not 5<=e<=7 or (e==7 and t==0):continue
                if e+10+j-t<20:continue
                assert e+10+j-t==ea+11-i+len(S)+len(O)
                for split in range(2,7):
                    # Retained hinges cannot remain marked at the split.
                    changed={split-1,split}&{2,3,4,5}
                    actual={k for k in range(2,6) if mask&(1<<k)}
                    ordinary=(mask&3).bit_count()
                    if any(set(range(u,u+4))<=S for u in (2,3)):
                        tag='A'
                    elif len(O)==2:
                        assert S&{2,3,5,6}
                        if ordinary:tag='B'
                        else:
                            assert len(S)==len(actual)==4
                            if 4 not in S:
                                assert {2,5}-changed
                                tag='C'
                            else:
                                c=3 if 3 in S else 5
                                assert {c-1,c,c+1}<=S
                                assert {c-1,c}-changed or split==c
                                tag='D'
                    elif len(S)==4:
                        assert ea>=5 and len(actual)>=3
                        tag='E' if 4 in S else 'F'
                        if tag=='E':
                            c=3 if 3 in S else 5
                            assert {c-1,c,c+1}<=S
                            assert ordinary==2 or split==c or (actual-changed)&{c-1,c}
                        else:
                            assert S=={2,3,5,6}
                            # If both central hinges have retained equality,
                            # the split cannot touch either of them.
                            assert min(split,8-split)==2 or changed&{3,4}
                            assert split==4 or changed&{2,5}
                    else:
                        assert len(S)==3 and ea==6 and len(O)==i==1
                        tag={4:'G',3:'H',2:'I'}[min(split,8-split)]
                    counts[tag]+=1
assert sum(counts.values())==4550
print('Rows:',sorted(counts.items()),sum(counts.values()))

# Remaining support pairs legal under the one-step cap, split at P3.
for a,b in [(6,1),(7,2)]:
    excluded={x for x in range(1,8) if abs(a-x)==1 or abs(b-x)==1}
    possible=[k for k in range(2,7) if not {k-1,k+1}&excluded]
    assert possible==([2,5] if a==6 else [3,6])
    print('Ordinary supports',a,b,'permit seam pivots',possible)

# Exact Laurent numerator of the interior sum for formal
# r=exp(i*a/2), s=exp(i*b/2). Each consecutive forward vector
# token x multiplies the preceding vector by -exp(i*x).
for last in 'ba':
    word='bbab'+last
    x,y=-word.count('a'),-word.count('b')
    edges=[]
    for h in range(6):
        edges.append(((x,y),(-1)**h))
        if h==5:break
        x+=2*(word[h]=='a')
        y+=2*(word[h]=='b')
    assert edges[0][0]==tuple(-z for z in edges[-1][0])
    actual=Counter()
    for ex,v in edges[1:5]:actual[ex]+=v
    # i*4*sin(b/2)*cos((a+b)/2)*exp(i*(b-d)/2)
    # = (s-s^-1)(rs+(rs)^-1) * (1 or s/r).
    offset=int(last=='a')
    predicted=Counter()
    for l,m in product((-1,1),repeat=2):
        predicted[m-offset,l+m+offset]+=l
    assert dict(predicted)==dict(actual)
    print('Phases:',word,sorted(actual.items()))

# Ascending polynomial coefficients; do not infer identities from
# floating point values at putative roots.
def add(*args):
    return [sum(u[i] for u in args if i<len(u)) for i in range(max(map(len,args)))]
def times(u,v):
    w=[0]*(len(u)+len(v)-1)
    for i,a in enumerate(u):
        for j,b in enumerate(v):w[i+j]+=a*b
    return w
def value(u,p):
    return sum(a*p**i for i,a in enumerate(u))
J=times([1,1],[3,-1])
sym=add([-1],[0]+J)
N=add([0,2],times([1,1],[2,-1]))
asym=add(times(N,N),times([0]+J,times([-1],add(times([2],N),[0,1,2]))))
assert asym==[4,0,-24,-16,8,0]
assert value(sym,Q('1.13')**2-1)<0<value(sym,Q('1.14')**2-1)
assert value(asym,Q('.372'))>0>value(asym,Q('.373'))
print('Symmetric and asymmetric polynomials in p:',sym,asym)
