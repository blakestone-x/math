from itertools import combinations, product
from collections import Counter
def sub(s):
    return [frozenset(v) for k in range(len(s)+1) for v in combinations(s,k)]
def pair(x,y):return tuple(sorted((x,y)))
def pos(row,word,preserve):
    a=['PQAUVB','PQAUVBF','PQACUVB'][row]
    D=['PU','QU','QV','AB']+[[],['AF'],['BC']][row]
    r,s,l,m='QAVB'
    vacant=['PV','CP' if row==2 else 'AP','FU' if row==1 else 'BU']
    g,k=['x0'],['y0']
    cuts=set([(g[0],k[0])])
    for t in word:
        if t!='Y':g.append('x'+str(len(g)))
        if t!='X':k.append('y'+str(len(k)))
        cuts.add((g[-1],k[-1]))
    end=[(r,k[0]),(l,g[0]),(s,k[-1]),(m,g[-1])]
    if not preserve:
        g=list(dict.fromkeys([g[0],g[-1]]))
        k=list(dict.fromkeys([k[0],k[-1]]))
        cuts={(x,y) for x,y in cuts if x in g and y in k}
    H=[]
    for w in a:
        H.append(w)
        if w==r:H.extend(g)
        if w==l:H.extend(k)
    cond=[len(g)==1,len(k)==1,(g[0],k[-1]) in cuts,(g[-1],k[0]) in cuts]
    return a,D,vacant,g,k,cuts,end,H,tuple(cond)
def geom(p,U,W):
    a,D,vac,g,k,cut,end,H,cond=p
    starts=[c[0] for c in end]
    r,l,s,m=starts
    inner={pair(x,y) for x in [r]+g+[s] for y in [l]+k+[m]}
    order={w:H[i+1:]+H[:i] for i,w in enumerate(H)}
    hi={w:set() for w in H}
    mate={w:set() for w in H}
    for x,y in D:mate[x].add(y);mate[y].add(x)
    for x,y in D+list(U)+list(W)+list(cut):
        hi[x].add(y);hi[y].add(x)
    left={};right={};fl={}
    for t,R in order.items():
        left[t]=next(i for i,s in enumerate(R) if s in hi[t])
        right[t]=len(R)-1-next(i for i,s in enumerate(R[::-1]) if s in hi[t])
        assert right[t]-left[t]+1==len(hi[t])
        assert left[t]>=1 and right[t]+1<len(R)
        fl[t]={R[left[t]-1],R[right[t]+1]}
    potential={pair(u,w) for u in H for w in fl[u] if u in fl[w]}
    return potential-inner, potential&inner,order,hi,mate
def independent(prob,units,arms,junc,tag):
    a,D,vac,g,k,cut,end,H,cond=prob
    ext,_,order,hi,mate=geom(prob,units,arms)
    N={w:order[w][0] for w in H};P={w:order[w][-1] for w in H}
    miss={w for w,t in end if (w,t) not in arms}
    gap={w+N[w] for w in a if N[w] in a}
    seam={z for z in gap if mate[z[0]]&mate[z[1]]}
    blank=gap-seam
    assert len(blank)==2 and len(seam)==len(a)-4
    ctrl={z:mate[z[0]]&mate[z[1]] for z in seam}
    if units-{'PV'}:
        ctrl.update({z:set(next(iter(blank-{z}))) for z in blank})
    root={z:set(z) for z in junc}
    for w in a:root[w+'-']={w};root[w+'+']={w}
    for z,S in root.items():
        hi[z]=S
        for w in S:hi[w].add(z)
    tests={z:[] for z in hi}
    for w in a:
        block=[t for t in order[w] if t in hi[w]]
        bm=[i for i,t in enumerate(block) if t in mate[w]]
        row=block[:min(bm)]+[z for z in (P[w]+w,w+'-',w+'+',w+N[w]) if z in root]+block[max(bm)+1:]
        assert set(row)==hi[w]-mate[w]
        for i,z in enumerate(row):tests[z].append((w,set(row[:i]),set(row[i+1:])))
    def check(x,y):
        reasons=[]
        for z,t in ((x,y),(y,x)):
            for w,before,after in tests[z]:
                lo=before-hi[t];up=after-hi[t]
                if t==N[w]:lo={'always'}
                if t==P[w]:up={'always'}
                if lo and up:reasons.append((lo,up))
        return x,y,reasons
    def relax(z):
        if z in junc:return [ctrl.get(z,set(a))]
        w=z[0]
        if w in miss:return [set(a)]
        return [ctrl.get(x,set(a)) for x in gap-junc if w in x]
    band=set(H[H.index(g[-1])+1:H.index(k[0])]); assert not any(S & band and S - band for S in root.values())
    ee=[check(z,t) for z,t in combinations(root,2) if all(any(c&root[y] for c in relax(x)) for x,y in ((z,t),(t,z)))]
    if 'Q' not in miss:ee=[q for q in ee if 'UV' not in q[:2]]
    if vac[2] in units:ee=[q for q in ee if 'PQ' not in q[:2]]
    if vac[1][0]+'U' in junc:
        ee=[q for q in ee if 'PQ' not in q[:2] or vac[1][0]+'U' in q[:2]]
    he=[check(w,z) for w in H for z in root if w in (P[z[0]],N[z[-1] if z in junc else z[0]]) and (z not in ctrl or root[z]&mate[w] or hi[w]&ctrl[z])]
    hh=[check(x,y) for x,y in ext]
    if small:
        hh=[q for q in hh if q[:2]!=('P','V')]
        he=[q for q in he if q[1] not in seam]
        ee=[q for q in ee if not set(q[:2])&seam]
    cnfl=[]
    for w in a:
        if w not in 'QU' and len(mate[w])==2 and all(t not in hi[w] and mate[w]-hi[t] for t in (P[w],N[w])):
            cnfl.append({(P[w],w+'-'),(N[w],w+'-')})
    if len(units-{'PV'})==2 and blank<=junc:
        for z in junc&seam:
            for t in blank:
                if set(t)&set(z):
                    x=next(iter(set(t)-set(z)));y=next(iter(set(z)-set(t)))
                    if x in hi[y] or not all(x in hi[ct] for ct in ctrl[z]): continue
                    cnfl.append({(x,z),(y,t)})
    scores=Counter()
    rem=len(units)-(len(gap)-len(junc))-len(miss)
    assert rem>=0
    def keep(rows):
        return {(x,y) for x,y,rs in rows if x in active and y in active and not any(lo&active and up&active for lo,up in rs)}

    fixed=set(H)|junc|{'always'}
    alpha=vac[1][0]; beta=vac[2][0]
    for code in product(range(3),repeat=len(a)):
        active=fixed|{w+side for w,n in zip(a,code) for side in '-+'[:n]}
        pa=keep(hh);pb=keep(he);pc=keep(ee)
        pp=Counter(z for z,t in pb)
        mixed=sum(min(n,2) for n in pp.values())
        debited=set()
        for item in cnfl:
            if item<=pb and max(pp[w] for w,_ in item)<=2:
                assert not (item&debited)
                debited|=item;mixed-=1
        unused={(z,t) for z,t in pb-debited if pp[z]<=2}
        degree={z:set() for z in root if z in active}
        for z,t in pc:degree[z].add(t);degree[t].add(z)
        cap=0
        for z,nbr in degree.items():
            cap+=min(2,len(nbr))
            if len(nbr)==2:
                x,y=nbr
                both=root[x]&root[y]-root[z]
                if any(root[z]-mate[w] for w in both) or (z in {'Q-','Q+'} and {x[0],y[0]}=={'U','V'} and x not in junc and y not in junc) or (z in {'U-','U+'} and {x[0],y[0]}=={'P','Q'} and x not in junc and y not in junc):cap-=1
        isolated=cap//2
        if isolated==len(pc):
            for t,w in (('PQ','U'),('UV','Q')):
                if t in degree and {w+'-',w+'+'}<=degree[t] and w+'-' in degree[w+'+']:
                    isolated-=1;break
        if not units and blank<=junc and {pair(*e) for e in vac[1:]}<=pa and sum(z not in seam and t not in seam for z,t in pc)<isolated:
            isolated-=1
        def both(w,x,y):return any({(x,w+t),(y,w+t)}<=unused for t in ('-','+'))
        if {'UV','PQ'}<=junc and ('P','V') in pa and (both('Q','P',g[0]) or both('U','V',alpha)):mixed-=1
        tau=int(not small and not miss and len(g)==len(k)==1)
        n0=len(active)-1+rem
        score=len(pa)+mixed+isolated+rem+int(bool(rem and miss))+tau+len(miss)-(len(a)+len(junc)+sum(code)+1)
        if len(g)==len(k)==1:score-=max(0,19-(n0+1))
        pre=score
        if tau and unused&{(g[0],'AC'),(k[0],'UV'),(k[0],'BF')}:score-=1
        if tag==1 and units=={'FU'} and junc=={'FP','PQ','UV','BF'} and tau and code==(0,1,2,1,0,0,1):
            print('special',pre,score,sorted(z for w,z in pb if w=='y0'),('y0','UV') in unused)
        scores[score]+=1
        if score<0:continue
        def cross(x,y):return any(w==y and z in junc and x in z for w,z in unused)
        left='PQ' not in junc and not (cross('P','Q') or cross('Q','P') or both('Q','P',g[0]) or (vac[2] not in units and both('P','Q',beta)))
        right='UV' not in junc and not (cross('U','V') or cross('V','U') or both('U','V',alpha) or ('Q' in miss and both('V','U',k[0])))
        if left or right:
            assert left and not right and tag==rem==0 and miss=={'Q'} and len(units)==2 and ('P','V') in pa
            assert any(('Q','P'+t) in unused for t in '-+') and any(('P','Q'+t) in unused for t in '-+')
            rows.add((len(g),len(k),int(len(g)==len(k)==2 and cond[2])+2*int(len(g)==len(k)==2 and cond[3]),code))
    return scores

for small in (True,False):
    rows=set()
    counts=Counter();worst={}
    for row in [0,1,2]:
        for word in [(),('X',),('Y',),('B',),('X','Y'),('Y','X')]:
            prob=pos(row,word,False)
            a,D,vac,g,k,cut,end,H,cond=prob
            gap={x+y for x,y in zip(H,H[1:]+H[:1]) if x in a and y in a}
            for u in sub(vac[1:]):
                for arm in sub(end):
                    for js in sub(gap):
                        if len(u)<4-len(arm)+len(gap)-len(js):continue
                        if small and not(len(u)==2 and len(arm)==4 and len(js)==len(gap)-1 and not {'UV','PQ'}<=js):continue
                        sc=independent(prob,u,arm,js,row)
                        key=row,len(u),4-len(arm)
                        counts[key]+=sum(sc.values())
                        worst[key]=max(worst.get(key,-100),max(sc))
    print('small',small,'total',sum(counts.values()),'midpoints',len(rows),flush=True)
    for key in sorted(counts):print(*key,counts[key],worst[key])
    for item in sorted(rows):print(*item)
