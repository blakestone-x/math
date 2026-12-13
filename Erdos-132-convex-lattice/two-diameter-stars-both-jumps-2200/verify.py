"""Finite diagnostics only. Python >=3.8. All arithmetic exact."""
from itertools import product
from fractions import Fraction as F
def pair(u,v): return ''.join(sorted((u,v)))
def steps():
    for l in range(4):
        for word in product("xyz",repeat=l):
            if word.count('z')<=1: yield word
def strip(z,t,word):
    X=[z+'0'];Y=[t+'0'];cells=[]
    for step in ('',)+word:
        if step in ('x','z'): X.append(z+str(len(X)))
        if step in ('y','z'): Y.append(t+str(len(Y)))
        cells.append((X[-1],Y[-1]))
    return X,Y,cells
def row(b,u,v,f):
    X,Y,C=strip('x','y',u);Z,T,E=strip('z','t',v)
    B='B' if b==2 else 'A'
    H=list('PQ')+X+list('AB' if b==2 else 'A')+Z+['U']+Y+['V']+T
    def prev(x): return H[H.index(x)-1]
    def nxt(x): return H[(H.index(x)+1)%len(H)]
    high={x:set() for x in H}
    def edge(x,y):
        high[x].add(y);high[y].add(x)
    for x,y in ['PU','QU','AV',B+'V']+C+E: edge(x,y)
    internal=set();budget=0
    for idx,(a,c,d,e,W,J) in enumerate((('Q','A','U','V',X,Y),(B,'U','V','P',Z,T))):
        for i,(x,y) in enumerate(((a,J[0]),(c,J[-1]),(d,W[0]),(e,W[-1]))):
            if i+4*idx!=f:edge(x,y)
        internal.update(pair(x,y) for x in [a]+W+[c] for y in [d]+J+[e])
        budget+=len(W)+len(J)-1+(idx==f//4)+(len(W)==len(J)==1 and idx!=f//4)
    fl={x:{u for y in high[x] for u in (prev(y),nxt(y)) if u!=x and u not in high[x]} for x in H}
    cand={pair(x,y) for x in H for y in fl[x] if x in fl[y]}
    assert len(cand&internal)<=budget
    allowed={pair('P',Y[0]),pair('Q',Z[-1])}
    if b==2:allowed.update([pair('B',Y[-1]),pair('A',T[0])])
    else:allowed.update([pair(X[-1],T[0]),pair(Y[-1],Z[0])])
    assert cand-internal<=allowed
    return len(cand-internal)
for b in (1,2):
    values=[row(b,u,v,f) for u in steps() for v in steps() for f in range(-1,8)
          if (u+v).count('z')+(f>=0)<=1]
    print('forks',b,'masks',len(values),'max external polygon',max(values))
assert F(173,100)**2<3 and 1+1/(1+F(173,100))<F(117,100)**2
assert 2-F(173,100)<F(52,100)**2
assert F(217,100)/6<F(37,100)
assert F(217,100)*F(52,100)/(2*F(173,100))<F(33,100)
assert F(74,100)*F(117,100)<1
rows=0
for b in (1,2):
    for j in range(b+1):
        for ell,i,u,f in product(range(2),repeat=4):
            if ell+i+u+f+b-j>1:continue
            assert b-j+i+u+2*f<=2
            rows+=1
print('saturation guards passed; defect rows',rows)
