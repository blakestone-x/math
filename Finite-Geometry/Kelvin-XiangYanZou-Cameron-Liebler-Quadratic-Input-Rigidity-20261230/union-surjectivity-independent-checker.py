#!/usr/bin/env python3
"""Independent constructive root-incidence diagnostics for the union lemma."""
def tables(h,poly):
    q=1<<h
    def mul(x,y):
        z=0
        while y:
            if y&1:z^=x
            y>>=1;x<<=1
            if x&q:x^=poly
        return z
    for gen in range(2,q):
        ex=[1];seen={1}
        for _ in range(q-2):
            z=mul(ex[-1],gen)
            if z in seen:break
            ex.append(z);seen.add(z)
        if len(ex)==q-1 and mul(ex[-1],gen)==1:break
    assert len(ex)==q-1
    log={v:i for i,v in enumerate(ex)}
    def M(x,y):return ex[(log[x]+log[y])%(q-1)] if x and y else 0
    def P(x,e):return ex[(log[x]*e)%(q-1)] if x else (1 if e==0 else 0)
    def tr(x):
        a=0
        for _ in range(h):a^=x;x=M(x,x)
        assert a in (0,1)
        return a
    return q,M,P,tr
tot_b=tot_inc=tot_roots=0
for h,poly in [(3,0xB),(5,0x25),(7,0x83),(9,0x211),(11,0x805)]:
    q,M,P,tr=tables(h,poly)
    sq=[M(x,x) for x in range(q)]
    cu=[M(x,sq[x]) for x in range(q)]
    rt=[P(x,1<<(h-1)) for x in range(q)]
    inv=[0]+[P(x,-1) for x in range(1,q)]
    AS={}
    for y in range(q):AS.setdefault(sq[y]^y,[]).append(y)
    assert len(AS)==q//2 and all(len(v)==2 for v in AS.values())
    bad={M(cu[x]^1,inv[x]) for x in range(1,q)}
    irr=set(range(q))-bad
    assert len(irr)==(q+1)//3
    checks=inc=0;rootfree_min=q
    for b in range(1,q):
        if tr(b):continue
        k=next(y for y in AS[sq[b]] if tr(y)==0)
        assert k not in (0,1)
        cnt=[0]*q
        for x in range(1,q):
            for y in AS.get(k^cu[x],()):
                w=M(y,inv[x]);cnt[w]+=1
        assert sum(cnt)==q-2
        rootfree=sum(z==0 for z in cnt);assert rootfree>=2
        rootfree_min=min(rootfree_min,rootfree)
        w=cnt.index(0);v=sq[w]
        # Root-free shifted cubic produces c,t,ell using just F_q arithmetic.
        t3=k^M(v,w);assert t3
        t=P(t3,pow(3,-1,q-1))
        c=M(w^sq[v],inv[sq[t]])
        assert c in irr
        ell=sq[t]^rt[t]^rt[M(c,v)]
        assert sq[v]^rt[v]^M(c,sq[t])==0
        assert M(ell,t)==b
        checks+=1;inc+=sum(cnt)
    assert checks==q//2-1
    tot_b+=checks;tot_inc+=inc
    print(f'h={h} q={q} irreducible c={len(irr)} covered nonzero tracezero={checks} root-incidences={inc} min rootfree={rootfree_min}')
print('total covered nonzero tracezero',tot_b,'root-incidences',tot_inc)

