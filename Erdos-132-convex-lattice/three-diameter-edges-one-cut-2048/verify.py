"""Finite diagnostics for the one-occupied-gap-pair theorem."""
from itertools import combinations, product


def pair(a,b):
    assert a!=b
    return tuple(sorted((a,b)))


def staircase(word, x, y, a, b, m, n):
    cells=[(0,0)]
    for step in word:
        i,j=cells[-1]
        cells.append((i+(step!=1),j+(step!=0)))
    X=[x+str(i) for i in range(cells[-1][0]+1)]
    Y=[y+str(j) for j in range(cells[-1][1]+1)]
    marks=[pair(X[0],m),pair(X[-1],n),pair(Y[0],a),pair(Y[-1],b)]
    cuts={pair(X[i],Y[j]) for i,j in cells}
    base=set()
    if not word:
        base.update([pair(a,n),pair(b,m)])
    else:
        if word[0]!=2:
            base.add(pair(m,X[1]) if word[0]==0 else pair(a,Y[1]))
        if word[-1]!=2:
            base.add(pair(n,X[-2]) if word[-1]==0 else pair(b,Y[-2]))
        for (i,j),(k,l) in zip(cells,cells[1:]):
            if k>i and l>j:
                base.update([pair(X[k],Y[j]),pair(X[i],Y[l])])
        for (i,j),(k,l),(u,v) in zip(cells,cells[1:],cells[2:]):
            if u-i==v-j==1:
                base.add(pair(X[i+u-k],Y[j+v-l]))
    c=len(X)+len(Y)
    g=1+word.count(2)
    assert len(cuts)==c-g
    assert len(base)<=c-1+(not word)-(g>1)
    return X,Y,cuts,marks,base


def mutual(marks, polygon):
    limits={}
    for j,pin in enumerate(polygon):
        line=polygon[j+1:]+polygon[:j]
        used=[h for h,z in enumerate(line) if pair(pin,z) in marks]
        lo,hi=min(used),max(used)
        assert used==list(range(lo,hi+1))
        assert 0<lo and hi<len(line)-1
        limits[pin]={line[lo-1],line[hi+1]}
    return {pair(a,b) for a in polygon for b in limits[a] if a in limits[b]}



def parse(word):
    X,Y,cuts,arms,st=staircase(word,'x','y','P','S','U','T')
    H=['P']+X+['S','Q','U']+Y+['T','R']
    D={pair(*uv) for uv in ('PU','QR','ST')}
    legs=[pair(*uv) for uv in ('PQ','UR','SR','QT')]
    marks=D|cuts|set(arms+legs)
    extras=mutual(marks,H)-st
    return H,D,cuts,arms,legs,st,extras


def htests():
    walks=tests=0
    for length in range(6):
        for word in product(range(3),repeat=length):
            H,D,C,arms,legs,st,ex=parse(word)
            s=sum(x.startswith('x') for x in H)
            t=sum(x.startswith('y') for x in H)
            x,y='x'+str(s-1),'y'+str(t-1)
            requirements={
                pair('P','S'):[4,6], pair('T','U'):[5,7],
                pair('R','y0'):[5,2], pair('Q','x0'):[4,0],
                pair('R',x):[6,1], pair('Q',y):[7,3]}
            assert ex == set(requirements)
            A=arms+legs
            walks+=1
            for k in range(4):
                if 1+word.count(2)+k>4: continue
                for ix in combinations(range(8),k):
                    missed={A[i] for i in ix}
                    candidates=mutual(D|C|(set(A)-missed),H)
                    rem=candidates-missed
                    valid={e for e in ex if set(requirements[e]).isdisjoint(ix)}
                    assert rem<=st|valid
                    inner=rem&st
                    saturated=not word and len(inner)==2
                    h=bool(2 in word or {0,2}<=set(ix) or {1,3}<=set(ix))
                    assert len(inner)<=s+t-1+saturated-h
                    if saturated: assert set(ix)<=set(range(4,8))
                    tests+=1
    return walks,tests


def budgets():
    # Order of junctions V,J,L,K; leg bits PQ,UR,SR,QT.
    # Exhaust all support masks and all g,i satisfying (2); saturation flag
    # is deliberately allowed when the ledger alone cannot force it.
    rows=cases=0
    for flags in product((0,1),repeat=4):
        V,J,L,K=flags
        j=sum(flags)
        for missing in product((0,1),repeat=8):
            k=sum(missing)
            if k>=j: continue
            a,b,c,e,p,r,s,t=missing
            goodQ=not(s or r)
            goodR=not(p or t)
            chi=bool((p and r and (a or b)) or (s and t and (c or e)))
            xi=bool((not(J or V) and (p or r)) or
                    (not(L or K) and (s or t)))
            lam=bool((p and r and J+V==1) or (s and t and L+K==1))
            assert chi+xi+lam<=1
            nQ,nR=V+L,J+K
            if chi or xi or lam: assert nQ and nR
            if chi: assert (k,j)==(3,4)
            if xi: assert (k,j)==(1,2) and goodQ+goodR==1
            if lam: assert (k,j)==(2,3)
            for g in range(1,5):
                for i in range(1,5):
                    if g+i+k>j+1: continue
                    eta=bool(g>=2 or (a and b) or (c and e))
                    if g>=2: ii=min(i*(i-1)//2,2)
                    elif eta: ii=i*(i-1)//2
                    else:
                        ii=0
                        if i>=2 and ((p and r) or (s and t)): assert j==4
                    assert ii<=eta+g-1
                    for sig in range(2):
                        if sig and (g>1 or a or b or c or e or J*V or L*K): continue
                        rows+=1
                        if sig: assert goodQ+goodR>=1 and k<=1
                        budget=3-sig-chi-xi-lam
                        if not nQ or not nR:
                            assert 2<=budget-(1-sig)
                        # If both lists have an extremum that can be the
                        # exception for one next chord (J,L or V,K).
                        if (not V and not K) or (not J and not L):
                            assert 2<=budget
                        for r0 in range(4):
                            if r0==3 and (nQ==2 or nR==2 or goodQ or goodR): continue
                            if goodQ and r0>nQ: continue
                            if goodR and r0>nR: continue
                            receipt=(goodQ and goodR and r0==2) or (xi and r0>0)
                            if receipt and sig: continue
                            excess=(goodQ+goodR) if not (sig or receipt) else 0
                            assert r0+excess<=budget
                            # Total after cancelling marks and other costs.
                            assert k+2*i-eta+ii<=j+i
                            cases+=1
    return rows,cases


if __name__=='__main__':
    print('staircases, unit masks:',*htests())
    print('ledger rows, central tie bounds:',*budgets())
    print('PASS (finite diagnostics only)')
