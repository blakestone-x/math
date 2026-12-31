import sympy as s
a,b,c,t,k,u,v,r,A,C,w=s.symbols('a b c t k u v r A C w', integer=True)
def Q(a,b):return a*b-b*(b+1)/2
def KO(a,b,c):return Q(a,b)+c*(a+b)-c*(c+1)
def TO(a,b,c):return c*(Q(a,b)-a*(c+1)/2+(c+1)*(c+2)/6)
def KD(a,b,c):return Q(a,b)+c*(a+b-2)
def TD(a,b,c):return c*(Q(a,b)-a+1)
P=[]
def ck(x,y):
 assert s.expand(x-y)==0,(s.factor(x-y),x,y)
 P.append(1)
# O B vs G
X=(a,c,c);Y=(a+1-t,c+t,c-1)
dk=KO(*Y)-KO(*X)
ck(dk,(t-1)*a+3*c-2*c*t+t/2-3*t*t/2-1)
# conditional T equality identity modulo dk
ck(TO(*Y)-TO(*X)-(c-1)*dk,(c-1)*(a-(5-t)*c/2+1))
# O A parallels
for X,Y,z in [((r,r,r-1),(r+2,r-1,r-2),3*(r-2)),((r,r,r-1),(r+1,r,r-2),2*(r-2)),((r,r,r),(r+2,r-1,r-1),3*r-3),((r,r,r),(r+3,r-1,r-2),5*r-9),((r,r,r),(r+2,r,r-2),4*r-6),((r,r,r),(r+1,r+1,r-2),3*r-6)]: ck(KO(*Y)-KO(*X),z)
# D B fixed b
X=(a,b,c);Y=(a+c-w,b,w)
ck(KD(*Y)-KD(*X),(w-c)*(a-w-2))
ck((TD(*Y)-TD(*X)).subs(a,w+2),(b-1)*(w-c)*(2-b)/2)
# D G vs B
X=(a,k+1+u,k);Y=(a+u-v,k+1,k+v)
ck((TD(*X)-TD(*Y))/k,(u-v)*(a-(k+3)/2)-(k+u)*u/2-(k+v)*(u-v))
dk=KD(*Y)-KD(*X)
ck(dk,(v-u)*a+(k+1)*(u-v)+u*(2*k+3)/2+u*u/2+v*(u-1)-v*v)
assert s.simplify(dk.subs(a,(3*k+3)/2+v+u*(k+u)/(2*(u-v)))-(u+v*(k-1)/2))==0
P.append(1)
# D A vs G/B
X=(k+2,k+2,k+v);Y=(k+3+v-u,k+1+u,k)
ck((TD(*Y)-TD(*X))/(k/2),k*(2+v-2*u)+u*(3+2*v-3*u)-v)
ck((KD(*X)-KD(*Y)).subs({u:2,v:2}),k+2)
Y=(k+3+v-w,k+1,k+w)
ck((TD(*Y)-TD(*X))/(k/2),k*(2+v-w)+w*(3+2*v-2*w)-v)
# cross
X=(A,r,r);Y=(A-v,r,r+v)
ck(KD(*Y)-KO(*X),r*(r-1)+v*(A-r-2-v))
Y=(r+1,r+1,A-2)
ck(TD(*Y)-TO(*X),r*(r-1)*(r-2)/3)
X=(r+1,r,r)
for Y,z in [((r+2,r,r-1),r*(r-1)),((r+1,r+1,r-1),r*(r-2))]:ck(KD(*Y)-KO(*X),z)
X=(r+1,r,C);Y=(C+2,r,r-1)
ck(KO(*Y)-KD(*X),-(r-1)*(r-2))
X=(r+1,r,r);Y=(r+1,r+1,r-1)
ck(KD(*X)-KO(*Y),(r-1)**2+1)
# cross final generic O vs D B
X=(A,r,C);Y=(a,A+C+1-a,r-1)
q=(C+1)*A-C+(r*r-5*r+2)/2
ck(KD(*X)-KO(*Y),q-Q(*Y[:2]))
aexpr=C+2*A/r+(4*r*r-14*r+6)/(3*r)
assert s.simplify((TO(*Y)-TD(*X)-(r-1)*(Q(*Y[:2])-q)).subs(a,aexpr))==0
P.append(1)
Y=(A,C+1,r-1)
ck(KO(*Y)-KD(*X),(-C*C-C-r*r+5*r-4)/2)
Y=(C+2,C+2,r-1)
ck(KO(*Y)-KD(*(C+3,r,C)),(-C*C-3*C-r*r+5*r-6)/2)
print('PASS',len(P),'symbolic equalities')

