import mpmath as mp
mp.mp.dps=70
b=mp.mpf('0.7'); Q=b*b; M0=mp.mpf('2.5')
A=(1-Q)/(2*(1+Q)); c=b*(M0+2)*(1-Q)/(2*(1+Q))
H=-(1-Q)/(1+Q)*(2*A)**2
E=b*(M0+2)*(1-Q)**2/(8*(1+Q)**2)+b*(M0-2)/4
kstar=mp.log(2)/A
xi0=lambda k:(A*A*k*k+mp.pi**2)/c
dstar=(H*kstar*kstar/4+E*xi0(kstar))/A
def G(N,k,xi):
 U=1-k/N; M=U*M0; t=1/b+xi/N**2; w=t+1/t
 c3=U*(2-b*w); c2=-(1+b*b)*(M+1)+b*w*M; c1=-U*b*(w-2*b)
 P=lambda x: x**4+c3*x**3+c2*x*x+c1*x+b*b
 s1=mp.findroot(P, (mp.mpf('0.98'),mp.mpf('1.02')))
 S0=b*b/((U*(1-b*b)+mp.sqrt(U*U*(1-b*b)**2+4*b*b))/2)
 s2=mp.findroot(P,(S0-mp.mpf('0.01'),S0+mp.mpf('0.01')))
 ss=-c3-s1-s2; prod=b*b/(s1*s2)
 x=(ss+mp.sqrt(ss*ss-4*prod))/2
 return 1+(s2/s1)**N+2*mp.re((x/s1)**N)
print('kstar',mp.nstr(kstar,20),'dstar',mp.nstr(dstar,20))
for N in [64,128,256,512,1024]:
 try:
  f=lambda k,xi: (G(N,k,xi),mp.diff(lambda z:G(N,k,z),xi))
  k,xi=mp.findroot(f,(kstar+dstar/N,xi0(kstar)),tol=mp.mpf('1e-48'),maxsteps=50)
  print(N,mp.nstr(k,20),mp.nstr(N*(k-kstar),16),mp.nstr(N*N*(k-kstar-dstar/N),16))
 except Exception as e: print(N,e)
