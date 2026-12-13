"""Independent extremal-list diagnostics; not a substitute for planar inequalities."""
from itertools import product
from collections import Counter

# f free, c paying flank, m effective marked single, x other marked single,
# j junction not charged, k marked junction charged.
S=[(sign,z) for sign in (-1,1) for z in 'fcmxjk']+[(0,'f')]

def lists():
    for t in S:yield (t,)
    for a,b in product(S,repeat=2):
        if a[0]>b[0] or a[0]==b[0]==0:continue
        if a[0]>0 and a[1] not in 'fc':continue
        if b[0]<0 and b[1] not in 'fc':continue
        if a==(1,'c') and b[1] not in 'jk':continue
        if b==(-1,'c') and a[1] not in 'jk':continue
        yield a,b

def valid(T,U,recv):
    # Orientation: left T+, U−, right T−, U+.
    if recv and T[-1]!=(1,'f'):return False
    for side in (1,-1):
        a=[z for s,z in T if s==side]
        b=[z for s,z in U if s==-side]
        if side>0 and 'k' in a+b:return False
        if recv:
            if side>0 and any(z in 'mxjk' for z in a+b):return False
            if 'k' in a+b:return False
        for x,y in ((a,b),(b,a)):
            if any(z in 'mx' for z in x) and any(z in 'jk' for z in x+y):return False
            if 'k' in x and any(z in 'jk' for z in y):return False
            if any(z in 'mxk' for z in x) and any(z in 'cm' for z in y):return False
    return True

def test(recv):
    rows=Counter()
    for T,U in product(lists(),repeat=2):
        if not valid(T,U,recv):continue
        k=sum(z in 'mk' for s,z in T+U)
        u=sum(z=='f' for s,z in T+U)
        assert k<=2-recv
        choices=[]
        for i,(s,z) in enumerate(T):
            for j,(t,y) in enumerate(U):
                if z!='f' and j!=(0 if s>0 else len(U)-1):continue
                if y!='f' and i!=(0 if t>0 else len(T)-1):continue
                choices.append((i,j))
        for mask in range(1<<len(choices)):
            E={e for i,e in enumerate(choices) if mask>>i&1}
            if {(0,0),(1,1)}<=E:continue
            r=len(E)
            if recv and sum(i==len(T)-1 for i,j in E)==2:
                if U[0][0]<=0:continue
                if r==3:continue # sine-law test
            excess=r+k+recv-2-u
            if recv:assert excess<=0,(T,U,E,u,k)
            if excess>0:
                assert excess==1 and k==2
                assert (1,'m') in T or (-1,'m') in U
            rows[r,excess>0]+=1
    return sorted(rows.items())

print("original r/excess:",test(0))
print("EE receiver r/excess:",test(1))
