"""Exactly seven diameter endpoints on a strict nonagon; nine or more marks."""
from itertools import combinations
from collections import Counter
import sys

H=range(9)
edges=list(combinations(H,2))
D9=[tuple((k+s*i)%9 for i in H) for k in H for s in (1,-1)]

def show(E):return ''.join(str(i)+str(j) for i,j in sorted(E))
def perm(E,v):
    return tuple(sorted(tuple(sorted((v[i],v[j]))) for i,j in E))

def diagonal(e,f,G,need):
    if set(e)&set(f):return True
    a,b,c,d=sorted(e+f)
    diag={(a,c),(b,d)}
    return e in diag or len(diag&G)>=need

def graphs(G,tail):
    A={i for e in G for i in e}
    if len(A)==7 and tuple(sorted(G))==min(perm(G,v) for v in D9):
        yield G,A
    for k,e in enumerate(tail):
        after=[f for f in tail[k+1:] if diagonal(e,f,set(),1)]
        yield from graphs(G|{e},after)

def marks(G):
    cand=[e for e in edges if e not in G and all(diagonal(e,f,G,2) for f in G)]
    auto=[v for v in D9 if perm(G,v)==tuple(sorted(G))]
    for n in range(9,len(cand)+1):
        for U in combinations(cand,n):
            if not all(diagonal(e,f,G,1) for e,f in combinations(U,2)):continue
            if U==min(perm(U,v) for v in auto):yield set(U)

def decode(s,v):
    return {tuple(sorted([v[int(i)],v[int(j)]])) for i,j in zip(s[::2],s[1::2])}

def classify(G,A,M):
    U={e for e in M if set(e)<=A}; T=set(H)-A
    if len(U)>=6:return 'prior',()
    assert len(M)==9
    assert (tuple(sorted(T)) in M)==(len(U)==4)
    k=lambda i,j:tuple(sorted((i,j)))
    n=lambda i: {sum(f)-i for f in M if i in f}
    data=[]
    for t in sorted(T):
        b,p=sorted(n(t)&A)
        j=sorted(A); f=j[(sum(i<t for i in j)-1)%7]; q=j[sum(i<t for i in j)%7]
        if j[(j.index(b)+1)%7]!=p:b,p=p,b
        assert j[(j.index(b)+1)%7]==p
        assert (t-b)%9>(p-b)%9
        assert len({b,p,f,q})==4
        assert k(b,f) in G and k(p,q) in G
        c=int(k(b,q) in M)+int(k(p,f) in M)
        data.append((c,b,p,f,q,t))
    if data[0][1:3]==data[1][3:5] and data[0][0]==2:
        assert data[1][1:3]==data[0][3:5] and data[1][0]==2
        return 'opposed',data
    choices=[]
    for c,b,p,f,q,t in data:
        if c!=2:continue
        assert k(b,p) not in G|M and k(f,q) not in G|M
        start=[b,p,f,q,t]
        steps=[]
        for _ in range(4):
            pool=[]
            for v in sorted(set(H)-set(start)):
                hit=[j for j in start if k(v,j) in M|G]
                if len(hit)>=2:pool.append((v,*hit[:2]))
            if not pool:break
            steps.append(min(pool))
            start.append(min(pool)[0])
        if len(steps)==4:choices.append((start[:5],steps))
    if not choices:
        if max(row[0] for row in data)<2:
            assert data[0][1:3]==data[1][3:5] and data[1][1:3]==data[0][3:5]
            assert data[0][0]==data[1][0]
            return 'no-full'+str(data[0][0]),data
        assert len(G)==4
        return 'four',data
    return 'solve',min(choices)

def find(g,m):
 hit=lambda s,a,b:''.join(sorted([a,b])) in [s[j:j+2] for j in range(0,len(s),2)]
 for a in combinations('012345678',6):
   if not all(hit(g,a[i],a[i+3]) for i in range(3)): continue
   if sum(hit(m,a[i],a[(i+2)%6]) for i in range(6))!=5:continue
   idx=next(i for i in range(6) if not hit(m,a[i],a[(i+2)%6]))
   e=''.join(a[(idx+i-1)%6] for i in range(6))
   for X in sorted(set('012345678')-set(g)):
    for i in [1,2,4,5]:
        B,P,F,Q=[e[(i+k)%6] for k in (0,1,3,4)]
        if hit(m,X,B) and hit(m,X,P) and (int(X)-int(F))%9 < (int(Q)-int(F))%9:
          yield i,e,X


modes=['0205141636','0205142536','0214162536']
pairs=[['12','02','10','06','16','14','24']]*2+[
       ['12','45','02','46','01','56','06','16','05','25','41','42']]

def chart(G,A,M):
    T=set(H)-A
    assert len(T)==2 and tuple(sorted(T)) not in M
    choices=[]
    for step in (1,-1):
        for offset in range(7):
            # w is the tuple of original vertices in local order.
            w=tuple(sorted(A)[(offset+step*k)%7] for k in range(7))
            name=lambda E:show({tuple(sorted((w.index(i),w.index(j))))
                                 for i,j in E if i in A and j in A})
            if name(G)!='03041526':continue
            m=name(M)
            data=[]
            for t in T:
                z={i for i in range(7) if tuple(sorted((w[i],t))) in M}
                assert len(z)==2
                i,=[i for i in z if (i+1)%7 in z]
                assert i!=3
                k=i+4 if i<3 else i-4
                assert 0 < ((t-w[k])*step)%9 < ((w[(k+1)%7]-w[k])*step)%9
                c=sum(tuple(sorted((w[a%7],w[b%7]))) in M
                      for a,b in [(i,k+1),(i+1,k)])
                assert c in [1,2]
                data.append((c,i,t))
            choices.append((m,sorted(data),w,step))
    m,data,w,step=min(choices)
    mode=modes.index(m)
    for c,i,t in data:
        assert (c==2)==(i%4!=(0 if mode==2 else 1))
    pair=''.join(str(i) for c,i,t in data)
    assert pair in pairs[mode]
    return mode,pair,step,''.join(map(str,w)),''.join(str(t) for c,i,t in data)

ct=Counter()
found=[[],[],[]]
print("G M mode pair step active-order inactive-order")
for G,A in graphs(set(),edges):
 for M in marks(G):
  kind,_=classify(G,A,M)
  if kind not in ['four','no-full1','no-full0']:continue
  if kind!='four':ct[kind]+=1;continue
  if list(find(show(G),show(M))):ct['orbit']+=1;continue
  r=chart(G,A,M)
  found[r[0]].append(r[1])
  print(show(G),show(M),*r)
assert found==pairs
assert ct==Counter({'no-full1':8,'no-full0':4,'orbit':12})
print('removed',sorted(ct.items()))
for mode,ps in enumerate(found):print('mode',mode,*ps)
