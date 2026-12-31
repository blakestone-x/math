from itertools import product
A=[1,2,3];B=[4,5,6];C=[7,8,9];H,M,Q=10,11,12
def rules(a,b):
 x,y,z=a;u,v,w=b
 return [(z,x,y,u),(y,v,u,w),(x,y,z,v),(z,w,v,u),(y,z,x,w),(x,u,w,v)]
AB=rules(A,B);BC=rules([B[2],B[1],B[0]],C) # relabel a3'=b1,a1'=b3,a2'=b2
# source phase generator for arbitrary a,b
def word(a,b,i,j):
 x,y,z=a;u,v,w=b
 middle=[(x,u),(x,y,u),(x,y,v,u),(x,y,z,v,u),(x,y,z,w,v,u),(x,y,z,x,w,v,u)]
 return (z,)+(x,y,z)*i+middle[j]+(w,v,u)*i+(w,)
# 5+1 transition exact on representative lengths and no nontrivial Y-to-Y.
def out(x,y):
 for k in range(1,len(y)):
  for l in range(k+1,len(y)):
   uv=y[:k]+y[l:]
   for t in range(len(x)-len(uv)+1):
    if x[t:t+len(uv)]==uv:yield x[:t]+y+x[t+len(uv):]
assert all(not set(out(x,y)) for x in AB for y in AB)
assert all(not set(out(x,y)) for x in BC for y in BC)
for i,j in product(range(8),range(6)):
 old=(H,)+word(A,B,i,j)+(Q,)
 expected=(H,)+word(A,B,i+(j==5),(j+1)%6)+(Q,)
 assert set(z for y in AB for z in out(old,y))=={expected}
print('six-state generator transitions and closed rule sets: exact')
D=[(1,M,4),(1,M,4,6,5)]
assert set(z for x in AB for y in D for z in out(x,y))=={D[1]}
assert all(not set(out(x,y)) for x in D for y in D)
assert all(not set(out((H,1)+ (M,)+word([6,5,4],C,i,j)+(Q,), y)) for i,j,y in product(range(8),range(6),D) if True) # all productive lock insertions into a merged prefix are absent here
rank={H:0,**{a:1 for a in A},M:2,**{b:3 for b in B},**{c:4 for c in C},Q:5}
def ordered(w):
 return all(rank[x]<=rank[y] for x,y in zip(w,w[1:])) and all(w.count(marker)<=1 for marker in (H,M,Q))
def counts(w):return tuple(sum(s in X for s in w) for X in (A,B,C))
def check(Bound=30):
 base=AB+BC+[(H,3,1,4,6,Q),(M,4,6,7,9,Q),D[0]]
 seen=set(base);work=list(base);pairs=0
 while work:
    x=work.pop()
    for y in list(seen):
      for a,b in ((x,y),(y,x)):
       pairs+=1
       for z in out(a,b):
        if len(z)<=Bound and ordered(z) and z not in seen:
         seen.add(z);work.append(z)
 Hgen={(H,)+word(A,B,i,j)+(Q,) for i,j in product(range(Bound),range(6))}
 Dgen={(M,)+word([6,5,4],C,i,j)+(Q,) for i,j in product(range(Bound),range(6))}
 diag=[]
 for w in seen:
    if w in AB+BC+D or w in Hgen or w in Dgen:continue
    assert w[0]==H and w[-1]==Q and M in w,w
    a,b,c=counts(w)
    assert a<=b+1,w
    if c:
        assert w[w.index(M):] in Dgen and abs(b-c)<=1,w
        if a==b==c:diag.append(a)
 for i in range(Bound):
    a=2+3*i
    if 3*a+3<=Bound:assert a in diag
 print('restricted closure bound',Bound,'words',len(seen),'ordered pair checks',pairs,'diagonal sizes',sorted(set(diag)))
check(30)
check(42)
