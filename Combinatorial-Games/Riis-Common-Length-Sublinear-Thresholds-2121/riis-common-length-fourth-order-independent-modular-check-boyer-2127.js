
const P=1000000007n, mod=x=>((x%P)+P)%P, add=(a,b)=>mod(a+b),neg=a=>mod(-a),mult=(a,b)=>mod(a*b);
function mpow(a,n){let z=1n;while(n>0n){if(n&1n)z=mult(z,a);a=mult(a,a);n>>=1n}return z}
const inv=a=>mpow(a,P-2n),dv=(a,b)=>mult(a,inv(b));
const N=6, z0=()=>Array(N).fill(0n), c=x=>[mod(x),0n,0n,0n,0n,0n];
const sa=(a,b)=>a.map((x,k)=>add(x,b[k])),sm=(a,b)=>a.map((_,k)=>mod(a.slice(0,k+1).reduce((s,x,i)=>s+x*b[k-i],0n))),ss=(a,b)=>a.map(x=>mult(x,b)),shift=(a,k)=>z0().map((_,i)=>i>=k?a[i-k]:0n);
const sp=(a,n)=>{let r=c(1n);while(n-->0)r=sm(r,a);return r};
function si(a){let b=z0();b[0]=inv(a[0]);for(let k=1;k<N;k++)b[k]=mult(neg(mod(a.slice(1,k+1).reduce((s,x,i)=>s+x*b[k-1-i],0n))),b[0]);return b}
let state=17n;const rnd=()=>{state=mod(state*48271n+19n);return state};
const s2=x=>dv(x*(x+1n)*(2n*x+1n),6n);
function trial(){
 const n=20n+rnd()%31n,L=1n+rnd(),A=rnd(),H=rnd(),K=rnd(),Jw=rnd(),J=rnd(),chi=rnd(),w=[3n+rnd()%5n,11n+rnd()%7n],h=[1n+rnd(),1n+rnd()];
 let a=add(h[0],h[1]),gam=dv(A,L),S=mod(gam*mod(w[0]*h[0]+w[1]*h[1])-a*n),alpha=neg(inv(L)),beta=dv(mod(a-n+inv(2n)+dv(H,2n*L*L)),L);
 let ju=[2n+rnd()%7n,10n+rnd()%7n],jv=[2n+rnd()%7n,10n+rnd()%7n];
 function hser(j,idx){let g0=mod(L*j-A*w[idx]),g1=mod(w[idx]*K-j*H),g2=mod(w[idx]*Jw+j*J),h2=mod(g0*g0+g1),h3=mod(g0**3n+3n*g0*g1+g2);return [h[idx],mod(h[idx]*alpha*g0),mod(h[idx]*(beta*g0+dv(alpha*alpha*h2,2n))),mod(h[idx]*(chi*g0+alpha*beta*h2+dv(alpha**3n*h3,6n))),0n,0n]}
 const U=ju.map(hser),V=jv.map(hser);
 function hh(js,hs,Z){return sa(c(1n),shift(hs.reduce((s,hh,i)=>sa(s,sm(hh,sp(Z,Number(n-js[i])))),z0()),1))}
 function hp(js,hs,Z){return shift(hs.reduce((s,hh,i)=>sa(s,ss(sm(hh,sp(Z,Number(n-js[i]-1n))),n-js[i])),z0()),1)}
 let x=z0();x[1]=1n;
 for(let i=2;i<=5;i++){let Z=sa(c(1n),x);x[i]=mod(shift(sp(Z,Number(n)),1)[i]-sm(x,hh(jv,V,Z))[i])}
 let Z=sa(c(1n),x), zs=si(Z), y=sa(c(1n),ss(zs,-1n)), T=sm(sm([...y.slice(1),0n],sp(Z,Number(n))),hh(ju,U,zs)),den=sa(sa(c(1n),ss(y,-n)),sm(sm(x,hp(jv,V,Z)),si(hh(jv,V,Z)))),pole=sm(sm(sa(c(1n),zs),si(sa(c(1n),T))),si(den));
 // direct exact residues coefficients with kernel coefficient extraction, including scalar constant
 function bin(n,k){if(n<k||k<0n)return 0n;let a=1n;for(let j=1n;j<=k;j++)a=dv(a*(n-j+1n),j);return a}
 function ker(hh,d){if(hh<0n)return 0n;return add(bin(hh+d-1n,d-1n),bin(hh+d-2n,d-1n))}
 const I3=mod(jv.reduce((s,j,i)=>s+h[i]*(n-j)**2n,0n)-s2(n-1n));
 let I4=mod(jv.reduce((s,j,i)=>s+V[i][1]*(n-j)**2n,0n));
 for(let i=0;i<2;i++){for(let j=0;j<2;j++){let d=ju[i]-jv[j];if(d>0n)I4=mod(I4-h[i]*h[j]*d*d);I4=mod(I4-h[i]*h[j]*(2n*n-jv[i]-jv[j])**2n)}I4=mod(I4+h[i]*s2(ju[i]-1n)+2n*h[i]*s2(2n*n-jv[i]-1n))}
 I4=mod(I4-ker(2n*n-3n,5n));
 let kap=mod(dv(L*chi,2n)+dv(H*H,4n*L**4n)+dv(H*mod(a-n+inv(2n)),2n*L*L)-dv(J,12n*L**3n)-dv(S,2n)+dv(a*a,2n)-2n*a*n+dv(a,2n)+dv(3n*(n*n-n),4n));
 const g=j=>mod(-dv(j**3n,3n)+dv((a+1n)*j*j,2n)+kap*j);
 let target=mod(jv.reduce((s,j,i)=>s+h[i]*(g(j)-g(ju[i])),0n)); for(let i=0;i<2;i++)for(let j=0;j<2;j++){let d=ju[i]-jv[j];target=mod(target-dv(h[i]*h[j]*d*(d<0n?-d:d),2n))}
 // h arrays same weights but arbitrary derivatives: artificial score anti-sym exact via proper h; compare actual coeff, no anti-sym manually
 if(pole[0]!==1n||pole[1]!==0n||pole[2]!==0n||mod(pole[3]+I3)!==0n||mod(pole[4]+I4)!==target)throw Error(JSON.stringify({pole:pole.map(String),I3:String(I3),I4:String(I4),target:String(target),diff:String(mod(pole[4]+I4-target))}))
}
for(let i=0;i<200;i++)trial();
console.log("PASS 200 exact modular arbitrary parameter and border pair tests of direct full coefficient expansion");

