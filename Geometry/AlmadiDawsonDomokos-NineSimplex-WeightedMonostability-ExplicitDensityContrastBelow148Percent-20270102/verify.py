from fractions import Fraction as Q
from math import comb
b=[(Q(-65045,4),Q(8188193,8)),(406202,212114),(325372,-84747),
   (210222,-200956),(120384,-242500),(59588,-254053)]
b += [(-x,z) for x,z in b[1:5]]
a=[Q(1,11)]*2+[Q(9,88)]*8
assert sum(a)==1 and all(t>0 for t in a)
assert tuple(sum(a[i]*b[i][k] for i in range(10)) for k in range(2))==(0,0)
p=[-1,0,1,2,3,4,0,6,7,8]
dot=lambda x,y:sum(a*b for a,b in zip(x,y))
margin=[dot(b[i],b[p[i]])-dot(b[i],b[i]) for i in range(1,10)]
assert margin==[Q(2024120711,4),1141739593,854167496,740637792,687637739,
                Q(54866938891,4),1141739593,854167496,740637792]
assert min(margin)>2
norm=[dot(x,x) for x in b]
assert norm[0]==Q(67063428013349,64)
assert max(norm[1:])==209992413800 and norm[0]-max(norm[1:])>2
z=Q(1,5)
def moment(m):
    return 72*sum(Q((-1)**j*comb(7,j),m+2+j)*z**(m+2+j) for j in range(8))
F0,F1=moment(0),moment(1)
assert F0==Q(1101157,1953125) and F1==Q(3146489,48828125)
c=Q(9765625,20446471)
assert (Q(1,5)+c*F1)/(1+c*F0)==Q(2,11)
assert 1+c==Q(30212096,20446471)<Q(37,25)
print("PASS weighted balance, strict margins, root dominance, density ratio")
