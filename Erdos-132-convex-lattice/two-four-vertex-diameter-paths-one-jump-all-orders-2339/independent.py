"""Independent audit of two-P4 strip ledger 2339. Stdlib only, python3 -IB.
No author modules, code imports, or input data. All counts are necessary
incidence tests only; there is no geometric numerical solver here.
"""
from itertools import product,combinations
from collections import Counter,defaultdict
from fractions import Fraction as Q
A=range(8)  # P,Q,A,B,U,V,C,F
starts=(0,2,3,4,6,7) # index of first support, in forward active order
V={3,7}; S=set(starts)-V
base=3**8
ALL=(1<<base)-1
singles={i:(30+2*i,31+2*i) for i in A}
alive=defaultdict(lambda:ALL)
for i in A:
    for q,x in enumerate(singles[i]):
        alive[x]=sum(1<<r for r in range(base) if (r//3**i)%3>q)
def cardinality(columns):
    # Bit planes of total count. Add a Boolean digit to each assignment at once.
    planes=[]
    for carry in columns:
        t=0
        while carry:
            if t==len(planes): planes.append(0)
            v=planes[t]
            planes[t] = carry ^ v
            carry &=v
            t+=1
    return planes
def positives(need,columns):
    planes=cardinality(columns)
    def descend(ix,value,bits):
        if not bits or (value+(1<<(ix+1))-1)<=need:return
        if ix<0:
            yield value-need,bits
        else:
            yield from descend(ix-1,value,bits&~planes[ix])
            yield from descend(ix-1,value+2**ix,bits&planes[ix])
    yield from descend(len(planes)-1,0,ALL)

def line(x,y): return min(x,y),max(x,y)
def cross(e,f,H):
    a,b=sorted(H.index(x) for x in e)
    return sum(1 for x in f if a<H.index(x)<b)==1
def choices(s):
    for k in range(len(s)+1):
        for t in combinations(s,k):yield set(t)
def gap_borders(L,F):
    indices=[i for i,u in enumerate(L) if u in F]
    assert indices and len(indices)==1+max(indices)-min(indices)
    return {L[min(indices)-1],L[max(indices)+1]}
def check_strip():
    # Words of up to eight moves, every arm mask, exact reciprocal flanks
    # on the two complete facing lists (the end diameters are loops here).
    total=0; tight=0; endpoint_classes=set()
    for k in range(9):
        for w in product((1,2,3),repeat=k):
            xx=yy=1; unit={(xx,yy)}
            for move in w:
                xx+=int(bool(move&1));yy+=int(bool(move&2))
                unit.add((xx,yy))
            x,y=xx+1,yy+1
            endpoint_classes.add((xx>1,yy>1,(1,yy) in unit,(xx,1) in unit))
            ends={(0,1),(1,0),(x,yy),(xx,y)}
            for arms in choices(ends):
                high=unit|arms|{(0,0),(x,y)}
                seen=set()
                for dim,n,N in [(0,x,y),(1,y,x)]:
                    F=defaultdict(list)
                    for p in high:F[p[dim]].append(p[1-dim])
                    near=set()
                    for r in range(n+1):
                        lo=min(F[r]); hi=max(F[r])
                        assert hi-lo+1==len(F[r])
                        for c in (lo-1,hi+1):
                            if 0<=c<=N:near.add((r,c) if not dim else (c,r))
                    if dim==0:seen=near
                    else:seen &=near
                seen -= ends
                special=(x,y)==(2,2) and arms==ends
                if special:seen -= {(0,y),(x,0)}
                quota=xx+yy-1-special
                assert len(seen)<=quota
                total+=1; tight+=len(seen)==quota
    assert len(endpoint_classes)==6
    print("strip stress (0..8 steps)",total,"tight",tight,"compressed classes",len(endpoint_classes))
def check_reserve():
    z=0
    for f in choices(range(4)):
        for e,v,ds,dv,i,l in product(range(3),range(3),range(5),range(3),range(5),range(5)):
            # ds,dv omitted junctions. A simultaneous step unprotects two sides.
            r=e+v-ds-dv-len(f)
            if i+l>r:continue
            z+=1
            first=e==0 and r==1 and not f and dv==1 and ds==0
            second=r==2 and f in ({0,1},{2,3})
            if not i:continue
            if e==0 and dv:assert first and i==v-1==1 and l==0
            if i>=3 and l:assert (i,l,e,v,ds,dv,len(f))==(3,1,2,2,0,0,0)
            if i>=3 and not l:assert len(f)+(0 if e else dv)<=1
            # Maximize middle-E and internal-I counts after two extreme charges per pin.
            for used in choices(f): # displaced missing arms
                middle=sum((a^1) in f for a in used)+int(first)
                ii=int((i==2 and (l>=1 or len(used)==2)) or (i==3 and l==1))
                assert middle+ii <= len(used)+l+int(first or second)
    print("unsupported reserve profiles",z)
def check_ratios():
    def cos6(x):return 1-x*x/2+x**4/24-x**6/720
    D=Q(109,100); p=D*D-1
    a,h,t=map(Q,('.288','.409','.589'))
    assert cos6(a)>(1+1/D)/2 and cos6(h)>1/D and cos6(t)>(3-D*D)/(2*D)
    assert 4*a+2*h+2*t>Q(22,7)
    assert p<Q('.19') and 1-(1+p)**2/4>Q('.8')**2
    assert Q('.866')**2<Q(3,4) and 2*p/Q('1.66')**2<Q(1,2)
    assert 1-p-Q(1,4)>Q('.74')**2 and 1-(1+2*p)**2/4>Q('.72')**2
    assert (1-D*Q('.75'))*(D+1)>Q('.36')>p
    assert 1-1/(4*(1-p))>Q('.8')**2
    assert (Q('.75')-Q('.25'))/Q('1.6')<Q('.5')
    # Formal expansions in the offset delta, keeping p=xy or xy-delta.
    # Check both identities as polynomials by Cartesian interpolation of
    # degree <= 4 in x,y after clearing denominators (independent heights).
    for x,y,delta,H,G,h0 in product(range(1,6),repeat=6):
        x,y,d,H,G,h0=map(Q,(x,y,delta,H,G,h0))
        for mixed in (0,1):
            p=x*y-mixed*d
            hs=1-mixed*d-(x-y)**2/4
            rx=d/(2*x);ry=(1-mixed)*d/(2*y)
            H2=1-(x/2+rx)**2;G2=1-(y/2+ry)**2
            corr=2*H*G-2*h0*(H+G)
            lhs=(rx-ry)**2+H2+G2+hs+corr-(1-d)
            rhs=2*hs+corr-p/2+(d if mixed else -d*d/(2*p))
            assert lhs==rhs
    print("endpoint and shifted-square checks OK")
def one(tag):
    tally=Counter()
    maskpairs=0
    D={(0,4),(1,4),(1,5),(2,6),(3,7)}
    corner=(2,7) if not tag else (3,6)
    D.add((3,6) if not tag else (2,7))
    arms0={(1,10),(5,8)}
    degree={w:set() for w in range(12)}
    for x,y in D:degree[x].add(y);degree[y].add(x)
    for xlast,ylast,z in [(8,10,0),(9,10,0),(8,11,0),(9,11,0),(9,11,1),(9,11,2)]:
        X=list(range(8,xlast+1));Y=list(range(10,ylast+1))
        cut={(8,10),(xlast,ylast)}
        if z:cut.add((8,11) if z==1 else (9,10))
        H=[0,1]+X+[2,3,4,5]+Y+[6,7];rank={x:i for i,x in enumerate(H)}
        arms=arms0|{(2,ylast),(6,xlast)}
        legs={(0,3),(4,7)}
        circuits=[(0,1,4,5,7,3,8,10),(7,6,3,2,0,4,ylast,xlast) if tag==0 else (3,2,7,6,4,0,xlast,ylast)]
        intpair={line(x,y) for x in [1]+X+[2] for y in [5]+Y+[6]}
        for u in choices(legs|{(0,5),corner}):
            for arm in choices(arms):
                absent=arms-arm;f=len(absent)
                if f>len(u):continue
                missing={x for x,y in absent}
                sat=xlast==8 and ylast==10 and not f
                activehigh=D|u|cut|arm
                def high(x,y):return line(x,y) in activehigh
                HH={x:{y for y in H if high(x,y)} for x in H}
                flank={x:gap_borders(H[rank[x]+1:]+H[:rank[x]],HH[x]) for x in H}
                hhpairs=[(x,y) for x,y in combinations(H,2) if x in flank[y] and y in flank[x] and line(x,y) not in intpair]
                for T,B,O,R,M,N,r,s in circuits:
                    order=[T,B,r,N,O,R,s,M]
                    assert all(high(*e) for e in ((T,O),(B,O),(B,R),(M,N),(r,s)))
                    assert all(not high(*e) for e in ((B,M),(R,M),(N,B),(N,R),(T,r),(O,r)))
                    part=[w for w in H[rank[T]:]+H[:rank[T]] if w in order]
                    assert part==order or part==order[:1]+order[:0:-1]
                    assert all(abs(rank[q]-rank[w]) in (1,len(H)-1) for q,w in [(T,M),(T,B),(B,r),(R,O),(R,s),(O,N)])
                for slots in choices(starts):
                    r=len(u)-f-6+len(slots)
                    if r<0:continue
                    maskpairs+=1
                    # Resolve each support list in the polygon order directly.
                    supports={w:{i} for i in A for w in singles[i]}
                    junc={20+i for i in slots}
                    for i in slots:supports[20+i]={i,(i+1)%8}
                    def j(x,y):
                        return 20+(x if (x+1)%8==y else y)
                    def near(x):return H[(rank[x]-1)%len(H)],H[(rank[x]+1)%len(H)]
                    def above(x,y):
                        if x in H and y in H:return high(x,y)
                        return x in supports.get(y,()) or y in supports.get(x,())
                    extension={i:[y for y in H[rank[i]+1:]+H[:rank[i]] if high(i,y)] for i in A}
                    lists=[]
                    ring=[]
                    for i in A:
                        centers=[20+(i-1)%8,*singles[i],20+i]
                        row=[x for x in centers if x in supports]
                        ring+=row[bool(centers[0] in supports):]
                        # Replace adjacent diameter-mate block by support arc.
                        ext=extension[i]
                        at=next(k for k,p in enumerate(ext) if p in degree[i])
                        lists.append(ext[:at]+row+ext[at+len(degree[i]):])
                    assert set(ring)==set(supports)
                    def blockers(x,y):
                        mask=alive[x]&alive[y]
                        for i in A:
                            row=lists[i]
                            for w,p in ((x,y),(y,x)):
                                if w not in row:continue
                                pre,suc=near(i)
                                # first and last after filtering; an empty allowance gives no mask.
                                left = 0 if p==suc else ALL
                                right = 0 if p==pre else ALL
                                before=True
                                for z0 in row:
                                    if z0==w:before=False
                                    elif not above(z0,p):
                                        if before:left &= ~alive[z0]
                                        else:right &= ~alive[z0]
                                mask &= left|right
                                if not mask:return 0
                        return mask
                    control={20+i:degree[i]&degree[i+1] for i in S}
                    if legs&u:control.update({23:{0,7},27:{3,4}})
                    off=set()
                    for T,B,O,R,M,N,r0,s0 in circuits:
                        if high(O,M):off.add(j(T,B))
                        if high(B,s0):off.add(j(O,R))
                    def free(x,y):
                        if x in junc:
                            return x not in control or bool(control[x]&supports[y])
                        i=next(iter(supports[x]))
                        if i in missing and (y in junc or supports[y]&{1,2,5,6}):return True
                        for w in ((i-1)%8,i):
                            if w in starts and w not in slots and (20+w not in control or control[20+w]&supports[y]):return True
                        return False
                    poss={line(x,y):blockers(x,y) for x,y in hhpairs}
                    if sat:poss.update({(1,6):ALL,(2,5):ALL})
                    for x,centers in supports.items():
                        for y in {u0 for i in centers for u0 in near(i)}-centers:
                            if x in control and not (centers&degree[y] or HH[y]&control[x]):continue
                            poss[line(x,y)]=blockers(x,y)
                    for x,y in combinations(set(supports)-off,2):
                        if any(cross((next(iter(supports[x])),next(iter(supports[y]))),e,H) is False for e in cut):continue
                        if free(x,y) and free(y,x):poss[line(x,y)]=blockers(x,y)
                    poss={e:m for e,m in poss.items() if m}
                    reserve=int((r==1 and not f and not legs&u and len(slots)==5 and not V<=slots) or (r==2 and missing in ({1,5},{2,6})))
                    need=8+len(slots)+1+int(sat)-r-f-reserve+16
                    columns=list(poss.values())+[ALL^alive[x] for w in singles.values() for x in w]
                    profits=list(positives(need,columns))
                    if not profits:continue
                    # Assign every candidate a unique bit. Other bits refer to
                    # disjoint edges. A concrete ternary assignment is allowed to
                    # omit at most score-1; test simultaneous transversals by
                    # deleting strict supersets in the lattice of deletion masks.
                    label={e:1<<k for k,e in enumerate(poss)}
                    forbidden=[set(),set(),set()]
                    def ban(phase,*E):
                        m=0
                        for e0 in E:
                            if line(*e0) not in label:return
                            m|=label[line(*e0)]
                        forbidden[phase].add(m)
                    graph=defaultdict(set)
                    for v,w in poss:
                        graph[v].add(w);graph[w].add(v)
                    for w,neighbors in graph.items():
                        for trio in combinations(neighbors,3):
                            mates=set().union(*(degree[v] for v in trio if v in H))
                            if not any(supports[v]<=mates for v in trio if v in supports):
                                ban(0,*[(w,v) for v in trio])
                        if w in supports:
                            for v,t0 in combinations(neighbors&set(supports),2):
                                for a0 in (supports[v]&supports[t0])-supports[w]:
                                    if not supports[w]<=degree[a0]:ban(0,(v,w),(t0,w))
                    for e1,e2 in combinations([e0 for e0 in poss if min(e0)>=20],2):
                        if len(set(e1+e2))==4 and not cross(e1,e2,ring):ban(0,e1,e2)
                    full=((1,6),(2,5))
                    if sat and legs<=u and V<=slots:ban(0,*full)
                    for T,B,O,R,M,N,X0,Y0 in circuits:
                        J,J1,K,L=j(T,B),j(O,R),j(M,T),j(N,O)
                        if sat:ban(0,*full,(Y0,J1))
                        if not high(T,R) and {J,J1}<=junc:
                            for v in singles[B]:ban(0,(v,T),(v,X0))
                            for v in singles[O]:ban(0,(v,R),(v,N))
                        if high(O,M) and {K,L}<=junc:
                            if high(T,N):ban(0,(M,J),(B,K))
                            else:ban(1,(M,J),(B,K),(T,N))
                        if high(T,R) and high(R,X0) and high(B,Y0):
                            if high(T,N):ban(2,(O,X0),(Y0,J1),(R,L))
                            if high(O,M):
                                for v in singles[B]:
                                    base5=((O,X0),(Y0,J1),(M,J),(T,v),(X0,v))
                                    ban(1,*base5,(B,K))
                                    if high(T,N):
                                        for w in singles[O]:ban(1,*base5,(R,w),(N,w))
                        if not legs&u:
                            for w in singles[O]:
                                for i,h0,jj in [(7,0,23),(0,7,23),(3,4,27),(4,3,27)]:
                                    for v in singles[i]:
                                        core=((w,R),(w,N),(v,h0),(v,jj))
                                        ban(2,*core,*legs)
                                        for v0 in singles[h0]:
                                            for leg in legs:ban(2,*core,(v0,i),(v0,jj),leg)
                    if legs<=u:
                        for a0,b0 in legs:
                            for v,w in product(singles[a0],singles[b0]):
                                other={7:0,0:7,3:4,4:3}
                                ban(2,(v,w),(v,other[a0]),(w,other[b0]))
                    for profit,bits in profits:
                        tally[profit]+=bits.bit_count()
                        if profit>=5:raise ArithmeticError(profit)
                        # Group assignments by presence of forbidden groups only.
                        cell={():bits}
                        for i,phase in enumerate(forbidden):
                            for forbid in sorted(phase):
                                contain=bits
                                for e,code in label.items():
                                    if code&forbid:contain&=poss[e]
                                if not contain:continue
                                for state,lo in list(cell.items()):
                                    if lo&contain:
                                        cell[state+(forbid,)]=lo&contain
                                        if lo&~contain:cell[state]=lo&~contain
                                        else:del cell[state]
                            for state,cohort in list(cell.items()):
                                trans={0}
                                for group in state:
                                    bits0={1<<k for k in range(group.bit_length()) if group&(1<<k)}
                                    out=set()
                                    for t0 in trans:
                                        if t0&group:out.add(t0)
                                        elif t0.bit_count()+1<profit:
                                            out.update(t0|s0 for s0 in bits0)
                                    # Antichain of minimal transversals in budget.
                                    trans={v for v in out if not any(p0!=v and p0&v==p0 for p0 in out)}
                                    if not trans:break
                                if not trans:del cell[state]
                            tally[10+i]+=sum(v.bit_count() for v in cell.values())
                        assert not cell
    print("tag",tag,"base masks",maskpairs,"codes",maskpairs*base,"positive histogram",*[tally[i] for i in range(1,5)],"total",sum(tally[i] for i in range(1,5)),"survivors",*[tally[i] for i in range(10,13)],flush=True)
    assert maskpairs*base==57907386
    assert sum(tally[i] for i in range(1,5))==[138301,142167][tag]
    assert (tally[10],tally[11],tally[12])==[(1219,141,0),(1302,145,0)][tag]
if __name__=="__main__":
    check_strip();check_reserve();check_ratios()
    one(0);one(1)
