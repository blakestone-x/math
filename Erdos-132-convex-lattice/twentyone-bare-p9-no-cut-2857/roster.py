from fractions import Fraction as F
from math import factorial
from hashlib import sha256
c6=lambda x:sum(((-1)**j*x**(2*j)/factorial(2*j) for j in range(4)),F(0))
s6=lambda x:sum(((-1)**j*x**(2*j+1)/factorial(2*j+1) for j in range(4)),F(0))
D=F('1.115')
assert c6(F('.322'))>(D+1)/(2*D) and c6(F('.458'))>1/D
assert F('6.928')**2<48 and F('6.928')*F('.322')+2*F('.458')>F(22,7)
assert F('1.732')**2<3 and D+3*F('.131')<F('1.732')
assert F('.131')**2+F('1.732')*F('.131')>D**2-1
assert F(1,169)+F('1.732')/13>F('1.0673')**2-1
assert F('.032')<1/(26*D)
assert s6(F('.49'))>1/(2*F('1.0673'))
assert F(1)/(2*F('1.0673'))<F('.469')
assert F('1.932')**2>2+F('1.7321') and F('1.7321')**2>3
assert (2**23)*F('1.572')**13<factorial(13)
print("bare P9 angular, rank and interval guards: exact")
names=[]; dims=[0]*6
for select in range(1,512):
    sel=[j for j in range(7) if select>>j&1]
    ordinary=select>>7
    J=len(sel)+ordinary.bit_count()
    if not sel or any(set(range(j,j+4))<=set(sel) for j in range(4)):
        continue
    for marks in range(256):
        I=min(J+marks.bit_count()-10,12-J)
        if I<1: continue
        text=''.join(str(q+1) for q in sel)
        textrev=''.join(str(7-q) for q in sel[::-1])
        ordinaryrev=((ordinary&1)<<1)|(ordinary>>1)
        marksrev=(marks&192)|sum(1<<(5-j) for j in range(6) if marks>>j&1)
        name=f'1111111:{text}:{ordinary}:{marks}:'
        if name>f'1111111:{textrev}:{ordinaryrev}:{marksrev}:': continue
        g=[[] for _ in range(8)]
        def edge(a,b,w):
            g[a].append((b,w));g[b].append((a,w))
        for j in range(6):
            if marks>>j&1: edge(j,j+1,1)
        for j in sel: edge(j,7,0)
        root=[None]*8; parity=[None]*8; fixed=set()
        for j in range(8):
            if root[j] is not None: continue
            root[j]=j;parity[j]=0;Q=[j]
            for a in Q:
                for b,w in g[a]:
                    c=parity[a]^w
                    if root[b] is None:
                        root[b]=j;parity[b]=c;Q.append(b)
                    elif parity[b]!=c: fixed.add(j)
        if any(not(marks>>j&1) and
               ((root[j]==root[j+1] and parity[j]!=parity[j+1])
                 or root[j] in fixed and root[j+1] in fixed)
               for j in range(6)): continue
        dims[1+len(set(root)-fixed)]+=1
        names.append(name)
assert len(names)==1880 and len(set(names))==1880 and dims[1:5]==[548,1100,230,2]
print("roster",len(names),"dimensions",*dims[1:5])
print("names SHA-256",sha256(("\n".join(names)+"\n").encode()).hexdigest())
print("first/last", names[0],names[-1])
print("contiguous split", names[511], names[512])
