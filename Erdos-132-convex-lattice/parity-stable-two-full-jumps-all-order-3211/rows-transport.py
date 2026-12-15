#!/usr/bin/env python3
"""Exact boundary pair-set transport regression 21->23,22->24.
Internal t denotes L, the original number of path edges, not the vertex order.
"""
from itertools import product

def bits(m):
    while m:
        b=m&-m
        yield b.bit_length()-1
        m-=b

def topology(t,start,g,h):
    na=t+3
    active=(1<<na)-1
    cells=[(start,1-start)]
    for i in range(1,t):
        r=list(cells[-1])
        r[(i-1+start)%2]=i+1
        cells.append(tuple(r))
    cells.extend(((t+1,t+2),(1-start,start)))
    idx=[]
    for col in (0,1):
        for i in range(t+1):
            if i==0 or cells[i][col]!=cells[i-1][col]:
                idx.append(cells[i][col])
    assert len(idx)==na and sorted(idx)==list(range(na))
    pos=[idx.index(i) for i in range(na)]
    nxt=[(i+1)%na for i in range(na)]
    prv=[(i-1)%na for i in range(na)]
    cells=[tuple(pos[k] for k in r) for r in cells]
    def join(rows,x,y):
        rows[x]|=1<<y
        rows[y]|=1<<x
    def gap(i):
        return (1<<i)|(1<<nxt[i])
    dia=[0]*na
    uni=[0]*na
    ctl=[0]*na
    sel=[False]*na
    for w,z in cells[:-1]:
        join(dia,w,z)
    for i in range(t-2):
        join(uni,pos[i],pos[i+3])
    for i,j in ((t-1,g),(t,h)):
        for k in (0,1):
            w,z=cells[i][k],cells[i][1-k]
            assert cells[i+1][k]==nxt[w] and cells[i+1][1-k]==nxt[z]
            join(uni,w,cells[i+1][1-k])
            ctl[w]=gap(z)
            if k==j:
                assert not sel[w]
                sel[w]=True
    assert sum(sel)==2
    f=[]
    early=[]
    late=[]
    for i in range(na):
        dh=dia[i]
        u=uni[i]
        p,q=prv[i],nxt[i]
        if ctl[i]==0:
            ctl[i]=dh&dia[q]
            assert ctl[i].bit_count()==1
        assert not (dh&u)
        high=dh|u
        first,last=min((k-i)%na for k in bits(high)),max((k-i)%na for k in bits(high))
        assert first>1 and last<na-1 and high.bit_count()==last-first+1
        f.append((1<<((i+first-1)%na))|(1<<((i+last+1)%na)))
        ep=u&dia[p]
        lp=u&dia[q]
        assert ep.bit_count()<=1 and lp.bit_count()<=1 and (ep|lp)==u and not (ep&lp)
        early.append(tuple(bits(ep)))
        late.append(tuple(bits(lp)))
    boundary=[i for i in range(na) if not 3<=idx[i]<=t-3]
    assert len(boundary)==8
    return na,active,idx,nxt,prv,dia,uni,ctl,sel,f,early,late,boundary

def cap(t,top,piles):
    na,active,idx,nxt,prv,dia,uni,ctl,sel,f0,early,late,boundary=top
    def name(i):
        v=idx[i]
        if v>t: return ('bare',v-t-1)
        if v<=10: return ('left',v)
        if t-v<=10: return ('right',t-v)
        return ('deep',v)
    labels=[name(i) for i in range(na)]
    high=[a|b for a,b in zip(dia,uni)]
    ff=f0[:]
    controllers=[0]*na
    selection=[None]*na
    sl=[[] for _ in range(na)]
    slots=dict(zip(boundary,piles))
    for i in range(na):
        p,q=prv[i],nxt[i]
        for _ in range(slots.get(i,0)):
            x=len(high)
            labels.append(('single',name(i),len(sl[i])))
            sl[i].append(x)
            high.append(1<<i)
            high[i]|=1<<x
            ff.append((1<<p)|(1<<q))
            controllers.append((0 if sel[p] else ctl[p])|(0 if sel[i] else ctl[i]))
        if sel[i]:
            x=len(high)
            selection[i]=x
            labels.append(('double',name(i),name(q)))
            high.append((1<<i)|(1<<q))
            high[i]|=1<<x
            high[q]|=1<<x
            ff.append((1<<p)|(1<<nxt[q]))
            controllers.append(ctl[i])
    n=len(high)
    assert n == na+2+sum(piles)
    rec=[[] for _ in range(n)]
    for i in range(na):
        p=prv[i]
        row=[*early[i]]
        if selection[p] is not None:
            row.append(selection[p])
        row.extend(sl[i])
        if selection[i] is not None:
            row.append(selection[i])
        row.extend(late[i])
        rem=high[i]&~dia[i]
        assert len(row)==rem.bit_count()
        prev=0
        for x in row:
            assert rem&(1<<x)
            rem^=1<<x
            rec[x].append((prev,rem,nxt[i],p))
            prev|=1<<x
    def ok(x,y):
        hy=high[y]
        for left,right,successor,predecessor in rec[x]:
            if (y==successor or left&~hy) and (y==predecessor or right&~hy):
                return False
        return True
    C=0
    pairs=set()
    def submit(x,y):
        for p in (x,y):
            if p<na:
                v=idx[p]
                assert v>t or min(v,t-v)<=4,(t,v,x,y)
        p=tuple(sorted((labels[x],labels[y])))
        assert p not in pairs
        pairs.add(p)
    for x in range(n):
        target=ff[x]&((1<<x)-1 if x<na else active)
        for y in bits(target):
            if x<na and not (ff[y]&(1<<x)):
                continue
            if not ok(x,y) or not ok(y,x):
                continue
            if x<na and idx[x]<=t and idx[y]<=t and abs(idx[x]-idx[y])==5:
                continue
            C+=1
            submit(x,y)
    for x in range(na,n):
        for y in range(x+1,n):
            if controllers[x]&high[y] and controllers[y]&high[x] and ok(x,y) and ok(y,x):
                C+=1
                submit(x,y)
    assert C==len(pairs)
    return frozenset(pairs),C-(n-(t-5))

def check(base,lift):
    masks=maxcost=total=0
    maxextra=-100
    for start,g,h in product((0,1),repeat=3):
        a=topology(base,start,g,h)
        b=topology(lift,start,g,h)
        for piles in product(range(3),repeat=8):
            s,ea=cap(base,a,piles)
            t,eb=cap(lift,b,piles)
            assert s==t,(base,start,g,h,piles,s^t)
            assert ea==eb<=0,(base,start,g,h,piles,ea,eb)
            masks+=1
            maxcost=max(maxcost,len(s))
            maxextra=max(maxextra,ea)
            total+=len(s)
    assert masks==8*3**8
    print(base,lift,masks,maxcost,maxextra,total,flush=True)

if __name__=="__main__":
    for base,lift in ((21,23),(22,24)):
        check(base,lift)
