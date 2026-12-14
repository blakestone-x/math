from collections import Counter
from fractions import Fraction as F
from hashlib import sha256
from math import factorial

c6=lambda x:sum((-1)**k*x**(2*k)/factorial(2*k) for k in range(4))
D=F('1.143')
assert c6(F('.3555'))>(D+1)/(2*D) and c6(F('.5055'))>1/D
assert 6*F('.3555')+2*F('.5055')>F(22,7)
assert F('.162')**2+F('1.732')*F('.162')>D*D-1
assert F('1.732')**2<3<F('1.7321')**2
assert D+3*F('.162')+F(4,2**23)<F('1.732')
assert F(1,169)+F('1.732')/13>F('1.0673')**2-1
assert F('.032')<1/(26*D) and F('.49')-F('.49')**3/6>1/(2*F('1.0673'))
assert F('1.932')**2>2+F('1.7321')
assert (2**23)*F('1.572')**13<factorial(13)
print('retained eight scale and exact interval guards: pass')
def comps(n,r,a=()):
    if r==0:
        if n==0:yield a
    else:
        for h in range(1,n-r+2):yield from comps(n-h,r-1,a+(h,))
names=[];dg=Counter();ig=Counter()
for lens in comps(9,6):
    shape=''.join(map(str,lens));v=0;G0=[]
    for l in lens:G0.append(tuple(range(v,v+l)));v+=l
    assert v==9
    for mask in range(1,256):
        S=[j for j in range(6) if mask>>j&1];O=mask>>6
        J=len(S)+O.bit_count()
        if not S or J<6 or any(set(range(k,k+4))<=set(S) for k in range(3)):continue
        fs=''.join(str(j+1) for j in S);rs=''.join(str(6-j) for j in S[::-1])
        for marks in range(128):
            imax=min(marks.bit_count()+J-12,10-J)
            if imax<1:continue
            assert imax<=2
            rm=sum(((marks>>k)&1)<<(4-k) for k in range(5))|((marks&32)<<1)|((marks&64)>>1)
            n=f'{shape}:{fs}:{O}:{marks}:'
            if n>f'{shape[::-1]}:{rs}:{O}:{rm}:':continue
            G=[[] for _ in range(10)]
            def link(a,b,d):
                G[a].append((b,d));G[b].append((a,d))
            for k in range(5):
                if marks>>k&1:link(G0[k][-1],G0[k+1][0],1)
            for k in S:
                if len(G0[k])==1:link(G0[k][0],9,0)
            root=[-1]*10;sig=[0]*10;fix=set()
            for k in range(10):
                if root[k]>=0:continue
                root[k]=k;Q=[k]
                for j in Q:
                    for w,d in G[j]:
                        sign=sig[j]^d
                        if root[w]<0:root[w]=k;sig[w]=sign;Q.append(w)
                        elif sig[w]!=sign:fix.add(k)
            def forced(k):
                a,b=G0[k][-1],G0[k+1][0];x,y=root[a],root[b]
                return (x==y and sig[a]!=sig[b]) or (x in fix and y in fix)
            if any(not(marks>>k&1) and forced(k) for k in range(5)):continue
            reps=set(root)-fix
            remaining=[j for j in S if len(G0[j])>1]
            while remaining:
                hit=False
                for j in remaining:
                    C=[root[k] for k in G0[j]]
                    for k in C:
                        if k!=root[9] and k in reps and C.count(k)==1 and \
                            all(j==l or all(root[x]!=k for x in G0[l]) for l in remaining):
                            reps.remove(k);remaining.remove(j);hit=True;break
                    if hit:break
                if not hit:break
            names.append(n);dg[1+len(reps)]+=1;ig[imax]+=1
assert len(names)==len(set(names))==843 and dg=={1:90,2:488,3:244,4:21}
print("retained eight rows by dimension",sorted(dg.items()))
print("retained eight rows by original pin upper cap",sorted(ig.items()))
print("ordered names SHA-256",sha256(('\n'.join(names)+'\n').encode()).hexdigest())
