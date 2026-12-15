#!/usr/bin/env python3
"""Original active and joint outside mask certificate for the weak H20 rank-two cut branch."""
from fractions import Fraction as F
from itertools import combinations, combinations_with_replacement, product

assert F(11,5)**2<5
assert (F(97,50)**2-2)**2>3 and F(97,50)**2>2
assert min(F(1,2)-F(1,2)**3,F(97,100)-F(97,100)**3)>F(9,160)
assert 26-2-8-4*4==0
assert -2-3+3*2-2==-1
print("Exact scalar and signed low-deficit checks: PASS")
from itertools import combinations, combinations_with_replacement, product
from functools import lru_cache


def pair(a,b):
    return tuple(sorted((a,b)))


def basic_word(R,T,h,t,second_pos,second_reverse):
    sizes=[R]+([T] if T else [])+[2]*(h-1-bool(T))
    blocks=[]
    for k,r in enumerate(sizes):
        p=[(k,j) for j in range(r)]
        w=[(p[j],p[j+1]) if j%2==0 else (p[j+1],p[j]) for j in range(r-1)]
        if k==0 and t>=0:
            M=(0,R)
            w.insert(t,(p[t],M) if t%2==0 else (M,p[t]))
        if k==1 and T and second_reverse:
            w=[(y,x) for x,y in w]
        blocks.append(w)
    if T:
        w=blocks.pop(1)
        blocks.insert(second_pos,w)
    return sum(blocks,[])


def prepare(R,T,h,t,pos,rev,occ_index,stair,arms,miss):
    w=basic_word(R,T,h,t,pos,rev)
    L=len(w)
    cells=w+[(y,x) for x,y in w]+w
    original=list(dict.fromkeys(x for x,y in w))+list(dict.fromkeys(y for x,y in w))
    M=(0,R) if t>=0 else None
    H0=[x for x in original if x!=M]
    D={pair(*e) for e in w}
    nen=len(H0)
    def step(i):
        return tuple(k for k in (0,1) if cells[i][k]!=cells[i+1][k])
    js=[i for i in range(L) if len(step(i))==2]
    assert len(js)==h
    occ=js[occ_index]
    i,j=0,0
    cuts=[(i,j)]
    for s in stair:
        i+=s in ('x','s')
        j+=s in ('y','s')
        cuts.append((i,j))
    G=[(-1,k) for k in range(i+1)]
    Z=[(-2,k) for k in range(j+1)]
    C=G+Z
    cutU={pair(G[i],Z[j]) for i,j in cuts}
    W,Rt=cells[occ]
    N,S=cells[occ+1]
    AR=[(W,Z[0],-1),(Rt,G[0],-1),(N,Z[-1],1),(S,G[-1],1)]
    H=[]
    for a in H0:
        H.append(a)
        if a==W:H+=G
        if a==Rt:H+=Z
    Hidx={v:k for k,v in enumerate(H)}
    aid={v:k for k,v in enumerate(H0)}
    hsize=len(H)
    def ordside(a,b):
        return (a,b) if (aid[a]+1)%nen==aid[b] else (b,a)
    jump_sides=[(ordside(cells[k][0],cells[k+1][0]),ordside(cells[k][1],cells[k+1][1])) for k in js]
    sideinfo=dict((B,(j,k)) for j,p in enumerate(jump_sides) for k,B in enumerate(p))
    for a,b in zip(H0,H0[1:]+H0[:1]):
        if (a,b) not in sideinfo:
            piv=[y for y in H0 if pair(a,y) in D and pair(b,y) in D]
            assert len(piv)==1
            sideinfo[a,b]=(-1,piv[0])
    slots=[]
    for k in range(L):
        a,b=step(k),step(k+1)
        if len(a)==2 and k!=occ:
            for z in (0,1):slots.append(('L',pair(cells[k][z],cells[k+1][1-z])))
        if len(a)==len(b)==1 and a!=b:
            z=a[0];slots.append(('S',pair(cells[k][z],cells[k+2][1-z])))
    bleg=sum(slots[i][0]=='L' for i in miss)
    actU={p for k,(_,p) in enumerate(slots) if k not in miss}
    allU=actU|cutU|{pair(AR[z][0],AR[z][1]) for z in arms}
    arm_owner_masks={}
    base_slots=0
    def flank(a,d):
        k=Hidx[a];j=(k+d)%hsize
        return 2*k+(d==1),H[j]
    for z in arms:
        a,c,d=AR[z]
        flag,item=flank(a,d)
        # Owner is on exactly one occupied advancing side even if it
        # also appears at the neighboring vacant jump.
        arm_owner_masks[a]=1
        base_slots |= 1<<flag
    # Combinatorial orders along K and support possibilities.
    singles=[]
    for k,a in enumerate(H0):
        ip=(k+1)%nen; im=(k-1)%nen
        specs=[sideinfo[H0[im],a],sideinfo[a,H0[ip]]]
        fs=[flank(a,-1),flank(a,1)]
        singles.append((2*k,(a,),specs,fs))
    doubles={}
    for j,ss in enumerate(jump_sides):
        if j==occ_index:continue
        for z,(a,b) in enumerate(ss):
            assert H[(Hidx[a]+1)%hsize]==b
            doubles[j,z]=(2*aid[a]+1,(a,b),[(j,z)],[flank(a,-1),flank(b,1)])
    return singles,doubles,jump_sides,allU,base_slots,arm_owner_masks,bleg


def active_bounds(w, occupied_index, missing):
    L = len(w)
    cells = w + [(y,x) for x,y in w] + w
    order = list(dict.fromkeys(x for x,y in w)) + list(dict.fromkeys(y for x,y in w))
    D = {pair(*cell) for cell in w}
    assert 14<=len(order)<=18

    def step(i):
        return tuple(k for k in (0,1) if cells[i][k] != cells[i+1][k])

    jumps = [i for i in range(L) if len(step(i)) == 2]
    occ = jumps[occupied_index]
    unit_slots = []
    for i in range(L):
        a,b = step(i), step(i+1)
        if len(a) == 2 and i != occ:
            for z in (0,1):
                unit_slots.append(pair(cells[i][z], cells[i+1][1-z]))
        if len(a) == len(b) == 1 and a != b:
            z = a[0]
            unit_slots.append(pair(cells[i][z], cells[i+2][1-z]))
    assert len(unit_slots) == len(set(unit_slots)) and not (D & set(unit_slots))
    U = {m for k,m in enumerate(unit_slots) if k not in missing}
    mates = {x: [y for y in order if pair(x,y) in D] for x in order}

    # For every target immediately outside the high block of x store
    # its actual inner flank. Both ordered directions must allow a pair.
    flanks = {}
    for j,x in enumerate(order):
        line = order[j+1:] + order[:j]
        high = [k for k,y in enumerate(line) if pair(x,y) in D|U]
        assert len(high) == high[-1]-high[0]+1 and high[0] > 0 and high[-1] < len(line)-1
        for out, inside in [(high[0]-1,high[0]),(high[-1]+1,high[-1])]:
            flanks[x,line[out]] = line[inside]

    strip = {pair(cells[occ][z],cells[occ+1][1-z]) for z in (0,1)}

    def candidate(x,y,high_sum):
        if (x,y) not in flanks or (y,x) not in flanks:
            return False
        for A,B in [(x,y),(y,x)]:
            Z = flanks[A,B]
            if pair(A,Z) in U and any(pair(V,B) not in D and
                    (high_sum or pair(V,B) not in U) for V in mates[Z]):
                return False
        return True

    aa = [set(),set()]
    for x,y in combinations(order,2):
        if pair(x,y) not in strip:
            for hs in (0,1):
                if candidate(x,y,hs):
                    aa[hs].add(pair(x,y))

    # Discard only the exact literal local charts in the low sum:
    # reciprocal bare, full-gap actual marked terminal, and actual
    # five consecutive alternating diameter cells with all 3 marks.
    bare, terminal, five = set(),set(),set()

    def full(i):
        return all(pair(cells[i][z],cells[i+1][1-z]) in U for z in (0,1))

    for i in range(L,2*L):
        if len(step(i-1)) == len(step(i)) == 2 and full(i-1) and full(i):
            for z in (0,1):
                bare.add(pair(cells[i-1][z],cells[i+1][1-z]))
        for side in (-1,1):
            gap = min(i-side,i)
            if len(step(gap)) != 2 or not full(gap):
                continue
            a = step(min(i,i+side))
            b = step(min(i+side,i+2*side))
            if len(a) == len(b) == 1 and a != b:
                z = a[0]
                if pair(cells[i][z],cells[i+2*side][1-z]) in U:
                    terminal.add(pair(cells[i-side][z],cells[i+2*side][1-z]))
        st = [step(i+j) for j in range(4)]
        if all(len(x)==1 for x in st) and all(a!=b for a,b in zip(st,st[1:])):
            z = st[0][0]
            p = [cells[i][z],cells[i][1-z],cells[i+1][z],cells[i+2][1-z],
                 cells[i+3][z],cells[i+4][1-z]]
            if all(pair(p[j],p[j+3]) in U for j in range(3)):
                five.add(pair(p[0],p[-1]))
    return (len(aa[0]-bare-terminal-five),len(aa[1]),
            len(unit_slots),len(aa[0]&bare),len(aa[0]&terminal),len(aa[0]&five))



def outside_pass(prep, occ, j, e, pins, cutoff):
    S, D, JS, U, exits, arm_owners, _ = prep
    vacant = [k for k in range(len(JS)) if k != occ]
    n_support = j+e
    s = n_support+pins
    role_rows = graph_nodes = 0
    for chosen in combinations(vacant,j):
      for sr in product((0,1),repeat=j):
        selected = dict(zip(chosen,sr))
        universe = S+[D[k] for k in zip(chosen,sr)]
        support=[]; bracket=[]; flanks=[]; allslots=[]
        for _,supports,directions,fs in universe:
            support.append(set(supports)); flanks.append(fs)
            allslots.append(sum(1<<k for k,Q in fs))
            b=set()
            if len(supports)==2:
                k,z=directions[0]
                b.update(JS[k][1-z])
            else:
                a=supports[0]
                for k,z in directions:
                    if k<0:b.add(z)
                    elif (k not in selected or selected[k]!=z) and (k!=occ or a not in arm_owners):
                        b.update(JS[k][1-z])
            bracket.append(b)
        edges={}
        for x,y in combinations(range(len(universe)),2):
            if bracket[x]&support[y] and bracket[y]&support[x]:
                xy=sum(1<<k for k,Q in flanks[x] if any(pair(Q,V) in U for V in support[y]))
                yx=sum(1<<k for k,Q in flanks[y] if any(pair(Q,V) in U for V in support[x]))
                edges[x,y]=(xy,yx)
                edges[y,x]=(yx,xy)
        doubles = list(range(len(S),len(universe)))
        for spl in combinations_with_replacement(range(len(S)),e):
            role_rows+=1
            lay=sorted(doubles+list(spl),key=lambda x:universe[x][0])
            A=[allslots[x] for x in lay]
            uni=exits
            for z in A:uni|=z
            potential=uni.bit_count()+2*pins
            if potential+s<=cutoff:continue
            valid=[]
            for x,y in combinations(range(n_support),2):
                info=edges.get((lay[x],lay[y]))
                if info is not None:
                    valid.append((x,y,*info))
            if potential+min(s,len(valid))<=cutoff:continue
            def compatible(x,y):
                a,b,_,_=x;c,d,_,_=y
                return len({a,b,c,d})<4 or (a<c<b<d) or (c<a<d<b)
            allowed=[{k for k in range(i+1,len(valid)) if compatible(v,valid[k])}
                     for i,v in enumerate(valid)]
            def good(T, remaining, count):
                nonlocal graph_nodes
                graph_nodes+=1
                z=exits
                for v in T:z|=v
                total=z.bit_count()+2*pins+count
                if total>cutoff:return False
                if total+min(s-count,len(remaining))<=cutoff or count==s:return True
                for k in sorted(remaining):
                    x,y,xy,yx=valid[k]
                    nxt=T.copy()
                    nxt[x]&=~xy
                    nxt[y]&=~yx
                    if not good(nxt,remaining & allowed[k],count+1):return False
                return True
            if not good(A,set(range(len(valid))),0):
                raise AssertionError(("outside overrun",loc:=tuple(zip(chosen,sr)),spl,cutoff))
    return role_rows,graph_nodes


def staircases(c,g):
    d=g-1
    for w in product(('x','y','s'),repeat=c-2-d):
        if w.count('s')==d:yield w
from collections import Counter

counts=Counter()
checked=Counter()
roles=Counter()
gnodes=Counter()
seen=set()
Cmax=Counter()
for h in (4,5,6):
 for R,T,u in product(range(8,15),[0,3,4,5],(0,1)):
  beta=1+bool(T)
  c=20-(R+T+2*(h-beta)+u)
  if not 2<=c<=6 or beta+u>h-3:continue
  seen.add((h,R,T,u,c))
  for g in range(1,min(c//2,h-2-beta-u)+1):
   reps={}
   for st in staircases(c,g):
    key=(1+sum(x in ('x','s') for x in st),1+sum(x in ('y','s') for x in st))
    reps.setdefault(key,st)
   for t,oc,pos,rev in product(range(1,R-1) if u else [-1],range(h),
                              range(1,h) if T else [1],(False,True) if T else (False,)):
    word=basic_word(R,T,h,t,pos,rev)
    nslots=active_bounds(word,oc,())[2]
    for b in range(h-2-beta-u-g+1):
     for mask in combinations(range(nslots),b):
      low,high,*_=active_bounds(word,oc,mask)
      aa=max(low,high)
      Cmax[h]=max(Cmax[h],aa)
      for arm1,arm2 in product((-1,0,1),(-1,2,3)):
       arms=tuple(k for k in (arm1,arm2) if k>=0)
       w=4-len(arms)
       redge=g+beta+u+b+w
       if redge>h:continue
       for n in (25,26):
        out=n-20
        loS=1 if c==2 else 2 if c==4 and g==2 else c-1
        init=loS+w+aa+2*u
        for i in range(out+1):
         for j in range(redge+i-1,min(h-1,out-i)+1):
          e=out-i-j
          assert i<=1
          if i:
            assert b<=1 and (w==2 or (w==3 and e==0))
          k=(h,n)
          counts[k]+=len(reps)
          if init+3*out+len(arms)<=n: continue
          for st in reps.values():
           prep=prepare(R,T,h,t,pos,rev,oc,st,arms,mask)
           try:
            nr,ng=outside_pass(prep,oc,j,e,i,n-init)
           except AssertionError as error:
            raise AssertionError((h,n,R,T,u,c,g,b,w,i,j,e,t,oc,pos,rev,mask,st,arms)) from error
           checked[k]+=1
           roles[k]+=nr
           gnodes[k]+=ng
  print("profile",h,R,T,u,c,flush=True)
assert seen=={(4,14-c,0,0,c) for c in range(2,7)}|{
 (5,8,0,0,4),(5,9,0,0,3),(5,10,0,0,2),(5,8,0,1,3),(5,9,0,1,2),
 (5,8,3,0,3),(5,8,4,0,2),(5,9,3,0,2),(6,8,0,0,2)}
for h,n in sorted(counts):
 k=(h,n)
 print('signed rows',h,n,'total',counts[k],'joint',checked[k],
       'supported layouts',roles[k],'graph nodes',gnodes[k],'AA maximum',Cmax[h])
print("Exact H20 signed bounds and joint outside role limits: PASS")
