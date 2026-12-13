"""Independent 2276 diagnostics. No imports from the primary checkers.
Enumerate cut strips by widths; bit-sliced tally of all single patterns.
The path test assembles independent feasible label sets per component.
"""
from itertools import combinations, product
from functools import lru_cache
from collections import Counter
from fractions import Fraction as F

if not __debug__:
    raise RuntimeError('Enable assertions.')


A='1356247'
D={'12','23','34','45','67'}
M={'14','25','46','57'}
O={'47','56'}
S={'13','24','35'}


def subs(items):
    for n in range(len(items)+1):
        yield from map(set,combinations(sorted(items),n))


def links(graph,v):
    return {x if y==v else y for x,y in graph if v==x or v==y}


def pair(x,y):
    return ''.join(sorted((x,y)))


@lru_cache(None)
def monotone(nx,ny,bridges):
    if min(nx,ny)<=bridges or bridges<0: return ()
    if nx==ny==1: return (((0,0),),)
    out=[]
    for dx,dy in ((1,0),(0,1),(1,1)):
        for row in monotone(nx-dx,ny-dy,bridges-dx*dy):
            out.append(row+((nx-1,ny-1),))
    return tuple(out)


def splits(n,k):
    for cut in combinations(range(1,n),k-1):
        seq=(0,*cut,n)
        yield tuple(y-x for x,y in zip(seq,seq[1:]))


def slice_counts(cols,membership):
    bits=[]
    for c in cols:
        c &= membership
        idx=0
        while c:
            if idx==len(bits):
                bits.append(c)
                break
            bits[idx],c=bits[idx]^c,bits[idx]&c
            idx+=1
    ans={0:membership}
    for idx,v in enumerate(bits):
        nxt={}
        for t,c in ans.items():
            if c & v: nxt[t+2**idx]=c&v
            if c & ~v: nxt[t]=c&~v
        ans=nxt
    return ans


size=3**len(A)
full=2**size-1
singles={}
for j,v in enumerate(A):
    length=3**j
    period=full//(2**(3*length)-1)
    singles['s'+v]=period*(2**length)*(2**(2*length)-1)
    singles['t'+v]=period*(2**(2*length))*(2**length-1)
sized=slice_counts(singles.values(),full)
big=0
for v in A:
    big|=singles['t'+v]
valid=[sized[j] | (big & sum(z for k,z in sized.items() if k<j)) for j in range(13)]


def tally(q,dims,cells,marks,ordinary,lost,unsupported):
    available=valid[12-sum(dims)-len(ordinary)-unsupported]
    mate={w:links(D,w) for w in A}
    edges=list(D|marks)
    branches={w:[] for w in A}
    arms=[]
    for j,table in enumerate(cells):
        r,s,l,v=['6271','5647'][j]
        x=branches[r]=['xy'[j]+str(k) for k in range(dims[2*j])]
        y=branches[l]=['uv'[j]+str(k) for k in range(dims[2*j+1])]
        edges.extend((x[a],y[b]) for a,b in table)
        arms.extend([(r,y[0]),(s,y[-1]),(l,x[0]),(v,x[-1])])
    free=set()
    if lost>=0:
        free.add(arms.pop(lost)[0])
    edges.extend(arms)
    cycle=[x for w in A for x in [w,*branches[w]]]
    P={v:cycle[k-1] for k,v in enumerate(cycle)}
    N={v:k for k,v in P.items()}
    root={z:{z[-1]} for z in singles}
    root.update({'j'+z:set(z) for z in ordinary})
    hi={z:set() for z in [*cycle,*root]}
    for z,r in root.items():
        for w in r:
            edges.append((z,w))
    for x,y in edges:
        hi[x].add(y)
        hi[y].add(x)
    exists={z:full for z in hi}
    exists.update(singles)
    cost=[full]*(2*unsupported)
    rows={}
    for w in A:
        openers=[t for t in hi[w]&P.keys() if t not in mate[w] and N[t] in mate[w]]
        closers=[t for t in hi[w]&P.keys() if t not in mate[w] and P[t] in mate[w]]
        assert all(P[w] in mate[t] if t in mate else
                   P[w] not in mate and P[w] in hi[t] for t in openers)
        assert all(N[w] in mate[t] if t in mate else
                   N[w] not in mate and N[w] in hi[t] for t in closers)
        order=['j'+P[w]+w,'s'+w,'t'+w,'j'+w+N[w]]
        row=openers+[t for t in order if t in root]+closers
        assert len(row)==len(hi[w]-mate[w]) and set(row)==hi[w]-mate[w]
        rows[w]=row
        if unsupported:
            no=full
            for y in hi[w]-mate.keys():
                no &= ~exists[y]
            cost.append(no)

    def admit(x,y):
        ok=exists[x]&exists[y]&available
        for z,w in ((x,y),(y,x)):
            for c in hi[z]&mate.keys():
                if z in mate[c]:
                    continue
                earlier=later=0
                passed=False
                for t in rows[c]:
                    if t==z:
                        passed=True
                    elif t not in hi[w]:
                        if passed:
                            later|=exists[t]
                        else:
                            earlier|=exists[t]
                assert passed
                if w==P[c]:
                    ok&=~earlier
                elif w==N[c]:
                    ok&=~later
                else:
                    ok&=~(earlier&later)
                if not ok: return
        cost.append(ok)

    def faces(x,y):
        return x not in hi[y] and (P[x] in hi[y] or N[x] in hi[y])

    for w,z in combinations(cycle,2):
        if faces(w,z) and faces(z,w): admit(w,z)
    control={'13':{'2'},'24':{'3'},'35':{'4'}}
    if q==1:
        assert marks & {'46','57'}
        control.update({'56':{'4','7'},'47':{'5','6'}})
    for w,z in product(cycle,root):
        if not faces(w,z): continue
        if z[0]=='j' and not root[z] & mate.get(w,set()) and not control[z[1:]] & hi[w]:
            continue
        admit(w,z)
    limits={}
    for z in root:
        if z[0]=='j':
            limits[z]=control[z[1:]]
        elif z[1] in free:
            limits[z]=set(A)
        else:
            limits[z]=set().union(*(trial for g,trial in control.items()
                                   if g not in ordinary and z[1] in g))
    for w,z in combinations(root,2):
        if limits[w]&root[z] and limits[z]&root[w]:
            admit(w,z)
    classes=slice_counts(cost,available)
    assert sum(classes.values())==available
    failures=[]
    for score,alive in classes.items():
        if score<20: continue
        while alive:
            unit=alive&-alive
            alive-=unit
            index=unit.bit_length()-1
            pattern=''.join(str((index//3**j)%3) for j in range(7))
            assert q==1 and sum(dims)==2 and not free and unsupported==0 and ordinary==O
            assert hi['u0'] & mate.keys()==set('26')
            assert tuple('562473') in [tuple((A+A)[k:k+7].replace('1','')) for k in range(7)]
            assert {'45','67','23'}<=D and {'46','57'}<=marks
            failures.append((pattern,sorted(marks),score))
    return available.bit_count(),failures


def no_seam():
    terminal=[]
    for q in (1,2):
        rows=codes=0
        for c in range(2*q,13):
            for dims in splits(c,2*q):
                for bridge in (0,1):
                    tables=[monotone(dims[2*j],dims[2*j+1],bridge if not j else 0)
                            for j in range(q)]
                    for marks in subs(M if q==1 else {'14','25'}):
                        for ordinary in subs(O if q==1 else set()):
                            slack=len(marks)+len(ordinary)+3*q-8-bridge
                            if slack<0: continue
                            assert slack<=1 and (q==1 or slack==bridge==0)
                            for i in range(min(slack,12-c-len(ordinary))+1):
                                for drop in range(-1,4*q*(slack-i)):
                                    for cells in product(*tables):
                                        n,f=tally(q,dims,cells,marks,ordinary,drop,i)
                                        rows+=1
                                        codes+=n
                                        terminal+=f
        print('occupied jumps',q,'rows',rows,'single codes',codes,flush=True)
        assert (rows,codes)==((7669,277477),(4097,84551))[q-1]
    print('excluded by 562473',sorted(terminal))
    assert sorted(terminal)==[('1211111',sorted({w,'46','57'}),20) for w in ['14','25']]


no_seam()


def intervals():
    # Rational lower Taylor polynomial to degree fourteen.
    def coslow(z):
        c=term=F(1)
        for i in range(1,8):
            term*=-z*z/(2*i*(2*i-1))
            c+=term
        return c
    for q,z,w,x,y,h in [(1,1114,130,32127,66080,45635),
                        (2,1089,102,28686,58645,0)]:
        a,b=F(z,1000),F(w,1000)
        u,v,t=[F(j,100000) for j in [x,y,h]]
        assert coslow(u)>(a+1)/(2*a) and coslow(v)>(3-a*a)/(2*a)
        if q==1: assert coslow(t)>1/a
        assert 8*u*u>(F(3141593,1000000)-2*q*v-2*(2-q)*t)**2
        assert (a*a-1-b*b)**2<3*b*b
        assert (a-1)**2*16**2<3*a*a
        assert 7*b<1 and a+3*b<F(1732,1000)
        if q==2: assert 9*b<1
    D0=F(1114,1000)
    m0=F(13,100)
    assert D0/(D0-1)*(1-D0*(D0-1)/4)>9
    assert 4*D0*(D0-1)<F(714,1000)**2
    assert (1-m0*m0)/D0**2>F(79,100)
    assert (1-m0*m0)/D0>F(88,100)
    p0=D0*D0-1
    r=F(1,2)
    for step in [F(78,100),F(89,100)]:
        s=(1/(2*r)+p0)/2
        assert s*s+step*step<1
        r=step
    assert 4-(1/(2*r))**2>(1+2*s)**2
    assert 121*m0*m0<3
    print('angle, cap and terminal numerical thresholds passed')


def admits(labels,bounds):
    # Decide separately which subsets can be fitted to one path.
    # Then combine whole paths with disjoint label sets. Blanks
    # have no constraints and can be placed anywhere.
    labels=tuple(sorted(labels))
    count=len(labels)
    lengths={(min(y,x),max(y,x)):t for x,y,t in bounds}
    requirements=[[lengths.get((min(x,y),max(x,y)),1) for y in labels] for x in labels]
    def pack(n,domain):
        if not domain: return True
        v=min(domain,key=lambda i: (len(domain[i]),-sum(requirements[i])))
        for p in domain[v]:
            rest={x:[q for q in cells if abs(q-p)>=requirements[v][x]]
                  for x,cells in domain.items() if x!=v}
            if all(rest.values()) and pack(n,rest):
                return True
        return False
    @lru_cache(None)
    def one_path(n,mask):
        indices=[v for v in range(count) if mask>>v&1]
        if any(requirements[x][y]>=n for x,y in combinations(indices,2)):
            return False
        if all(requirements[x][y]<=1 for x,y in combinations(indices,2)):
            return True
        return pack(n,{v:range(n) for v in indices})
    @lru_cache(None)
    def entire(parts,mask):
        if not parts: return not mask
        n=parts[0]
        if len(parts)==1:
            return mask.bit_count()<=n and one_path(n,mask)
        sub=mask
        while True:
            if (sub.bit_count()<=n and (mask^sub).bit_count()<=sum(parts[1:])
                    and one_path(n,sub) and entire(parts[1:],mask^sub)):
                return True
            if not sub: return False
            sub=(sub-1)&mask
    return lambda parts:entire(parts,(1<<count)-1)


def experiment(seams,ordinary):
    cnt=won=0
    for attached in subs(A):
        alpha=7-len(attached)
        if alpha>2 or not seams<=attached or ('4' not in seams and '4' in attached):
            continue
        for c in range(2,11-len(attached)-len(ordinary)):
            for n,m in splits(c,2):
                left=['x'+str(j) for j in range(n)]
                right=['y'+str(j) for j in range(m)]
                for cells in monotone(n,m,0):
                    labels=attached|ordinary|set(left+right)
                    spans=[(x,y,7 if x+y in D else 6) for x,y in D|M]
                    spans.extend((left[j],right[k],8) for j,k in cells)
                    spans.extend([(left[0],'7',7),(left[-1],'1',7),
                                  (right[0],'6',7),(right[-1],'2',7)])
                    spans.extend((w,z,7) for w in ordinary for z in w)
                    feasible=admits(labels,spans)
                    for k in range(1,4-alpha):
                        for partition in splits(10,k):
                            if tuple(sorted(partition))!=partition: continue
                            cnt+=1
                            if feasible(partition):
                                won+=1
                                assert seams==set('24') and len(ordinary)==1
                                assert k==3 and alpha==0 and c==2
    return cnt,won


def occupied():
    # Index 1838 readings by their three disjoint diameter pairs;
    # choose the first letter and orientation.
    forbidden=set()
    for triple in combinations(sorted(D),3):
        letters=set().union(*triple)
        if len(letters)!=6: continue
        seq=''.join(z for z in A if z in letters)
        for shift,t in product(range(6),[1,-1]):
            code=''.join(seq[(shift+t*j)%6] for j in range(6))
            b,p,k,f,q,o=code
            assert {pair(b,f),pair(p,q),pair(k,o)}==set(triple)
            req=frozenset({pair(b,p),pair(f,q),pair(p,k)})
            bad=frozenset({pair(b,q),pair(p,f)} & M)
            if req<=S|O and bad:
                forbidden.add((code,req,bad))
    print('occupied-seam readings',sorted(s[0] for s in forbidden))
    assert len(forbidden)==6
    rows=total=admitted=0
    for missing in subs(M|S|O):
        if len(missing)>2: continue
        junc=(S|O)-missing
        if any(req<=junc and bad-missing for name,req,bad in forbidden):
            continue
        rows+=1
        assert len(missing)==2
        if S<=junc:
            assert {'14','25'}-missing
            continue
        assert M.isdisjoint(missing) and '13' in junc
        pivots={str(int(t[0])+1) for t in junc&S}
        count,wins=experiment(pivots,junc&O)
        total+=count
        admitted+=wins
        print(''.join(sorted(pivots)),sorted(junc&O),count,wins)
    assert (rows,total,admitted)==(6,415,6)
    # Opposite-gap products. Generate all four support orders, using
    # the true cyclic mate order at the shared support for label 3.
    for ordinary,center in product(O,'24'):
        doubles={'13':'a','35':'b','62':'Y','71':'X',ordinary:'T'}
        singles={'1':'2','5':'4','6':'7','7':'6','3':center}
        seq=''
        for j,v in enumerate(A):
            seen=A[j+1:]+A[:j]
            seq+=''.join(y for y in seen if singles.get(y)==v)
            seq+=doubles.get(v+A[(j+1)%7],'')
        assert len(seq)==10 and len(set(seq))==10
        adj={frozenset((seq[j-1],seq[j])) for j in range(10)}
        misses=set(map(frozenset,['ab','13','35']))
        assert misses<=adj
        needs=['bT','56'] if ordinary=='56' else ['5T','b7']
        assert set(map(frozenset,needs))<=adj-misses
    print('last cyclic adjacency: four support choices passed')


intervals()
occupied()
