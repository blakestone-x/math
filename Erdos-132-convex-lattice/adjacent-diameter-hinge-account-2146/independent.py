"""Independent interval/ledger checks for the adjacency account. Not a realization test."""
from itertools import product as P
from collections import Counter

def windows():
    jumps = ['Z']+['Z'+''.join(w)+'Z' for l in range(4) for w in P('XYZ',repeat=l)]
    shapes = ['', 'XY', 'YX']
    got = Counter()
    cases = 0
    for a,b,c in P(shapes, repeat=3):
        for p,q in P(jumps, repeat=2):
            cases += 1
            s = a+p+b+q+c
            u = [(0,0)]
            for ch in s:
                x,y = u[-1]
                u.append((x+(ch!='Y'),y+(ch!='X')))
            j1, j2 = len(a), len(a+p+b)
            strips = [(u[j1],u[j1+len(p)]),(u[j2],u[j2+len(q)])]
            last = {x:y for x,y in u}
            first = {y:x for x,y in u[::-1]}
            cuts = u[j1+1:j1+len(p)] + u[j2+1:j2+len(q)]
            xc,yc = {x for x,y in cuts},{y for x,y in cuts}
            def possible_unit(x,y):
                return x+1==first[y] and last[x]+1==y and not (x in xc and y in yc)
            for l,(x,j) in enumerate(u):
                if last[x]!=j: continue
                for h in range(l+1,min(l+5,len(u))):
                    i,y=u[h]
                    if i!=first[y] or i-x>2 or y-j>2: continue
                    if any(xx<=x<=ii and jj<=y<=yy for (xx,jj),(ii,yy) in strips): continue
                    if i-x==2 and not possible_unit(x+1,y): continue
                    if y-j==2 and not possible_unit(x,j+1): continue
                    w = s[l:h]
                    assert w in ('XY','XZ','ZY','XYZ','ZXY','ZZ'),w
                    if w=='ZZ': assert not b and l+1==j2
                    if w=='XZ': assert x+1 not in xc and sum(x1==x+1 for x1,y1 in u)==1
                    if w=='ZY': assert y-1 not in yc and sum(y1==y-1 for x1,y1 in u)==1
                    if w in ('XYZ','ZXY'):
                        assert x+1 not in xc and y-1 not in yc
                        assert sorted((sum(x1==x+1 for x1,y1 in u),sum(y1==y-1 for x1,y1 in u)))==[1,2]
                    got[w]+=1
    assert len(got)==6
    print('Lifted triples, passing pairs by word:', cases, sorted(got.items()))

def saved():
    # Every center claims at most one unit.  A receipt is only an incoming payment,
    # not a condition on whether the other panel uses a before-radial credit.
    # Check the one-position ledger for the only panel needing new estimates.
    c=0
    for m in range(7):
        for jump,active,leaf,receipt,mark,sat,l,s in P('FSEO',*([range(2)]*7)):
            if active and (l or leaf or m): continue
            if active and jump in 'EO' and s: continue
            if receipt and (not m or jump!='E'):continue
            if mark and jump!='E':continue
            if leaf and (not m or jump!='E'):continue
            if leaf+receipt+mark>1:continue
            if sat and jump!='O':continue
            if jump in 'EO' and l+s>m+1: continue
            if sat and active:continue
            if jump=='O':
                # Other ordinary mark and reciprocal, if present, are already paid
                # by the strip's strict arm(s); saturation has no such charge.
                assert 2*(l+s+active)+sat<=2*(m+2)
            else:
                assert l+s+active+leaf+receipt+mark<=m+2
            c+=1
    print('Sole-position relaxed ledger rows:',c)

def ownership():
    c=0
    for h in range(4,10):
        for H in P((0,1,2),repeat=h):
            # CCW fixed regular-regular ownership, hinge gets mixed,
            # both hinge ends distinct. Each shared X or Z owns exactly one.
            if not any(H):continue
            bins=Counter()
            for j,v in enumerate(H):
                k=(j+1)%h
                if H[k]:
                    bins[k,-1]+=1
                elif v:
                    bins[j,1]+=1
                else:
                    bins[k,0]+=1
            assert max(bins.values())==1
            # Ambiguous owner choice affects a single endpoint panel only.
            for k,x in enumerate(H):
                if x: assert bins[k,-1]<=1 and bins[k,1]<=1
                else: assert bins[k,0]<=1
            c+=1
    print('Cyclic regular/hinge orientation words:',c)
windows(); saved(); ownership()
