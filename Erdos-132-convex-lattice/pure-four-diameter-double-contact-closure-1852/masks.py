pairs=lambda s:{tuple(map(int,s[i:i+2])) for i in range(0,len(s),2)}
def pair(i,j):return tuple(sorted((i,j)))
def code(e):return ''.join(str(i)+str(j)for i,j in sorted(e))
G={(0,4),(1,5),(2,6),(3,7)}
def iterate():
 for row in """01072356 0305162527 16
01072356 0305162536 16
01072356 0314162527 16
01072356 0314162536 16
01072356 0314162736 16
01072356 0314252736 16
01072356 0316252747 16
01072356 0316253647 16
01072356 1416252736 16
01072356 1416252747 16
01072356 1416253647 16
01234567 0305162527 16
01234567 0305162536 8
01234567 0305162547 8
01234567 0305162747 8
""".splitlines():
  j,m,n=row.split()
  yield pairs(j),pairs(m)
def seq(j,m):
 for i in range(8):
  for d in(1,-1):
   W=[(i+d*x)%8 for x in range(8)]
   def lab(e):return {pair(W.index(a),W.index(b)) for a,b in e}
   yield ''.join(map(str,W)),lab(j),lab(m)
def classify(j,m):
 for w,J,M in seq(j,m):
  if {(0,5),(1,4)}<=M and {(0,1),(2,3),(3,4)}<=J and len({(0,3),(4,7)}&M)==1:
   six=(0,1,3,4,5,7)
   mode=3 if (0,3) in M else 4
   marks={(0,4),(1,3),(0,2) if mode==3 else (3,5)}
   break
 else:
  for w,J,M in seq(j,m):
   if (0,1) in J and J&{(4,5),(5,6)} and M&{(0,5),(1,4),(1,6),(2,5)}=={(0,5),(1,6),(2,5)}:
    six=(1,2,4,5,6,0)
    mode=0 if (4,5) in J else 1
    marks={(0,4),(1,3),(3,5)}
    break
  else: raise AssertionError("unassigned")
 def cut(g):return {pair(six.index(a),six.index(b))for a,b in g if a in six and b in six}
 assert cut(G)=={(0,3),(1,4),(2,5)}
 assert cut(M)==marks
 if mode<2:
  assert {(0,5),(2,3) if mode==0 else (3,4)}<=cut(J)
 else:
  assert {(0,1),(2,3)}<=cut(J) and (2,3) in J and 2 not in six
 if mode==1:
  assert (0,3) in M and 3 not in six
  assert all(pair(3,j) not in (M|G) for j in six[:-1])
 return mode,w,''.join(w[i] for i in six)
from collections import Counter
c=Counter()
for j,m in iterate():
 t,w,s=classify(j,m)
 print(code(j),code(m),'mode',t,'word',w,'BPYFQA',s)
 c[t]+=1
print('by mode',sorted(c.items()))
