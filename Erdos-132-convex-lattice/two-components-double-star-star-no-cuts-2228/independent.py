"""Independent mask reconstruction for 2228v3. Python 3.8+."""
from itertools import combinations as C, product
from collections import defaultdict,Counter
from fractions import Fraction as F
from math import prod
for u,v,k in ((236,971,117),(95,995,111)):
    assert u*u+v*v<10**6
    assert F(1,2)+(1+F(u,2000))/(F(1732,1000)*F(v,1000))<F(k,100)
assert F(10,21)*(2+F(10,21))>F(117,100)
assert F(5,11)*(2+F(5,11))>F(111,100)
assert F(22,27)<2*F(1732,1000)*F(236,1000)
assert F(22,27)-F(54,110)<2*F(1732,1000)*F(95,1000)
assert F(1,1)/((2+F(1732,1000))*F(1732,1000))<F(155,1000)
assert F(14,10)*F(1732,1000)>F(22,10)
assert F(6,5)**2 < F(56,100)*F(161,100)**2
assert 161**2<10000+16100
rows=[]
counts=Counter()
visits=Counter()
for H,diam,L,R in [('PQAUVB','PU QU QV AB','A','B'),('PQACUVB','PU QU QV AB BC','C','B'),('PQAUVBF','PU QU QV AB AF','A','F')]:
 a=len(H)
 prev=dict(zip(H,H[-1]+H));nxt=dict(zip(H,H[1:]+H[:1]))
 assert nxt['V']=='B' and prev['P']==R and nxt[L]=='U'
 jump=[('QA','VB','QB','VA'),(L+'U',R+'P',L+'P',R+'U')]
 D=defaultdict(set)
 for x,y in diam.split():D[x].add(y);D[y].add(x)
 rim=[x+nxt[x] for x in H]
 seam={j:next(iter(D[j[0]] & D[j[1]])) for j in rim if D[j[0]]&D[j[1]]}
 pairs=['QB','VA',L+'P',R+'U']
 codes=list(product(range(3),repeat=a));S=[x+str(u) for x in H for u in range(2)]
 avail={x:(1<<len(codes))-1 for x in list(H)+rim}
 for i,x in enumerate(H):
    for k in range(2):avail[x+str(k)]=sum(1<<t for t,c in enumerate(codes) if c[i]>k)
 for e in range(1,5):
  for legs in C(pairs,e):
   for q in range(e):
    for missing in C(rim,q):
     js=[x for x in rim if x not in missing]
     r=e-q-1
     opp={k:{x} for k,x in seam.items()}
     both=[]; skew=False
     for k,l,u,v in jump:
        m=(u in legs)+(v in legs)
        if m:opp[k]=set(l);opp[l]=set(k)
        if k in js and l in js:
            if m==1:skew=True
            if m==2:both.append((k,l))
     E={x:set(x) for x in js}
     for x in S:E[x]={x[0]}
     hi={x:set(D[x]) for x in H}
     for x,y in legs:
        hi[x].add(y);hi[y].add(x)
     pl={x:({w for z in hi[x] for w in (nxt[z],prev[z])}-hi[x]-{x}) for x in H}
     for x,s in E.items():
        hi[x]=s
        for z in s: hi[z].add(x)
     inside=defaultdict(list)
     for x in H:
        order=[z for z in hi[x]-D[x] if len(z)==1 and nxt[z] in D[x]]
        order+= [z for z in [prev[x]+x,x+'0',x+'1',x+nxt[x]] if z in hi[x]]
        order+= [z for z in hi[x]-D[x] if len(z)==1 and prev[z] in D[x]]
        assert len(order)==len(hi[x]-D[x])
        for j,z in enumerate(order):inside[z].append((x,order[:j],order[j+1:]))
     def allowed(x,y):
        m=avail[x]&avail[y]
        for u,v in ((x,y),(y,x)):
            for root,left,right in inside[u]:
                A=B=0
                for z in left:
                    if z not in hi[v]:A |= avail[z]
                for z in right:
                    if z not in hi[v]:B |= avail[z]
                if prev[root]==v:m&=~A
                elif nxt[root]==v:m&=~B
                else:m&=~(A&B)
        return m
     def ctrl(x,y):
        return x not in opp or opp[x]&hi[y]
     def permit(x,y):
        if x in js:
            if x in ('PQ','UV'):
                c,terminal=('U',L+'U') if x=='PQ' else ('Q','QA')
                if set(H)&hi[c]-D[c] or (terminal in js and terminal!=y):return False
            return ctrl(x,y)
        return any(z in missing and ctrl(z,y) for z in (prev[x[0]]+x[0],x[0]+nxt[x[0]]))
     aa={(x,y):allowed(x,y) for x,y in C(H,2) if x in pl[y] and y in pl[x]}
     mix={(y,x):allowed(y,x) for x in E for y in H if y in {prev[z] for z in E[x]}|{nxt[z] for z in E[x]} and y not in E[x] and (E[x]&D[y] or ctrl(x,y))}
     isolation={(x,y):allowed(x,y) for x,y in C(E,2) if permit(x,y) and permit(y,x)}
     pairloss=[]
     for x in H:
        if len(D[x])==2 and x not in 'UQ':
            y,z=prev[x],nxt[x]
            if (D[x]-hi[y]) and (D[x]-hi[z]):pairloss.append(((y,x+'0'),(z,x+'0')))
     for j,c in seam.items():
        for x,y in (j,j[::-1]):
            for k in sum((list(v) for v in both),[]):
                if x in k:
                    z=next(iter(set(k)-{x}))
                    if z in hi[c]-D[c] and y not in hi[z]:pairloss.append(((z,j),(y,k)))
     for selected in [False,True]:
        options=[(x,y) for x in range(r+2) for y in range(r+2-x) if x+y and selected==bool(x and 'PQ' in js or y and 'UV' in js)]
        if not options:continue
        counts[a,e,a-q,selected]+=len(codes)
        def check(A):
            return [(k,m) for k,m in A.items() if m and not((selected or skew) and set(k)&set(seam)) and not(selected and any(set(k)==set(p) for p in both))]
        AA=list(aa.items());BB=check(mix);CC=check(isolation)
        for t,c in enumerate(codes):
            bit=1<<t
            X={k for k,m in AA if m&bit};Y={k for k,m in BB if m&bit};Z={k for k,m in CC if m&bit}
            dy=Counter(k[0] for k in Y)
            free={(x,y) for x,y in Y if dy[x]<=2}
            bound=len(X-{('P','V')})+sum(min(2,k) for k in dy.values())
            taken=set()
            for i,j in pairloss:
                if {i,j}<=free:
                    assert not taken&{i,j}
                    bound-=1;taken.update((i,j))
            free-=taken
            nbr=defaultdict(set)
            for x,y in Z:nbr[x].add(y);nbr[y].add(x)
            cost=0
            for x,s in nbr.items():
                val=min(2,len(s))
                if len(s)==2:
                    u,v=s
                    if any(E[x]-D[w] for w in (E[u]&E[v])-E[x]):val=1
                    if x in S and ((x[0]=='Q' and s<=set(S) and {u[0],v[0]}=={'U','V'}) or (x[0]=='U' and s<=set(S) and {u[0],v[0]}=={'Q','P'})):val=1
                cost+=val
            ec=cost//2
            if ec==len(Z) and any(w+'0' in nbr[z] and w+'1' in nbr[z] and w+'1' in nbr[w+'0'] for z,w in [('PQ','U'),('UV','Q')]):
                ec-=1
            z=sum(c[i]==0 and prev[x]+x in missing and x+nxt[x] in missing for i,x in enumerate(H))
            score=bound+ec+(1+z)*r-max(18-r,2*a-q+sum(c))+1
            if score<-2:continue
            def penalty(x,y,w,lim):
                return any((y,t) in free and x in E[t] and (t in js or (all(z not in hi[w] for z in lim) and (w,t) in free)) for t in E)
            for k,l in options:
                adj=0
                for load,x,y,arm,bnd,arm2,bnd2,seq in ((k,'P','Q',R,'QU','A','UP','PQ'),(l,'V','U','B','QU',L,'QV','UV')):
                    if not load:continue
                    if load>=2:adj+=3-2*load;continue
                    if seq in js:adj-=1;continue
                    q1=penalty(x,y,arm,bnd)
                    q2=penalty(y,x,arm2,bnd2)
                    direct=any(g==y and x in E[t1] for g,t1 in free)
                    adv=k+l>1 or ('P','V') in X
                    adj+=max(-q1,adv-direct)-q2
                n=score+adj
                visits[n]+=1
                if n>0:
                    assert n==1 and a==6 and e==4 and len(js)==5 and len(Z)==ec==2 and not taken
                    assert {frozenset(p) for p in Z}=={frozenset(p) for p in both}
                    last=[{('Q','AU'),('U','QA')},{('Q','A0'),('U','A0')},{('P','VB'),('V','BP')}]
                    typ=next(i+1 for i,p in enumerate(last) if p<=free)
                    rows.append((legs,tuple(x[0] for x in js),c,(k,l),typ))
assert len(rows)==50 and sum(counts.values())==1599426
print('classes, masks:',len(counts),sum(counts.values()))
print('scores, post prefilter:',sorted(visits.items()))
print('exceptional witnesses:',sorted(Counter(r[-1] for r in rows).items()))
from hashlib import sha256
print('sorted exception SHA:',sha256((''.join(sorted(' '.join(map(str,row))+'\n' for row in rows))).encode()).hexdigest())
