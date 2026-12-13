"""Coarse score masks; no test for geometric realizability."""
from fractions import Fraction as Q
from collections import Counter
from itertools import product

# cos(t) >= 1-t^2/2 at the positive rational cutoffs.
for p,terms in [(Q('.106'), ['.44','.31','.21']),
                (Q('.08'),  ['.385','.27'])]:
    x,y,*z = map(Q,terms)
    assert (1-p/2)**2 < (1+p)*(1-x*x/2)**2
    assert 1 < (1+p)*(1-y*y/2)**2
    if z:
        t, = z
        assert 1 < (1+p)*(1-t*t)**2
        assert x+3*y+t > Q(11,7)
    else:
        assert 2*x+3*y > Q(11,7)
print("Both angular cutoffs checked")

# A1L/R: the selected side meets the unit leg at the left/right block.
# Cxy: numbers of missing arms at the left/right block.
letters = 'F0 F1 F2 A0 A1L A1R A2 B0 B1 B2'.split()
letters += ['C%d%d' % t for t in product(range(3),repeat=2)]
def cost(x):
    return 1+int(x[1])+int(x[2]) if x[0]=='C' else 'FAB'.index(x[0])
def score(x):
    return 2-cost(x) if x[0]=='C' else int(x[1])-cost(x)
def rev(x):
    if x.startswith('A1'): return 'A1L' if x[-1]=='R' else 'A1R'
    return x[0]+x[2]+x[1] if x[0]=='C' else x

def local(p,q,ff,total):
    if p[0]=='C':
        if p[2]!='0': return ''
        if q in ('F1','F2','A2'): return 'arm'
        if q=='A1L': return 'ca'
        if q=='C00' and (p=='C00' or total==4): return 'cc'
        return ''
    if q[0]=='C': return ''
    if p in ('F2','A2') and q[1]!='0': return 'triple'
    if p=='F2' and q[0]!='B': return 'FH'
    if p=='A2' and q[0]=='F': return 'HF'
    if p=='F1' and q=='F1': return 'TWO'
    if p=='F1' and q[0]=='F' and ff: return 'FF'
    if p=='F1' and q in ('B2','A1L'): return 'LAST'
    return ''

def run(h,second,extra):
    # P is a longest block after removing fan interiors.
    # Q is second. All other blocks are single edges.
    edge=set(range(h))-{0,second}
    cap=12-2*h
    count=Counter()
    def visit(w,s,e):
        if s+2*(h-len(w)) < 3+extra: return
        if len(w)<h:
            i=len(w)
            for x in letters:
                if e+cost(x)>cap: continue
                if x=='F2' and not (i in edge and (i+1)%h in edge): continue
                if not extra and x=='F1' and i in (0,h-1): continue
                visit(w+[x],s+score(x),e+cost(x))
            return
        count['candidate']+=1
        # For h=4 use FF only when P is outside the measured triple.
        why=''
        use_ca=False
        for i in sorted(edge):
            ff=h==5 or (not extra and i==2)
            p,q=w[i-1],w[i]
            why=local(p,q,ff,e) or local(rev(q),rev(p),ff,e)
            if why=='ca':
                use_ca=True
                why=''
            if why: break
        if not why and use_ca: why='ca'
        if not why and h==4 and second==1 and not extra:
            if w[1:]==['C00','F0','C00'] and w[0] in ('C00','A2'):
                why='cf'
        if why in ('ca','cf'): print(why, *w)
        count[why or 'open']+=1
        if not why: print('OPEN',h,second,extra,w,s,e)
    visit([],0,0)
    print(h,second,extra,' '.join('%s:%d'%z for z in sorted(count.items())))
    assert not count['open']

for h,m,k in product((4,5),(1,2),(0,1)):
    run(h,m,k)
