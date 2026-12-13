"""Exhaustive finite word and incidence-table checks. No realizability assumptions."""
from itertools import combinations, combinations_with_replacement, product
from collections import Counter

def edge(a, b):
    assert a != b
    return tuple(sorted((a,b)))

def profile_check():
    results, stats = set(), Counter()
    for t in range(1,10):
        for k in range(10-t):
            for marks in combinations_with_replacement(range(1,t),k):
                G=[(i,i+1) for i in range(t)]+[(p,t+1+j) for j,p in enumerate(marks)]
                # Direct test of every edge subset of size four and below.
                def induced(S):
                    vs={v for e in S for v in e}
                    return len(vs)==2*len(S) and sum(x in vs and y in vs for x,y in G)==len(S)
                rho=max(r for r in range(1,5) if sum(induced(S) for S in combinations(G,r)))
                stats['words']+=1
                if rho>=4:
                    continue
                stats['eligible']+=1
                mates={p:[p-1]+[t+1+j for j,z in enumerate(marks) if z==p]+[p+1] for p in range(1,t)}
                diag=[edge(mates[p][-2],mates[p+1][1]) for p in range(1,t-1)]
                assert len(set(diag))==len(diag)
                for mask in product((False,True),repeat=max(t-1,0)):
                    sel={p for p in mates if mask[p-1]}
                    if any(p in marks or p+1 in sel for p in sel):
                        continue
                    stats['selections']+=1
                    arms=int(1 in sel)+int(t-1 in sel)
                    units=sum(not (set(e)&sel) for e in diag)
                    bound=3-arms+units+len(sel)
                    if bound>t+1+k:
                        assert bound==t+2+k
                        results.add((t,marks,tuple(sorted(sel))))
    assert results=={(1,(),()),(4,(),(2,)),(6,(3,),(2,4)),(7,(),(2,5))}
    print('word count',dict(stats))
    print('positive signatures',sorted(results))

def stairs(s,r):
    for pos in combinations(range(s+r-2),s-1):
        i=j=0;cuts=[(0,0)]
        for k in range(s+r-2):
            i+=int(k in pos)
            j+=int(k not in pos)
            cuts.append((i,j))
        yield cuts

def table(t,s,r,cuts):
    X,Y='12345'[:s],'abcde'[:r]
    cyc={4:'PQR'+X+'UT'+Y,6:'PQWZR'+X+'UVT'+Y,7:'PQWR'+X+'UVZT'+Y}[t]
    path={4:'PUQTR',6:'PUQVZTR',7:'PUQVWZRT'}[t]
    D={edge(a,b) for a,b in zip(path,path[1:])}
    if t==6:D.add(edge('V','W'))
    C={edge(X[i],Y[j]) for i,j in cuts}
    units={edge(*e) for e in (['PT','UR'] if t==4 else ['PV','UW','VR','TW'])}
    if s:
        units.update(edge(*e) for e in ['T'+X[0],'P'+X[-1],'R'+Y[0],'U'+Y[-1]])
    else:
        units.update([edge('P','R'),edge('U','T')])
    base=D|C
    allhigh=base|units
    A='R'+X+'U'; B='T'+Y+'P'
    def classify(x,y):
        j=cyc.index(x)
        candidates=[]
        for direction in (1,-1):
            z=cyc[(j+direction)%len(cyc)]
            if z==y:continue
            if edge(z,y) in base:
                candidates.append('')
            elif edge(z,y) in units:
                j2=cyc[(j+2*direction)%len(cyc)]
                if j2!=y and edge(j2,y) in base:
                    candidates.append(z+x)
        assert len(candidates)<=1
        return candidates[0] if candidates else None
    noninternal={};internal=0
    for x,y in combinations(cyc,2):
        e=edge(x,y)
        if e in allhigh:continue
        a,b=classify(x,y),classify(y,x)
        if a is None or b is None:continue
        if (x in A and y in B) or (x in B and y in A):
            internal+=1
        else:
            noninternal[e]=sorted(v for v in [a,b] if v)
    assert internal<=(s+r-int(s+r>=3) if s else 0)
    expected={}
    def add(f,*slots):expected[edge(*f)]=sorted(slots)
    if s:
        add('Q'+X[-1],'PQ')
        if t==4:
            add('Q'+Y[0],'RQ')
            add(X[0]+'U','R'+X[0],'TU')
            add('T'+Y[-1],'UT','P'+Y[-1])
        if t in (6,7):add('V'+Y[-1],'UV','P'+Y[-1])
        if t==6:
            add('QT','WQ')
            add('ZU','WZ')
            add('Z'+Y[0],'RZ')
            add(X[0]+'V','R'+X[0],'TV')
        if t==7:
            add('Z'+X[0],'TZ')
            add('W'+Y[0],'RW','T'+Y[0])
    else:
        add('QR','PQ')
        add('VT','UV','PT')
        if t==6:
            add('PZ','RZ')
            add('QT','WQ')
            add('ZU','WZ')
            add('UV','RU','TV')
        if t==7:
            add('UZ','TZ')
            add('PW','TP','RW')
    if t==7:
        add('QZ')
        add('RU','WR','VU')
    assert noninternal==expected,(t,s,r,cuts,noninternal,expected)
    return len(noninternal)

def check_all():
    profile_check()
    cases=outside=0
    for t in (4,6,7):
        if t!=4:
            outside+=table(t,0,0,[]);cases+=1
        for s,r in product(range(1,6),repeat=2):
            for cuts in stairs(s,r):
                outside+=table(t,s,r,cuts);cases+=1
    print('ordered incidence tables',cases,'external candidate rows',outside)
if __name__=='__main__':check_all()
