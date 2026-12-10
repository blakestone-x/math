"""Saturated 14-vertex core: test every position for the extra strict hull vertex."""
from collections import Counter
for c in (2,3):
    k=7-c
    names=lambda a,n:[a+str(i) for i in range(n)]
    core=names("A",k)+names("X",c)+names("B",k)+names("Y",c)
    assert len(core)==14
    count=Counter()
    for g in range(14):
        v=core[:g+1]+["Z"]+core[g+1:];forced=[]
        for i in range(c):
            a,b=(v.index(k+str(i)) for k in "XY")
            if (b-a)%15==7:a,b=b,a
            assert (b-a)%15==8
            forced.extend([(v[(a+1)%15],v[b]),(v[a],v[(b-1)%15])])
        # Any isolated old-old d-chord may only be the original representative.
        def old(s):return s[0] in "XY"
        if any(old(w) and old(z) and w[1:]!=z[1:] for w,z in forced):
            count["direct join"]+=1;continue
        neighbors={z for e in forced if "Z" in e for z in e if old(z)}
        assert len({j[1:] for j in neighbors})>=2
        count["join through Z"]+=1
    print("components",c,":",dict(count),"of 14 hull gaps")
