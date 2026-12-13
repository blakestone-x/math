"""Exact weighted profile test with irregular angular increments, without rotations in floats."""
from collections import Counter, defaultdict
from itertools import product
from fractions import Fraction as F
ncase=tot=off=diag=mixed=zero=0
for gaps in product((1,2,3),repeat=8):
    S=[0]
    for g in gaps+(1,3,2,1,2,2,3):
        S.append(S[-1]+g)
    # On a regular 256-gon: all differences in this cap lie below a half-turn.
    u,v=7,7
    assert S[-1]<128 and len(S)==u+2+v
    lengths=sorted(set(j-i for i in S for j in S if j>i))
    rank={x:j+1 for j,x in enumerate(lengths)}
    D=len(lengths)
    X=S[u+2:]
    hist=Counter()
    frames=defaultdict(list)
    for i in range(u):
        frames[(gaps[i],gaps[i+1])].append(i)
        for z in X:
            p=tuple(rank[z-y] for y in S[i:i+3])
            hist[p]+=1
    weight=amp=E=0
    for seq,count in hist.items():
        a=max(4*D-u*(seq[0]-seq[2]),0)
        weight+=a*count; amp+=a*a; E+=count*count
    assert weight>=2*D*u*v and amp*12*u*u<=(4*D)**4*D and weight*weight<=amp*E
    assert E*16*D**3>=3*u**4*v**2
    N2=diag0=off0=0
    for cls in frames.values():
        for k in cls:
            for z in X:
                size=sum(z+S[k]-S[i] in X for i in cls)
                N2+=size**2
                diag0+=size
        # All motions differences have the same center in this family.
        for i,j in product(cls,repeat=2):
            if i!=j:
                per=sum((z+S[k]-S[i] in X) and (z+S[k]-S[j] in X) for k in cls for z in X)
                assert per<=len(cls)*sum(z+S[i]-S[j] in X for z in X)
                off0+=per
    assert N2==diag0+off0 and E==diag0 and N2*u*v>=E**2
    tot+=N2
    off+=off0
    diag+=diag0
    mixed+=len(frames)>1
    zero+=off0==0
    ncase+=1
print('families,mixed,zero off diagonal,energy,off-diagonal,moment:',ncase,mixed,zero,diag,off,tot)
