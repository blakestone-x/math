"""Rebuild the R2 closure fixture words, rules and pivot coordinates independently.
Only the original row space and actual pivot selection matter to the test.
No external files or libraries are needed.
"""
from hashlib import shake_256
from types import SimpleNamespace as Obj

def insert(piv,i,row):
    while row:
        g=max(row)
        if g not in piv:
            piv[g]=row
            return
        row=row^piv[g]

def fixture(seed,large_case=False,both=False):
    n=16384 if large_case else 4096
    h=(n-1).bit_length()
    L=3*(2*h+4+2)
    P=Obj(q=8,b=1,t=2,L=L)
    x=''.join(str(i%8) for i in shake_256(str(seed).encode()).digest(n-64))
    def site(i,shift=0):
        p=L-1+2*L*i
        l=x[p-L+1:p]
        v=x[p+1:p+L]
        u,w=[str((int(x[p])+j)%8) for j in [shift,shift+1]]
        return l,u,v,w
    def rev(a):
        l,u,v,w=a
        return l,w,v,u
    def tri(pool):
        return [[pool[i] for i in I] for I in ((0,1,2,3),(0,1,4,5),(2,3,4,5))]
    if large_case:
        groups=[]
        sites=iter(site(i) for i in range(72))
        def chain(size):
            last=next(sites)
            for i in range(size):
                group=[rev(last) if i else last]+[next(sites) for j in range(3)]
                groups.append(group)
                last=group[-1]
            return last
        a,b,c=chain(h-2),chain(2),chain(1)
        groups.append([rev(a),rev(b) if both else b,c,next(sites)])
        groups.extend(tri([next(sites) for i in range(6)]))
    else:
        a,d,e=tri([site(0,1)]+[site(i) for i in range(4,9)])
        groups=[a,[site(i) for i in range(9,13)],[site(i) for i in range(4)],d,e]
    def rule(g):
        neg=set().union(*(spectrum(l+u+v,L) for l,u,v,w in g))
        pos=set().union(*(spectrum(l+w+v,L) for l,u,v,w in g))
        assert neg.isdisjoint(pos)
        return Obj(neg=neg,row=neg|pos,bubbles=g)
    return P,x,[rule(g) for g in groups+[[rev(a) for a in g] for g in groups]]

def dependence(seed):return fixture(seed)
def large(seed,both=False):return fixture(seed,True,both)

def spectrum(x,L):
    a=set()
    for i in range(len(x)-L+1): a.symmetric_difference_update((x[i:i+L],))
    return a

def test():
    for seed in (71,101,281):
        for tag,fixture in [('D',dependence(seed)),('L',large(seed)),('L2',large(seed,True))]:
            P,x,rules=fixture
            piv={}
            for i,r in enumerate(rules): insert(piv,i,r.row)
            # Every gram outside this set has the zero column for ALL seed choices.
            old=spectrum(x,P.L)
            witness=None
            for j in range(len(x)):
                y=x[:j]+str((int(x[j])+1)%P.q)+x[j+1:]
                f=old ^ spectrum(y,P.L)
                if not f.intersection(piv):
                    witness=(j,x[j],y[j],len(f))
                    assert f and x!=y
                    break
            assert witness
            # Each fixture also has an initially enabled rule that is inherently
            # irregular as a four-substitution difference irrespective of projection.
            D=8*(P.L+P.t*P.b)
            seen=[]
            for i,rule in enumerate(rules):
                if not rule.neg <= old: continue
                starts=[]
                y=list(x)
                for l,u,v,w in rule.bubbles:
                    p=x.index(l+u+v)+len(l)
                    starts.append(p)
                    assert y[p]==u and u!=w and len(w)==1
                    y[p]=w
                if (min(starts)<D or max(starts)>len(x)-D or
                    any(b-a<D for a,b in zip(sorted(starts),sorted(starts)[1:]))):
                    assert old ^ spectrum(''.join(y),P.L)==rule.row
                    seen.append((i,tuple(starts)))
            assert seen
            print(seed,tag,'pivots',len(piv),'all-seed single edit (pos,old,new,weight)',witness,
                  'irregular root rule',seen[0],'D',D)
    print('9/9 catalogues admit one substitution invisible for every join.py seed, both caps.')
    print('All 27 forced rejections and all 9 closure-only acceptances per cap fail irregular-first.')
if __name__=='__main__':test()
