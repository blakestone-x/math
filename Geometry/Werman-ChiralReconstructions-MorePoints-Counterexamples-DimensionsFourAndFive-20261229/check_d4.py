from fractions import Fraction as F
from itertools import combinations
e=F(1,1000)
l=[list(map(F,x)) for x in [(1,0),(0,1),(2,3),(-1,4),(3,-2),(-5-e,-6-e),(e,e)]]
a=list(map(F,[3,-1,-5,4,2,-1,-2]))
b=list(map(F,[3,-4,2,3,-2,-3,-F(501,500)]))
r=list(map(F,[F(501,500),F(501,500),1,1,1,1,-1]))
Ug=[l[i]+[a[i]] for i in range(7)]
Bg=[l[i]+[b[i]] for i in range(7)]
Vg=[[r[i]*x for x in Bg[i]] for i in range(7)]
U=[[-14,-65,11,8,0,0,0],[-6,43,-9,0,8,0,0],
   [12002,12001,4001,0,0,4000,0],[1]*7]
V=[[13000,8500,-5511,2004,0,0,0],[-31000,-20500,9519,0,4008,0,0],
   [8003000,6002500,6012501,0,0,4008000,0],[1]*7]

def rank(A):
    A=[list(map(F,x)) for x in A];k=0
    for j in range(len(A[0])):
        p=next((i for i in range(k,len(A)) if A[i][j]),None)
        if p is None:continue
        A[k],A[p]=A[p],A[k];v=A[k][j];A[k]=[x/v for x in A[k]]
        for i in range(k+1,len(A)):
            t=A[i][j]
            if t:A[i]=[x-t*y for x,y in zip(A[i],A[k])]
        k+=1
        if k==len(A):break
    return k
def dot(x,y):return sum(a*b for a,b in zip(x,y))
def det2(x,y):return x[0]*y[1]-x[1]*y[0]
def det3(M):
    a,b,c=M
    return a[0]*det2(b[1:],c[1:])-a[1]*det2([b[0],b[2]],[c[0],c[2]])+a[2]*det2(b[:2],c[:2])
def sign(x):return '+' if x>0 else '-' if x<0 else '0'

assert all(det2(l[i],l[j]) for i,j in combinations(range(7),2))
assert all(sum(col)==0 for M in (Ug,Vg) for col in zip(*M))
assert all(det3([M[i] for i in I]) for M in (Ug,Vg) for I in combinations(range(7),3))
assert rank([l[i]+[a[i],b[i]] for i in range(7)])==4
for image,g in ((U,Ug),(V,Vg)):
    assert rank(image)==4 and image[-1]==[1]*7
    assert all(dot(row,col)==0 for row in image for col in zip(*g))
patterns=[]
for i in range(7):
    q=[det2(l[i],l[k]) for k in range(7)]
    assert q[i]==0 and all(q[k] for k in range(7) if k!=i)
    if i==6:w=q
    else:
        h=0 if l[i][0] else 1
        v=[b[k]-b[i]*l[k][h]/l[i][h] for k in range(7)]
        assert v[i]==0 and v[6]
        w=[q[k]-2*q[6]*v[k]/v[6] for k in range(7)]
    rw=[r[k]*w[k] for k in range(7)]
    assert list(map(sign,q))==list(map(sign,rw))
    assert all(dot(row,q)==0 for row in U)
    assert all(dot(row,rw)==0 for row in V)
    patterns.append(''.join(map(sign,q)))
assert patterns==['0+++--+','-0-+-+-','-+0+-+-','---0-+-','++++0-+','+---+0+','-+++--0']

t=[1-e,1-e,1,1,1,1,2]
X0=[]
for j in range(2,6):
    row=[F(0)]*7;row[j]=1;row[0]=-l[j][0];row[1]=-l[j][1];X0.append(row)
X0.append(t)
X=[[x/t[j] for j,x in enumerate(row)] for row in X0]
Y2=[[x*r[j] for j,x in enumerate(row)] for row in V]
P=[]
for Y in (U,Y2):
    camera=[[F(row[j])-F(row[6])/2 for j in range(2,6)]+[F(row[6])/2] for row in Y]
    assert rank([row[:4] for row in camera])==4
    for row,img in zip(camera,Y):
        assert all(dot(row,col)==z for col,z in zip(zip(*X0),img))
        assert all(dot(row,col)==F(z)/t[j] for j,(col,z) in enumerate(zip(zip(*X),img)))
    P.append(camera)
assert X[-1]==[1]*7 and rank(X0)==5 and rank(P[0]+P[1])==5
assert all(rank([[row[j] for j in I] for row in X])==5 for I in combinations(range(7),5))

F0=[[0,-1,0],[1,0,0],[0,0,0]]
H=[[-22879522406445714,6963913366458314,-8912025489769726],
   [0,10537707541088400,4761094630935226],
   [16520686001842489,-8482875040329204,5948985580825]]
M=[[Ug[i][p]*Bg[i][q] for p in range(3) for q in range(3)] for i in range(7)]
f0=sum(F0,[]);hh=sum(H,[])
assert rank(M)==7 and rank([f0,hh])==2
assert all(dot(row,f0)==dot(row,hh)==0 for row in M)
def pencil(t):return det3([[F0[i][j]+t*H[i][j] for j in range(3)]for i in range(3)])
C=det3(H)
A=(pencil(1)-pencil(-1))//2-C
B=(pencil(1)+pencil(-1))//2
assert det3(F0)==0 and pencil(2)==2*A+4*B+8*C
assert A==5948985580825 and B==-3098379056996936092304460968460
assert C==1173766122720627050952339096504268659359205414740
assert B*B-4*A*C==-18330918176466288029544500625408039802620674988114494550670400
assert C!=0 and B*B-4*A*C<0
print("d=4 generic images, all seven Radon agreements, explicit finite scene/cameras, unique real singular pencil: PASS")

