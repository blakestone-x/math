from itertools import product
from collections import Counter
from fractions import Fraction as Q
# Jump data: vacant (selected row mask, leg mask indexed by left endpoint)
# or occupied (missing left arm mask, missing right arm mask).
def letters():
    for v,w in product(range(4), repeat=2):
        yield ('V',v,w)
        yield ('C',v,w)
def cost(x):
    return 2-x[2].bit_count() if x[0]=='V' else 1+x[1].bit_count()+x[2].bit_count()
def gain(x):
    return (x[1].bit_count() if x[0]=='V' else 2)-cost(x)
def name(x):
    if x[0]=='C':return 'C'+str(x[1].bit_count())+str(x[2].bit_count())
    tag='FAB'[cost(x)]+str(x[1].bit_count())
    return tag+('L' if x[1]==x[2] else 'R') if tag=='A1' else tag
def reverse(x):
    if x[0]=='C':return ('C',x[2],x[1])
    return ('V',x[1],(x[2]>>1)+2*(x[2]&1))
def forbidden(x,y,ff,E):
    # x enters a K_2 and y leaves it.
    if x[0]=='V' and y[0]=='V':
        nx=x[1].bit_count();ny=y[1].bit_count()
        if nx==2 and ny and x[2]:return True
        if nx==2 and x[2]==3 and y[2]:return True
        if nx==2 and x[2] and y[2]==3:return True
        if x[2]==y[2]==3 and ny and (nx or ff):return True
        if y[2]==3 and ny and x[1]&(~x[2]):return True
    if x[0]=='C' and not x[2]:
        if y[0]=='V':
            if y[2]==3 and y[1] or y[2] and y[1]==3:return True
        elif not y[1] and (not x[1] and not y[2] or E==4 and (not x[1] or not y[2])):return True
    return False
def ca(x,y):
    return x[0]=='C' and not x[2] and y[0]=='V' and y[1] in (1,2) and y[2]==y[1]
def test(h,second,extra):
    budget=12-2*h
    K=set(range(h))-{0,second}
    allowable=[]
    for j in range(h):
        lim=[]
        for x in letters():
            if cost(x)>budget: continue
            if x[0]=='V' and x[2]==3:
                if x[1]==3 and not {j,(j+1)%h}<=K:continue
                if x[1] and not extra and j in (0,h-1):continue
            lim.append(x)
        allowable.append(lim)
    cases=Counter()
    def rec(w,e,s):
        j=len(w)
        if s+2*(h-j)<3+extra:return
        if j<h:
            for x in allowable[j]:
                if e+cost(x)<=budget:
                    rec(w+(x,),e+cost(x),s+gain(x))
            return
        cases['budget']+=1
        hits=False
        for i in K:
            ff=h==5 or (not extra and i==2)
            l,r=w[i-1],w[i]
            for x,y in ((l,r),(reverse(r),reverse(l))):
                if forbidden(x,y,ff,e):return
                if ca(x,y):hits=True
        assert h==4 and not extra and second in (1,3)
        arr=w if second==1 else tuple(reverse(x) for x in w[::-1])
        tags=tuple(map(name,arr))
        if hits:
            assert tags[0] in ('A2','C00') and tags[3]=='C00'
            assert tags[1:3] in (('C00','A1L'),('C00','A1R'),('F1','A1R'))
        else:
            assert tags[0] in ('A2','C00') and tags[1:]==('C00','F0','C00')
        cases[tags]+=1
    rec((),0,0)
    return cases
full=Counter()
for h in (4,5):
    for second in range(1,h):
        for extra in range(2):
            c=test(h,second,extra)
            print(h,second,extra,c['budget'],sum(c.values())-c['budget'])
            full.update(c)
print("all raw masks",full.pop('budget'))
for w in sorted(full):print(' '.join(w),full[w])
assert len(full)==8
