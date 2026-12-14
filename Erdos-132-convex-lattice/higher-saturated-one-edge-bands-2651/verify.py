from fractions import Fraction as Q

rows=[
(4,Q(17,16),Q(132,125),Q(49,64),Q(823,1000),Q(949372,10**6),Q(337915,10**6),Q(398078,10**6)),
(5,Q(1039,1000),Q(517,500),Q(79,100),Q(839,1000),Q(968080,10**6),Q(271409,10**6),Q(320929,10**6))]
T=lambda x:x+x**3/6+3*x**5/40+5*x**7/112
for k,D,Dm,L,U,H,A,B in rows:
 P=D*D-1
 assert H*H>1-L*P
 assert A*A<1-1/(D*D)
 assert B*B<1-((1+H)/(2*D))**2
 print('packing',k,2*(T(A)+(k-1)*T(B))-Q(22,7))
 assert 2*(T(A)+(k-1)*T(B))>Q(22,7)
 assert 1<Dm<D and L<U<1
 c=lambda z:(z+1)*(1-U*z)
 assert c(D)>Q(1,4)
 a=2-c(Dm)
 assert a>0 and a*a<3
 v=1-L*(Dm*Dm-1)
 a=1+v-c(D)
 assert a>0 and a*a<3*v
 assert v>Q(3,4)
 delta=U*P
 assert delta<Q(1,8)
 assert D*D<2*(1-delta)
 assert U*(D+1)<3-D
 assert 2*(D-1)/(D+1)<1-U
 assert D<Q(6,5)
 a=U*(D+1)+D-1
 assert 3+delta>a*a
 print('slot caps',k,c(Dm),c(D),3*v-(1+v-c(D))**2,3+delta-a*a)
assert Q(55,256)>Q(9,49)
print('Both exact rows positive; no floating comparisons in the certificate.')
