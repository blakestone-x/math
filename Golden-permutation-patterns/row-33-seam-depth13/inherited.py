"""Splice exact earlier-row novelty prefixes into sharper paired-shadow tails."""
from math import comb,factorial

CUTS=(19,21,22)
P=(12,25,4,17,30,9,22,14,1,27,6,19,32,11,24,16,3,29,8,21,13,26,5,18,31,10,23,2,15,28,7,20)
OLD=tuple(x for x in P if x!=32)
EXPECTED={19:3_243_866_534,21:3_243_954_766,22:3_246_912_147}

def rows(s):return [tuple(map(int,l.split())) for l in s.splitlines()]

def old_tightened(preprefix,row32):
    pairs=[]
    for c in CUTS:
        w=P[c:]+P[:c]
        g=w.index(32)
        v=w[:g]+w[g+1:]
        k=OLD.index(v[0])
        assert v==OLD[k:]+OLD[:k]
        pairs.append((c,k,g))
    assert set(pairs)<={tuple(r) for r in rows((preprefix/'old-addresses.txt').read_text())}

    one={(u,g):(p,h) for u,g,p,*h in rows((row32/'tail-input.txt').read_text())}
    pair={(u,g):(p,h) for u,g,p,*h in rows((preprefix/'old-paired-tails.txt').read_text())}
    known={}
    for f in ('depth12-bounds.txt','depth13-bounds.txt','depth15-bounds.txt'):
        for u,g,d,s,z,t,flag in rows((row32/f).read_text()):
            if (u,g) in known:assert d>=known[u,g][0]
            assert flag==0
            known[u,g]=(d,s,z,t)
    out=[]
    for c,u,g in pairs:
        d,s,z,t=known[u,g]
        p,h=one[u,g]
        b,h2=pair[u,g]
        assert p==b and len(h)==len(h2)==32
        assert t==sum(h[d+1:]) and s==p+z+t
        assert all(0<=a<=comb(31,j) and 0<=b<=comb(31,j) for j,(a,b) in enumerate(zip(h,h2)))
        new_tail=sum(min(a,b,(min(j,g)-max(0,j-(31-g))+1)*factorial(j))
                     for j,(a,b) in enumerate(zip(h,h2)) if j>d)
        cap=p+z+new_tail
        assert cap==EXPECTED[c] and cap<=s
        out.append((c,u,g,d,s,cap,z,new_tail))
    return out
