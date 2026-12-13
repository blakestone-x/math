import itertools
from math import floor
def add(A,B):
    return {(a+x,b+y) for a,b in A for x,y in B}
def power(A,n):
    T={(0,0)}
    for _ in range(n):T=add(T,A)
    return T
n=nt=0
for h in range(7,14,2):
 W={j:set() for j in range(h+1)}
 for a in itertools.product((0,1),repeat=h):
    W[sum(a)].add(sum(u*v for u,v in zip(a,a[1:]+a[:1])))
 for t in range(1,min(h,8)):
    for j in range(1+(h+t)//2,h+1):
       i=h+t-j
       assert W[j]==set(range(2*j-h,j+int(j==h)))
       for A,B,C,D,E in itertools.product([0,1,2],[0,1,2],[0,1,2,3],[(1,0),(0,1),(0,0)],[0,1]):
          U=[set(),{(0,2)},{(0,0),(0,1)}]
          S=U[A]|[set(),{(2,0)},{(1,1)},{(1,0)}][C]
          F={(0,0),(0,1),(0,2),(2,0)} | add({(1,0)},U[B])
          T={(0,2*E)}
          dp={(x*D[0],x*D[1],0) for x in W[j]}
          for _ in range(i):dp={(a+x,b+y,w+z) for a,b,w in dp for z,M in enumerate((T,S,F)) if z+w<t for x,y in M}
          truth={u for u in dp if u[0] and u[1]}
          calc=set()
          for w in range(t):
             for k in range(w//2+1):
                p=add(power(F,k),power(S,w-2*k))
                for a,b in p:
                   for x in W[j]:
                      aa=a+x*D[0];bb=b+x*D[1]+2*E*(i-w+k)
                      if aa and bb:calc.add((aa,bb,w))
          assert truth==calc
          n+=1;nt+=len(truth)
print(n,nt)
