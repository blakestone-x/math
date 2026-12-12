import sympy as S
px,py,ux,uy,vx,vy=S.symbols('px py ux uy vx vy',real=True)
a=(px-vx)**2+(py-vy)**2-((px-ux)**2+(py-uy)**2)
b=(vx-ux)**2+(vy-uy)**2-2*((px-ux)*(vx-ux)+(py-uy)*(vy-uy))
assert S.expand(a-b)==0
possible=[(s,j,s+j+1)for s in range(14)for j in range(7)if s+j+1>=20]
assert possible==[(13,6,20)]
assert 13-6==7
print('PASS normal-projection identity; e=1 forces S=13,J=6,m_d=20 and seven single-contact sites.')
