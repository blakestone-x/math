from collections import Counter
from fractions import Fraction as F
from hashlib import sha256
from math import factorial

def arctan_bounds(x,n):
    a=sum((-1)**k*x**(2*k+1)/(2*k+1) for k in range(n))
    b=a+(-1)**n*x**(2*n+1)/(2*n+1)
    return min(a,b),max(a,b)
l,h=arctan_bounds(F(1,5),10);u,v=arctan_bounds(F(1,239),4)
assert F('3.1415926')<16*l-4*v<16*h-4*u<F('3.1415927')<F(22,7)
c6=lambda x:sum((-1)**k*x**(2*k)/factorial(2*k) for k in range(4))
D=F('1.092')
assert c6(F('.291'))>(D+1)/(2*D) and c6(F('.413'))>1/D
assert 8*F('.291')+2*F('.413')>F(22,7)
assert F('.105')**2+F('1.732')*F('.105')>D*D-1
assert F('1.732')**2<3<F('1.7321')**2
assert D+3*F('.105')+F(4,2**23)<F('1.732')
assert F(1,169)+F('1.732')/13>F('1.0673')**2-1
assert F('.032')<1/(26*D)
assert F('.49')-F('.49')**3/6>1/(2*F('1.0673'))
assert F('1.932')**2>2+F('1.7321')
assert (2**23)*F('1.572')**13<factorial(13)
print("bare ten scale and exact interval guards: pass")
names=[];dg=Counter();ig=Counter()
for mask in range(1,1024):
    S=[j for j in range(8) if mask>>j&1];O=mask>>8
    J=len(S)+O.bit_count()
    if not S or not 4<=J<=9 or any(set(range(k,k+4))<=set(S) for k in range(5)):continue
    forward=''.join(str(j+1) for j in S); backward=''.join(str(8-j) for j in S[::-1])
    for marks in range(512):
        imax=min(J+marks.bit_count()-11,11-J)
        if imax<2:continue
        assert imax<=4
        rm=sum(((marks>>k)&1)<<(6-k) for k in range(7))|((marks&128)<<1)|((marks&256)>>1)
        n=f'11111111:{forward}:{O}:{marks}:'
        if n>f'11111111:{backward}:{O}:{rm}:':continue
        G=[[] for _ in range(9)]
        def link(a,b,d):
            G[a].append((b,d));G[b].append((a,d))
        for k in range(7):
            if marks>>k&1:link(k,k+1,1)
        for k in S:link(k,8,0)
        root=[-1]*9;sign=[0]*9;fix=set()
        for k in range(9):
            if root[k]>=0:continue
            root[k]=k;Q=[k]
            for j in Q:
                for w,d in G[j]:
                    v=sign[j]^d
                    if root[w]<0:root[w]=k;sign[w]=v;Q.append(w)
                    elif sign[w]!=v:fix.add(k)
        def forced(k):
            a,b=root[k:k+2]
            return (a==b and sign[k]!=sign[k+1]) or (a in fix and b in fix)
        if any(not(marks>>k&1) and forced(k) for k in range(7)):continue
        names.append(n);dg[1+len(set(root)-fix)]+=1;ig[imax]+=1
assert len(names)==len(set(names))==2226
print("bare ten rows by dimension",sorted(dg.items()))
print("bare ten rows by original pin upper cap",sorted(ig.items()))
print("ordered names SHA-256",sha256(('\n'.join(names)+'\n').encode()).hexdigest())
