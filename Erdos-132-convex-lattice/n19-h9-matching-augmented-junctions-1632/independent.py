from itertools import combinations
from collections import Counter
B=range(9); edges=list(combinations(B,2))
def eq(i,j,k,l):
    return len({i,j,k,l})<4 or (((k-i)%9<(j-i)%9)!=((l-i)%9<(j-i)%9))
def cross(e,f):return eq(*e,*f)
def diags(e,f):
    a,b,c,d=sorted(e+f)
    return {(a,c),(b,d)}
def branches(start,choices,ok):
    yield start
    for k,e in enumerate(choices):
        yield from branches(start|{e},[f for f in choices[k+1:] if ok(e,f)],ok)
stats=Counter();c=Counter();f4=Counter();f5=Counter()
E=lambda u,v:tuple(sorted((u,v)))
S6=set(range(6))
D=lambda i,*args:{(i+a)%6 for a in args}
def banned(occ,marks):
    for i in S6:
        m=D(i,1,4)
        if m&marks and D(i,-1,0,1,3)<=occ:return True
        if m<=marks and D(i,-1,0,1,2,4)<=occ:return True
    return False
for u,v in combinations(range(1,9),2):
 if not u<=v-u<=9-v:continue
 V=(0,u,v);C=[x for x in B if x not in V];cs=set(C)
 G0={E(C[j],C[j+3]) for j in range(3)}
 ex=[e for e in edges if not set(e)<=cs and all(cross(e,f) for f in G0)]
 for G in branches(G0,ex,cross):
    S=[[x for x in [(i+r)%9 for r in range(1,9)] if E(i,x) in G] for i in B]
    if any(cs.intersection(row[1:-1]) for row in S):continue
    idle={v for v in V if not S[v]}
    cand=[e for e in edges if e not in G and all(cross(e,f) or diags(e,f)<=G for f in G)]
    for M in branches(set(),cand,lambda e,f:cross(e,f) or bool(diags(e,f)&G)):
        n=len(M);k=sum(set(e)<=cs for e in M)
        if k not in [1,2] or n<6 or (n>=9 and len(idle)<2):continue
        q=sum(sum(E(v,i) in M for i in C)==2 for v in idle)
        J={}; good=True
        for v in V:
            if cs.intersection(S[v]):continue
            contacts={i for i,x in enumerate(C) if E(v,x) in M}
            if len(contacts)<2:continue
            fit=[i for i in range(6) if contacts==D(i,0,1)]
            if len(fit)!=1 or fit[0] in J:good=False;break
            J[fit[0]]=v
        if not good:continue
        mark={i for i in S6 if E(C[i],C[(i+2)%6]) in M};assert len(mark)==k
        for j in range(max(0,10-n),5):
          for occupied in map(set,combinations(S6,j)):
            if occupied&J.keys():continue
            near={v for v in V if any(0<(v-C[g])%9<(C[(g+1)%6]-C[g])%9 for g in occupied)}
            if any((not cs.intersection(S[v]) and w in near) or (not cs.intersection(S[w]) and v in near) for v,w in M|G if v in V and w in V):continue
            d=occupied|{i for i,v in J.items() if v in idle}
            stats[k,'initial']+=1
            if banned(d,mark):continue
            stats[k,'effective']+=1
            if any(banned(d|{i},mark) for i in J):continue
            H=occupied|J.keys()
            c[k,n,q,j,len(d),len(H)]+=1
            if k==2:continue
            h,=mark
            refl=len(H)==5 and (h+2)%6 not in H
            nam=lambda i:'XZOYTW'[(3-(i-h-2))%6 if refl else (i-h-2)%6]
            p=tuple(sorted(''.join(sorted((nam(x),nam(y)))) for x,y in combinations(J,2) if E(J[x],J[y]) in M|G))
            nams=''.join(sorted(nam(x) for x in H))
            if len(H)==4:
                assert not p;f4[nams]+=1
            else:
                assert nams=='OTWXZ' and p in [(),('OW',),('TZ',)]
                f5[p]+=1
for k in [1,2]:
 print("k",k,"before tests",stats[k,"initial"],"effective only",stats[k,"effective"])
 n=Counter()
 for (s,e,q,j,d,H),v in c.items():
    if s==k:n[e+j-10]+=v
 print("residual by e+j-10",sorted(n.items()))
print("k=1 by e,q,j,d,h",sorted((key[1:],v) for key,v in c.items() if key[0]==1))
print("k=1 four",sorted(f4.items()))
print("k=1 five by exceptional pairs",sorted(f5.items()))
