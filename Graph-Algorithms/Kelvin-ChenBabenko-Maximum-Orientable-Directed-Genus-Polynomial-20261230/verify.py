"""Exact supplementary checks for parity-efficient two-tour routing.
Python 3; no third-party packages. Does not replace the analytic proof.
"""
from itertools import permutations, product
from collections import deque
from math import factorial

def identity(d):
    return tuple(range(d))

def trans(d, a, b):
    p=list(range(d)); p[a],p[b]=p[b],p[a]; return tuple(p)

def compose(a,b):
    return tuple(a[b[i]] for i in range(len(a)))

def sign(p):
    return sum(p[i]>p[j] for i in range(len(p)) for j in range(i+1,len(p)))%2

def complementary_outcomes(block,d):
    idn=identity(d)
    out=set()
    for bits in product((0,1),repeat=len(block)):
        r=b=idn
        for t,k in zip(block,bits):
            if k: r=compose(t,r)
            else: b=compose(t,b)
        out.add((r,b))
    return out

def check(d):
    idn=identity(d); tau=trans(d,0,1)
    blocks=[(tau,tau)]
    gens=[(tau,tau)]
    assert (idn,idn) in complementary_outcomes(blocks[0],d)
    assert gens[0] in complementary_outcomes(blocks[0],d)
    checks=2
    for i in range(2,d):
        sig=trans(d,1,i)
        for a,b in ((tau,sig),(sig,tau)):
            block=(a,b)*3
            blocks.append(block)
            out=complementary_outcomes(block,d)
            g=compose(b,a)
            assert sign(g)==0 and g!=idn and compose(g,compose(g,g))==idn
            need=((idn,idn),(g,idn),(idn,g))
            assert all(x in out for x in need)
            checks+=3; gens.extend(need[1:])
    pp=list(permutations(range(d)))
    ix={p:i for i,p in enumerate(pp)}; F=len(pp); z=ix[idn]
    ss=[sign(p) for p in pp]
    tg=[([ix[compose(a,p)] for p in pp],[ix[compose(b,p)] for p in pp])
        for a,b in gens]
    dist=[-1]*(F*F); init=z*F+z; dist[init]=0; queue=deque([init])
    reached=1; diameter=0
    while queue:
        u=queue.popleft(); i,j=divmod(u,F); k=dist[u]+1
        for tr,tb in tg:
            v=tr[i]*F+tb[j]
            if dist[v]<0:
                dist[v]=k; queue.append(v); reached+=1
                diameter=max(diameter,k)
    assert reached==F*F//2
    assert diameter<=8*(d-1)+1
    suffix_len=1 if d%2==0 else 2
    assert (sum(map(len,blocks))*(8*d+1)+suffix_len)%2==(d-1)%2
    correct=wrong=0
    # For each possible pair, direct chosen suffix assignments and prefix lookup.
    suffix_perm=[idn,tau]
    for i,p in enumerate(pp):
        for j,q in enumerate(pp):
            defect=(ss[i]^ss[j])!=((d-1)%2)
            # For non-defect, send every suffix transposition to red.
            # For defect, both straight at first switch, then red for others.
            red=suffix_perm[(suffix_len-int(defect))%2]
            # Red product is self-inverse, blue identity.
            i0=ix[compose(red,p)]
            assert dist[i0*F+j]>=0
            assert compose(red,pp[i0])==p
            if defect: wrong+=1
            else: correct+=1
    assert correct==wrong==F*F//2
    print(f"d={d} block_assertions={checks} equal_parity_states={reached} "
          f"generator_diameter={diameter} suffix_correct={correct} suffix_defect={wrong}")
    return checks,reached,correct+wrong

if __name__=="__main__":
    totals=[0,0,0]
    for d in range(2,7):
        for i,x in enumerate(check(d)): totals[i]+=x
    print("PASS totals: block_assertions=%d equal_parity_states=%d all_target_pairs=%d"%tuple(totals))
