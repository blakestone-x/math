from collections import Counter
from fractions import Fraction as Q
from hashlib import sha256
from math import factorial

def arctan_bounds(x,n):
    a=sum(((-1)**j*x**(2*j+1)/Q(2*j+1) for j in range(n)),Q(0))
    b=a+(-1)**n*x**(2*n+1)/Q(2*n+1)
    return min(a,b),max(a,b)
l,h=arctan_bounds(Q(1,5),10)
u,v=arctan_bounds(Q(1,239),4)
assert Q(31415926,10**7)<16*l-4*v<16*h-4*u<Q(31415927,10**7)<Q(22,7)
c6=lambda s:sum(((-1)**k*s**(2*k)/factorial(2*k) for k in range(4)),Q(0))
assert c6(Q(1011,2000))>Q(1000,1143)
assert c6(Q(711,2000))>Q(2143,2286)
assert 2*Q(1011,2000)+6*Q(711,2000)>Q(22,7)
assert Q(1732,1000)**2<3<Q(17321,10000)**2 and Q(173205,10**5)**2<3
assert Q(1143,1000)**2-1<Q(162,1000)**2+Q(1732,1000)*Q(162,1000)
assert 1+Q(173205,13*10**5)+Q(1,169)>Q(10673,10000)**2
assert Q(1143,1000)+3*Q(162,1000)<Q(1732,1000)
assert Q(1,13*2)*Q(1000,1143)>Q(32,1000)
assert Q(49,100)-Q(49,100)**3/6>Q(1,2)*Q(10000,10673)
assert 3*Q(49,100)<Q(31415926,2*10**7)
assert Q(1932,1000)**2>2+Q(17321,10000)
assert Q(31415927,6*10**7)<Q(524,1000)
print("rational scale, angle, interval constants: pass")

def reflected(s, width):
    return sum(((s>>i)&1)<<(width-i-1) for i in range(width))
rows=[]
counts=Counter()
for selected_mask in range(1,1<<8):
    j=selected_mask.bit_count()
    selected=tuple(i for i in range(6) if selected_mask&(1<<i))
    ordinary=selected_mask>>6
    if j<2 or not selected:
        continue
    for m in range(1<<7):
        imax=min(j+m.bit_count()-9,13-j)
        if imax<1:
            continue
        name="111111:"+''.join(str(i+1) for i in selected)+":"+str(ordinary)+":"+str(m)+":"
        revname="111111:"+''.join(str(6-i) for i in reversed(selected))+":"+str(ordinary)+":"+str(
            reflected(m&31,5)+((m&32)<<1)+((m&64)>>1))+":"
        if name>revname:
            continue
        links=[[] for _ in range(7)]
        def link(u,v,d):
            links[u].append((v,d));links[v].append((u,d))
        for i in range(5):
            if m&(1<<i):
                link(i,i+1,1)
        for i in selected:
            link(i,6,0)
        component={}
        zero={}
        fixed=set()
        for i in range(7):
            if i in component:
                continue
            component[i]=i;zero[i]=0
            stack=[i]
            while stack:
                k=stack.pop()
                for q,e in links[k]:
                    if q not in component:
                        component[q]=i;zero[q]=zero[k]^e;stack.append(q)
                    elif zero[q]!=zero[k]^e:
                        fixed.add(i)
        if any((not m&(1<<i)) and
               ((component[i]==component[i+1] and zero[i]!=zero[i+1]) or
                (component[i] in fixed and component[i+1] in fixed)) for i in range(5)):
            continue
        rows.append(name)
        counts[1+len(set(component.values())-fixed)]+=1
assert len(rows)==len(set(rows))==753 and counts=={1:309,2:392,3:52}
print("bare score and parity roster:",len(rows),*[counts[i] for i in (1,2,3)])
print("ordered chart-name SHA-256:",sha256(('\n'.join(rows)+'\n').encode()).hexdigest())
