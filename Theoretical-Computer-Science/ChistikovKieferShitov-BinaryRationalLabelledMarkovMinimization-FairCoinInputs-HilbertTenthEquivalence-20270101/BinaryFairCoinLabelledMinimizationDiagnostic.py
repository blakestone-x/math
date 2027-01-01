from collections import defaultdict
from fractions import Fraction as F
from itertools import product
import random,json
def dyadic_codes(weights,b):
    lo=0; leaves={}
    for key,count in weights:
        hi=lo+count
        x=lo
        while x<hi:
            size=1
            while x%(2*size)==0 and x+2*size<=hi: size*=2
            ell=b-(size.bit_length()-1)
            pref=format(x//size,'0%db'%ell) if ell else ''
            assert pref not in leaves
            leaves[pref]=key;x+=size
        lo=hi
    assert lo==2**b
    assert all(not (x!=y and y.startswith(x)) for x in leaves for y in leaves)
    return leaves

def edge_chain(J,W,V,b,L,mode):
    p=len(J);q=len(J[0]);r=len(V);h=max(1,(p-1).bit_length());g=max(1,(q-1).bit_length())
    x=[format(i,'0%db'%h) for i in range(p)]
    y=[format(j,'0%db'%g) for j in range(q)]
    trans=defaultdict(list)
    def add(s,a,t,w=1):
        if w: trans[s].append((a,t,F(w)))
    root=('pre',0)
    for i,a in enumerate('1'+'0'*b):
        add(('pre',i),a,('pre',i+1))
    start=('pre',b+1)
    if mode=='fair':
        weights=[((i,j),int(J[i][j]*2**b)) for i in range(p) for j in range(q) if J[i][j]]
        leaves=dyadic_codes(weights,b)
        # sampler occurs within fixed zero prelude; initial 1, then b choices
        trans.clear()
        add(root,'1',('trie',''))
        for pref in {s[:d] for s in leaves for d in range(len(s))}:
            for a in '01':
                ch=pref+a
                if ch in leaves: add(('trie',pref),'0',('pad',ch,len(ch)),F(1,2))
                else:
                    assert any(s.startswith(ch) for s in leaves)
                    add(('trie',pref),'0',('trie',ch),F(1,2))
        for pref,(i,j) in leaves.items():
            for d in range(len(pref),b): add(('pad',pref,d),'0',('pad',pref,d+1))
            out=x[i]+'0'*L+y[j]+'0'
            for d,a in enumerate(out):
                s=('pad',pref,b) if d==0 else ('out',pref,d)
                t=('tail',) if d+1==len(out) else ('out',pref,d+1)
                add(s,a,t)
    else:
        pi=[sum(row) for row in W]
        for pref in {s[:d] for s in x for d in range(h)}:
            s=start if not pref else ('row',pref)
            mass=sum(pi[i] for i in range(p) if x[i].startswith(pref))
            for a in '01':
                ch=pref+a
                if len(ch)==h:
                    if ch in x:
                        i=x.index(ch)
                        for k in range(r): add(s,a,('hidden',k,0),W[i][k]/mass)
                elif any(z.startswith(ch) for z in x):
                    add(s,a,('row',ch),sum(pi[i] for i in range(p) if x[i].startswith(ch))/mass)
        for k in range(r):
            for d in range(L): add(('hidden',k,d),'0',('hidden',k,d+1))
            for j in range(q): add(('hidden',k,L),y[j][0],('suffix',y[j][1:]),V[k][j])
        for z in {yy[i:] for yy in y for i in range(1,g+1)}:
            if z: add(('suffix',z),z[0],('suffix',z[1:]))
            else: add(('suffix',''),'0',('tail',))
        assert len(trans)+1<=(L+1)*r+b+1+p*h+q*g+1
    add(('tail',),'1',('tail',))
    return trans,root,h,g

def state_chain(J,W,V,b,L,mode):
    # Derive state-labelled fair input from transition-labelled acyclic tree
    # by splitting each destination on incoming symbol, omitting initial edge.
    # Reduced upper construction is implemented directly.
    p=len(J);q=len(J[0]);r=len(V);h=max(1,(p-1).bit_length());g=max(1,(q-1).bit_length())
    x=[format(i,'0%db'%h) for i in range(p)]
    y=[format(j,'0%db'%g) for j in range(q)]
    if mode=='fair':
        E,root,_,_=edge_chain(J,W,V,b,L,'fair')
        start=(('trie',''),'1')
        trans=defaultdict(list); seen={start}; todo=[start]
        while todo:
            k=todo.pop();s,a=k
            for aa,t,w in E[s]:
                kk=(t,aa);trans[k].append((a,kk,w))
                if kk not in seen: seen.add(kk);todo.append(kk)
        return trans,start,h,g
    T=defaultdict(list);labels={}
    def add(s,a,t,w=1):
        if w: 
            assert s not in labels or labels[s]==a
            labels[s]=a;T[s].append((a,t,F(w)))
    pre='1'+'0'*b
    for i,a in enumerate(pre[:-1]): add(('p',i),a,('p',i+1))
    pi=[sum(row) for row in W]
    for a in '01':
        if any(z.startswith(a) for z in x): add(('p',b),pre[-1],('row',a),sum(pi[i] for i in range(p) if x[i].startswith(a)))
    for z in {s[:d] for s in x for d in range(1,h+1)}:
        mass=sum(pi[i] for i in range(p) if x[i].startswith(z))
        if len(z)==h:
            i=x.index(z)
            for k in range(r): add(('row',z),z[-1],('hid',k,0),W[i][k]/pi[i])
        else:
            for a in '01':
                zz=z+a
                if any(s.startswith(zz) for s in x): add(('row',z),z[-1],('row',zz),sum(pi[i] for i in range(p) if x[i].startswith(zz))/mass)
    for k in range(r):
        for d in range(L-1): add(('hid',k,d),'0',('hid',k,d+1))
        for j in range(q): add(('hid',k,L-1),'0',('suffix',y[j]),V[k][j])
    for z in {yy[i:] for yy in y for i in range(g)}:
        add(('suffix',z),z[0],('suffix',z[1:]) if len(z)>1 else ('final',))
    add(('final',),'0',('tail',));add(('tail',),'1',('tail',))
    assert len(T)<=L*r+b+1+p*h+q*g+2
    return T,('p',0),h,g

def law(T,start,n):
    for s,row in T.items(): assert sum(w for a,t,w in row)==1, (s,row)
    cur={(start,''):F(1)}
    for t in range(n):
        out=defaultdict(F)
        for (s,word),mass in cur.items():
            for a,tt,w in T[s]: out[tt,word+a]+=mass*w
        cur=out
    ans=defaultdict(F)
    for (s,word),w in cur.items(): ans[word]+=w
    return dict(ans)
rng=random.Random(20270101); fixtures=0; cylinders=0; cutchecks=0
for p,q,r in [(1,1,1),(2,2,1),(3,4,2),(5,3,3),(6,7,4)]:
  for t in range(4):
    U=[[F(1+rng.randrange(5),1+rng.randrange(4)) for k in range(r)] for i in range(p)]
    V0=[[F(1+rng.randrange(5),1+rng.randrange(4)) for j in range(q)] for k in range(r)]
    A=[[sum(U[i][k]*V0[k][j] for k in range(r)) for j in range(q)] for i in range(p)]
    import math
    D=math.lcm(*(a.denominator for row in A for a in row))
    C=[[int(D*a) for a in row] for row in A];total=sum(map(sum,C));b=total.bit_length();Q=2**b
    J=[[F(c,Q) for c in row]+[F(0)] for row in C]+[[F(0)]*q+[F(Q-total,Q)]]
    W=[[U[i][k]*sum(V0[k])*D/Q for k in range(r)]+[F(0)] for i in range(p)]+[[F(0)]*r+[F(Q-total,Q)]]
    V=[[a/sum(row) for a in row]+[F(0)] for row in V0]+[[F(0)]*q+[F(1)]]
    assert J==[[sum(w*v for w,v in zip(row,col)) for col in zip(*V)] for row in W]
    pp=p+1;qq=q+1;h=max(1,(pp-1).bit_length());g=max(1,(qq-1).bit_length());L=b+pp*h+qq*g+4
    n=1+b+h+L+g+1
    expected={'1'+'0'*b+format(i,'0%db'%h)+'0'*L+format(j,'0%db'%g)+'0'+'11':J[i][j] for i in range(pp) for j in range(qq) if J[i][j]}
    for fn in [edge_chain,state_chain]:
      for mode in ['fair','small']:
        T,start,hh,gg=fn(J,W,V,b,L,mode)
        if mode=='fair': assert all(w in (F(1,2),F(1)) for rows in T.values() for _,_,w in rows)
        out=law(T,start,n+2);assert out==expected
        # All positive states through last-zero layer must be disjoint.
        S={start};H=set()
        for time in range(n):
            assert not S&H;H|=S
            S={tt for s in S for a,tt,w in T[s] if w}
            cutchecks+=1
        assert not S&H
        cylinders+=len(out)
    fixtures+=1
print(json.dumps({'status':'PASS','fixtures':fixtures,'exact_cylinders':cylinders,'disjoint_layer_checks':cutchecks},sort_keys=True))
