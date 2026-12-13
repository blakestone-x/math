"""Diagnostic for the analytic two-nonstar theorem; not a proof cutoff.
Python standard library. All scalar comparisons use integer ratios.
"""
from collections import Counter
from fractions import Fraction as F
from itertools import combinations, product

assert __debug__
stats = Counter()


def e(x, y):
    return frozenset((x, y))


def guards():
    D = F('1.12')
    p = F('.255')
    d = F('.86')
    a = F('1.732')
    assert a*a < 3 and D*D - 1 < p
    assert (1325 - 1568*F('.7'))**2 < 159*327
    assert (D+1)/a < 3-D and 1-p > d*d and D*D < 2*d*d
    assert F(1, 2)-p/16 > F('.48')
    assert (D+1)*(1-D/a) > F('.748')
    assert 1/(2*d) < F('.6') and F('.748') > p
    assert F('.252')/F('1.6') < F(1, 2)
    u = F('.70')
    assert u-F('.748')/u+F('.252')/F('.8') < 0 and u*u > p
    assert 2-F(4, 3)*(D-1) > (D+1)/a and 4*(D-1)/a < 1
    # 2 sin(pi/12) squared = 2-sqrt(3).
    assert 2-a < F('.518')**2 and F('.707')**2 < F(1, 2)
    assert F('.61')**2 < 1-D*D/2
    assert F('.518') < F('.4')*(F('.707')+F('.61'))


def path(p, first, suppress_at):
    # First edge followed by alternating one-place advances.
    w = [(p[0],p[1])]
    for j in range(2,len(p)):
        r = j % 2
        x = list(w[-1])
        if j-1 == suppress_at:
            x[r] = -1
            w.append(tuple(x))
        x[r] = p[j]
        w.append(tuple(x))
    return [z[::first] for z in w]


class Polygon:
    def __init__(self, words):
        self.dia = {e(*z) for z in words}
        self.ring = H = []
        for row in zip(*words):
            for i, x in enumerate(row):
                if not i or row[i-1] != x:
                    H.append(x)
        assert len(H) == len(set(H)) == len(words)+2
        self.succ = R = {v:H[(j+1)%len(H)] for j,v in enumerate(H)}
        self.pred = L = {v:H[j-1] for j,v in enumerate(H)}
        self.nb = {v:{L[v],R[v]} for v in H}
        self.mate = {v:{t for t in H if e(t,v) in self.dia} for v in H}
        self.side = {e(v,R[v]) for v in H}
        self.ctrl = {e(v,R[v]):self.mate[v] & self.mate[R[v]] for v in H}
        self.jumps = {}
        for (a,b),(c,d) in zip(words,words[1:]+[words[0][::-1]]):
            if a!=c and b!=d:
                s, t = e(a,c), e(b,d)
                assert not self.ctrl[s] and not self.ctrl[t]
                self.ctrl[s], self.ctrl[t] = t,s
                self.jumps[s] = t
                self.jumps[t] = s
        assert len(self.jumps) == 4
        assert all(self.ctrl.values())
        assert sum(map(len,self.jumps)) == len(set().union(*self.jumps))
        self.ordinary = set(self.jumps)
        self.slots = set()
        self.strong = set()
        # Detect possible marks or ties from the disjoint diameter
        # tests alone, separately from the word's slot formulas.
        for v,w in combinations(H,2):
            z = e(v,w)
            if z in self.dia:
                continue
            need = 2
            for diam in self.dia:
                if z & diam:
                    continue
                order = [t for t in H if t in z or t in diam]
                if abs(order.index(v)-order.index(w))==2:
                    continue
                cnt = sum(e(order[j],order[j+2]) in self.dia for j in (0,1))
                need = min(need,cnt)
            if need==2:
                self.slots.add(z)
            if need:
                self.strong.add(z)
        assert not self.side & (self.slots | self.dia)
        assert len(self.slots) == len(H)-2-int(-1 in H)

    def inspect(self, marks, selected, suppressed=False):
        H = self.ring
        L,R = self.pred, self.succ
        hi = {x:self.mate[x] | {y for y in H if e(x,y) in marks} for x in H}
        self.hi = hi
        self.ext = ext = {}
        flank = {}
        for v in H:
            order = H[H.index(v)+1:]+H[:H.index(v)]
            j = min(order.index(w) for w in hi[v])
            k = max(order.index(w) for w in hi[v])
            assert j>0 and k+1<len(order) and set(order[j:k+1]) == hi[v]
            flank[v] = {order[j-1],order[k+1]}
            for x in self.nb[v]:
                ext[v,x] = (hi[v]-self.mate[v]) & self.mate[x]
                assert len(ext[v,x])<=1
            assert ext[v,L[v]] | ext[v,R[v]] == hi[v]-self.mate[v]
            if ext[v,L[v]]:
                assert ext[v,L[v]] == {order[j]}
            if ext[v,R[v]]:
                assert ext[v,R[v]] == {order[k]}
        spent = Counter()
        for z in self.strong-marks:
            a,b = tuple(z)
            if b not in flank[a] or a not in flank[b]:
                continue
            if z in self.slots:
                assert not suppressed
                continue
            charges = []
            for x,y in [(a,b),(b,a)]:
                for w in self.nb[y] & (hi[x]-self.mate[x]):
                    assert self.mate[w] <= self.mate[y] and len(self.mate[w])==1
                    assert x not in ext[w,y]
                    if w==-1:
                        assert -1 not in z
                        continue
                    n, = self.nb[w]-{y}
                    assert e(w,n) in self.ordinary
                    assert ext[w,n]=={x}
                    charges.append(w)
                    if e(w,n) not in selected:
                        spent[w]+=1
            assert charges or (suppressed and -1 not in z)
            if suppressed and -1 in z:
                assert charges and all(any(w in j for j in selected) for w in charges)
            stats["extension checks"]+=1
        assert max(spent.values(),default=0)<=1
        if suppressed:
            return
        for j in selected:
            assert not set(j)&spent.keys()
        assert self.ordinary-selected==set() or marks==self.slots

    def internal(self, paths, marks, selected):
        ctrl = self.ctrl
        junc = self.ordinary
        terminal = set().union(*junc)
        four = {e(p[1],p[2]) for p in paths if len(p)==4}
        missing = set()
        for p in paths:
            for y in (p,p[::-1]):
                a,b,c,f = y[:4]
                if e(a,f) not in marks:
                    missing.add(a)
                    g, = [q for q in junc if b in q]
                    assert not (g & self.mate[f] or ctrl[g] & self.hi[f])
        # An unprotected end for a single at w can use only a
        # controller among the supports T. An active extension on
        # this side protects against a partner not supported there.
        def unprotected(w,T):
            return {e(w,z) for z in self.nb[w] if e(w,z) not in selected
                    and ctrl[e(w,z)] & T and self.ext[w,z] <= T}
        for a,b in combinations(self.ring,2):
            g = unprotected(a,{b})
            t = unprotected(b,{a})
            if g and t:
                assert not (g|t)&junc
                assert e(a,b) in self.dia and len(g)==len(t)==1
                if a in terminal and b in terminal:
                    assert e(a,b) in four
                else:
                    stats["adjacent seam exclusions"]+=1
        singles = Counter()
        for q in selected:
            for w in ctrl[q]:
                g = unprotected(w,q)
                if not g:
                    continue
                assert len(g)==1
                if len(selected)==3:
                    assert g<=junc-selected
                else:
                    assert w in missing
                singles[w]+=1
        assert max(singles.values(),default=0)<=1
        assert len(singles)<=len(missing)+2*(len(selected)==3)
        t = sum(len(p)==4 and p[0] in missing for p in paths)
        b1 = len(self.slots-marks)
        assert t<=1
        for q in range(len(selected)-1):
            val = b1+t+q+2*(len(selected)==3)-len(missing)*(q==2)
            if len(selected)==3 or b1<=1:
                assert val<=3+b1
            if b1+t<=2:
                if val>3:
                    assert b1==q==2 and t==len(missing)==0
        stats["reduced masks"]+=1
        return missing


def run(k,l,tag):
    A, B = tuple(range(k)), tuple(range(k,k+l))
    def word(z=None):return path(A,1,z)+path(B,tag,None)
    H = Polygon(word())
    assert {e(p[t],p[t+3]) for p in (A,B) for t in range(len(p)-3)}<=H.slots
    for drop in [None]+list(H.slots)+list(H.ordinary):
        marks = H.slots-{drop}
        selected = H.ordinary-{drop}
        H.inspect(marks,selected)
        H.internal((A,B), marks, selected)
    for z in range(1,k-1):
        O = Polygon(word(z))
        O.inspect(O.slots,O.ordinary,True)
        assert O.ordinary==H.ordinary
        marks = {r for r in O.slots if -1 not in r}
        missing = set()
        if z>=2:
            missing.add(e(A[z-2],A[z+1]))
        if z<=k-3:
            missing.add(e(A[z-1],A[z+2]))
        assert H.slots-missing==marks
        H.inspect(marks,H.ordinary)
        m=H.internal((A,B),marks,H.ordinary)
        if len(missing)==2 and not m:
            assert 3<=z<=k-4 and not {A[z-1],A[z+1]} & set().union(*H.ordinary)
            stats["interior restoration cases"]+=1
        stats["restored fans"]+=1
    stats["path orientations"]+=1


guards()
for data in product(range(4,13),range(4,13),(1,-1)):
    run(*data)
for k,v in sorted(stats.items()):
    print(k,v)
