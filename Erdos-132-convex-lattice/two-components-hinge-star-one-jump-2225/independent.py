"""Direct alternate compression/charging checks for the 2225 referee.
No imported project routines. Distinct singleton symbols. No lookup by global bit index.
"""
from itertools import product,combinations
from collections import Counter,defaultdict
def sub(words):
    return (set(z) for i in range(len(words)+1) for z in combinations(words,i))
def p(x,y):return ''.join(sorted((x,y))) if len(x)==len(y)==1 else tuple(sorted((x,y)))
def ring(H,x,t):return H[(H.index(x)+t)%len(H)]
def setup(s,word):
    A=('PQAUVB','PQAUVBF','PQACUVB')[s]
    M=['PU','QU','QV','AB']+[[],['AF'],['BC']][s]
    L,R=('A','F') if s==1 else ('C','B') if s==2 else ('A','B')
    X='0';Y='a';Z=set([X+Y])
    for w in word:
        if w in 'RS':X+=str(len(X))
        if w in 'TS':Y+=chr(ord('a')+len(Y))
        Z.add(X[-1]+Y[-1])
    H=A.replace('Q','Q'+X).replace('V','V'+Y)
    J=[x+ring(H,x,1) for x in A if ring(H,x,1) in A]
    U=['PV',L+'P',R+'U'];Ar=['Q'+Y[0],'V'+X[0],'A'+Y[-1],'B'+X[-1]]
    return A,H,M,X,Y,Z,J,U,Ar,L,R
def hdata(geom,hu):
    A,H,M,X,Y,Z,J,U,Ar,L,R=geom
    arcs={w:set() for w in H}
    for x,y in list(hu)+M+list(Z):
        arcs[x].add(y);arcs[y].add(x)
    fh={w:{z for x in arcs[w] for z in [ring(H,x,t) for t in (-1,1)] if z not in arcs[w]} for w in H}
    assert all(len(fs)==2 for fs in fh.values())
    external=set();internal=set()
    for w,z in combinations(H,2):
        if w in fh[z] and z in fh[w]:
            (internal if (w in 'Q'+X+'A' and z in 'V'+Y+'B') else external).add(p(w,z))
    return external,internal,arcs
n=0
for s in range(3):
    for k in range(5):
        for word in product('RST',repeat=k):
            geom=setup(s,word)
            A,H,M,X,Y,Z,J,U,Ar,L,R=geom
            keep=set(A+X[0]+X[-1]+Y[0]+Y[-1])
            g2=(A,''.join(w for w in H if w in keep),M,X,Y,{link for link in Z if set(link)<=keep},J,U,Ar,L,R)
            for hu in sub(U+Ar):
                ext,inside,arcs=hdata(geom,hu)
                short,_,_=hdata(g2,hu)
                assert ext<=short
                f=len(set(Ar)-hu)
                assert len(inside-{p(x,y) for x,y in Ar})<=len(X+Y)-1+int(k==0 and not f)
                n+=1
print('full and compressed raw H tests',n,flush=True)
totals=Counter()
def calc(s,geom,ue,junc):
    A,H,M,X,Y,Z,J,U,Ar,L,R=geom
    aft=lambda w:ring(H,w,1)
    bef=lambda w:ring(H,w,-1)
    empty=set(Ar)-ue
    f=len(empty)
    gap=len(ue&set(U))-len(set(J)-junc)-f
    if gap<0:return
    cu=len(X+Y)==2
    leg=cu and not f
    ext,_,hi=hdata(geom,ue)
    mate={w:{(u if v==w else v) for u,v in M if w in (u,v)} for w in H}
    E=[w+z for w in A for z in '12']+list(junc)
    owner={z:set(z)&set(A) for z in E}
    for z,Os in owner.items():
        hi[z]=Os
        for w in Os:hi[w].add(z)
    ords={}
    for w in A:
        ne=[bef(w)+w,w+'1',w+'2',w+aft(w)]
        low=[z for z in ne if z in E]
        for z in hi[w]-mate[w]-set(E):
            if aft(z) in mate[w]:low.insert(0,z)
            else:
                assert bef(z) in mate[w]
                low.append(z)
        ords[w]=low
    ctrl={z:mate[z[0]]&mate[z[1]] for z in J}
    if set(U[1:])&ue:
        ctrl[L+'U']={R,'P'};ctrl[R+'P']={L,'U'}
    def control(z,T):
        return not ctrl[z] or bool(ctrl[z]&hi[T])
    def good(z,T):
        if z in junc:
            if z=='PQ' and U[2] in ue:return False
            if z=='UV' and Ar[0] in ue:return False
            return control(z,T)
        return any(z[0]==q for q,r in empty) or any(control(w,T) for w in set(J)-junc if z[0] in w)
    edges=[]
    for x,y in combinations(H,2):
        if p(x,y) in ext:edges.append((x,y))
    for z in E:
        for w in (bef(z[0]),aft(z[-1] if z in junc else z[0])):
            if z in junc and not mate[w]&owner[z] and not control(z,w):continue
            edges.append((z,w))
    for x,y in combinations(E,2):
        if good(x,y) and good(y,x):edges.append((x,y))
    ids={w:j for j,w in enumerate(A)}
    def testpair(x,y):
        deps=set([x,y])
        seq=[]
        for u,W in [(x,y),(y,x)]:
            for w,Q in ords.items():
                if u in Q:
                    ij=Q.index(u)
                    left=set(Q[:ij])-hi[W]
                    right=set(Q[ij+1:])-hi[W]
                    if W==bef(w):right={W}
                    if W==aft(w):left={W}
                    seq.append((left,right));deps|=(left|right)
        relevant=[z for z in deps if z not in H and z not in junc]
        sites={z[0] for z in relevant}
        li=list(sites)
        mask=0
        for code in product(range(3),repeat=len(li)):
            present=set(H)|junc|{z for z in relevant if int(z[1])<=code[li.index(z[0])]}
            if not {x,y}<=present or any(lo&present and up&present for lo,up in seq):continue
            k=all_bits
            for key,b in zip(li,code):k &= digit[key,b]
            mask |= k
        return mask
    valid={p(x,y):testpair(x,y) for x,y in edges}
    if leg:
        valid.update({'BQ':all_bits,'AV':all_bits})
    valid={w:m for w,m in valid.items() if m}
    unmatched=[w for w in A if not hi[w]-set(A)-{w+'1',w+'2'}] if gap else []
    assert not unmatched or gap==1
    minimum=max(0,19-len(A)-len(junc)-gap-2) if cu else 0
    offset=gap+f-1-int(leg)-len(A)-len(junc)
    histogram=Counter()
    for j,mask in sizes.items():histogram[offset-max(j,minimum)]|=mask
    for bits in list(valid.values())+[digit[w,0] for w in unmatched]:
        hist=Counter()
        for t,mask in histogram.items():
            hist[t]|=mask&~bits
            hist[t+1]|=mask&bits
        histogram=hist
    totals['codes',s]+=len(opt)
    for gain,mask in histogram.items():
        if gain<=0:continue
        while mask:
            bit=mask&-mask
            mask-=bit
            totals['positive',s]+=1
            totals['max',s]=max(gain,totals['max',s])
            bucket={w for w,m in valid.items() if m&bit}
            survive(s,bucket,gain,A,H,X,Y,leg,Ar,owner,ue,junc,hi,mate,L,R)
def survive(s,inc,gain,A,H,X,Y,leg,Ar,owner,ue,junc,hi,mate,L,R):
    pred=lambda w:ring(H,w,-1)
    succ=lambda w:ring(H,w,1)
    E=[w+t for w in A for t in ('1','2',succ(w)) if w+t in owner]
    bans=[]
    def skip(*args):
        b={p(x,y) for x,y in args}
        if b<=inc:bans.append(b)
    adj=defaultdict(list)
    EE=[]
    for x,y in inc:
        adj[x].append(y);adj[y].append(x)
        if x in owner and y in owner:EE.append((x,y))
    for x,targets in adj.items():
        for triple in combinations(targets,3):
            pool=set().union(*(mate[q] for q in triple if q in mate))
            if not any(q in owner and owner[q]<=pool for q in triple):
                skip(*[(x,q) for q in triple])
        if x in owner:
            for t,u in combinations([q for q in targets if q in owner],2):
                if any(owner[x]-mate[r] for r in (owner[t]&owner[u])-owner[x]):
                    skip((x,t),(x,u))
    for (x,y),(u,v) in combinations(EE,2):
        if len({x,y,u,v})!=4:continue
        interval=E[min(E.index(x),E.index(y)):max(E.index(x),E.index(y))]
        if (u in interval)==(v in interval):skip((x,y),(u,v))
    for w in A:
        if len(mate[w])!=2:continue
        m1,m2=mate[w]
        ss=pred(w),succ(w)
        if all(t not in hi[w] and all(t not in mate[m] for m in (m1,m2)) and not {m1,m2}<=hi[t] for t in ss):
            skip((ss[0],w+'1'),(ss[1],w+'1'))
    if {L+'P',R+'U'}<=ue and {L+'U',R+'P'}<=junc:
        skip((R,'PQ'),('Q',R+'P'))
        if s==1:skip(('P','BF'),('B','FP'))
        if s==2:skip(('U','AC'),('A','CU'))
    if leg:
        for x,y in [('UV',Y[0]),('AC',X[0]),('BF',Y[0])]:skip('QB','VA',(x,y))
    if 'PV' not in ue and {'PQ','UV'}<=junc:
        for t in '12':
            skip(('Q'+t,'P'),('Q'+t,X[0]));skip(('U'+t,'V'),('U'+t,L))
    def remains():
        if not bans:return True
        pool=set().union(*bans)
        if len(pool)<gain:return True
        if len(bans)<gain:return True
        return any(all(not b.isdisjoint(choice) for b in bans) for choice in combinations(pool,gain-1))
    if not remains():return
    totals['link',s]+=1
    if s!=1 and {'BU','PV',*Ar[:2]}<=ue:
        for t in '12':
            basic=[('U',X[0]),('UV',Y[0]),('B','PQ'),('P','Q'+t),('Q'+t,X[0])]
            skip(*basic,('Q','BP'))
            if L+'P' in ue:
                for v in '12':skip(*basic,('V','U'+v),(L,'U'+v))
    if not remains():return
    totals['mix',s]+=1
    if s!=1 and 'BU' in ue and L+'P' not in ue and {L+'U','BP'}<=junc:
        skip((L,'P'),('B','PQ'),('Q','BP'))
    assert not remains(),(s,inc,gain,bans,ue)
for s in range(3):
    A=setup(s,'')[0]
    digit=Counter();sizes=Counter()
    opt=list(product(range(3),repeat=len(A)))
    for j,code in enumerate(opt):
        sizes[sum(code)]|=1<<j
        for w,k in zip(A,code):digit[w,k]|=1<<j
    all_bits=(1<<len(opt))-1
    for word in ('','T','R','TR','RT','S'):
        geom=setup(s,word)
        A,H,M,X,Y,Z,J,U,Ar,L,R=geom
        for ue in sub(U+Ar):
            for junc in sub(J):
                calc(s,geom,ue,junc)
    print('direct alternate: codes positive max linked mixed, row',s,*(totals[key,s] for key in ('codes','positive','max','link','mix')),flush=True)
