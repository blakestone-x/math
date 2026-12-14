from collections import Counter
from fractions import Fraction as F
from math import factorial

D=F('1.194'); psi=F('.578'); tau=F('.4058'); rt3=F('1.73205')
def clo(x): return 1-x*x/2+x**4/24-x**6/720
assert rt3**2<3 and (1+rt3/13+F(1,169))>F('1.0673')**2
assert clo(psi)>1/D and clo(tau)>(1+1/D)/2
assert F('4.898')**2<24 and 2*psi+F('4.898')*tau>F(22,7)
assert F('.219')**2+rt3*F('.219')>D*D-1
assert 2*D*F('.0015')<F(1,256) and 2*D*F('.032')<F(1,13)
assert D+2*F('.219')<rt3 and F('1.4142')**2<2
assert D+3*F('.219')/F('1.4142')<rt3
assert F('1.572')**13/factorial(13)<F(1,2**23)

def rev(x,k):
    return sum(((x>>i)&1)<<(k-1-i) for i in range(k))
def step(s,m):
    return (rev(s&31,5)|((s&32)<<1)|((s&64)>>1),rev(m&15,4)|(m&48))
small=set()
normal=set()
hist=Counter()
for S in range(128):
  for M in range(64):
    t=step(S,M)
    if t<(S,M): continue
    if S.bit_count()+M.bit_count()>=12:
      small.add(min((S,M),t))
    if not S&31 or min(S.bit_count()+M.bit_count()-8,14-S.bit_count())<1:
      continue
    edge=[[] for _ in range(6)]
    def join(i,j,b):
      edge[i].append((j,b));edge[j].append((i,b))
    for i in range(4):
      if M>>i&1:join(i,i+1,1)
    for i in range(5):
      if S>>i&1:join(i,5,0)
    comp={};bits={};fixed=set()
    for a in range(6):
      if a in comp: continue
      comp[a]=a;bits[a]=0;queue=[a]
      for b in queue:
        for c,k in edge[b]:
          if c in comp:
            if bits[c]!=bits[b]^k: fixed.add(a)
          else:
            comp[c]=a;bits[c]=bits[b]^k;queue.append(c)
    if any((not M>>i&1) and ((comp[i]==comp[i+1] and bits[i]!=bits[i+1]) or
                             (comp[i] in fixed and comp[i+1] in fixed)) for i in range(4)):
      continue
    normal.add((S,M));hist[len(set(comp.values())-fixed)+1]+=1
assert len(small)==9 and len(normal)==240 and hist=={1:120,2:112,3:8}
print('small bare mask representatives:',sorted(small))
print('normal bare rows and dimensions:',len(normal),sorted(hist.items()))
print('all exact scalar guards pass')
