// Exact tests for the Pluecker identity and wedge inball preimage.
// node check.cjs ; no floating point arithmetic in any assertion.
function check(b,m){if(!b)throw Error(m)}
let x=1760139n; const rng=n=>{x=(1664525n*x+1013904223n)%4294967296n;return x%BigInt(n)};
let minors=0, checks=0;
for(let f=0;f<3000;f++){
 let w=[0n];for(let j=0;j<4;j++)w.push(w[j]+1n+rng(80));
 const p=Number(rng(5)), t=1n+rng(300), abs=a=>a<0n?-a:a;
 let b=w.map(y=>y-w[p]), den=b.map(y=>t+abs(y)), l=den.reduce((a,z)=>a*z,1n);
 let A=b.map((y,i)=>[t*l/den[i],y*l/den[i]]);
 let [[u,v],[_,z]]=[0,1].map(i=>[0,1].map(j=>A.reduce((a,c)=>a+c[i]*c[j],0n)));
 let D=u*z-v*v, P=A.map(([a,b],i)=>A.map(([c,d],j)=>(i===j?D:0n)-(a*z*c-a*v*d-b*v*c+b*u*d)));
 for(let a=0;a<5;a++)for(let b=a+1;b<5;b++){
  let q=0n;for(let i=0;i<5;i++)if(i!==a&&i!==b)for(let j=i+1;j<5;j++)if(j!==a&&j!==b)q+=(A[i][0]*A[j][1]-A[i][1]*A[j][0])**2n;
  check(P[a][a]*P[b][b]-P[a][b]**2n===D*q,"complementary minors");minors++;
 }
}
for(let p=1n;p<=100n;p++)for(let q=p+1n;q<=101n;q++){
 // Rational sin(half-angle) = 2pq/(p²+q²), cos = (q²-p²)/(p²+q²).
 // Preimage rectangle about (m/2,0), |dx|≤m/8, |dy|≤eps*m/8.
 const s=2n*p*q,c=q*q-p*p,h=q*q+p*p;
 for(const i of [-1n,1n])for(const j of [-1n,1n]){
  const xx=(4n+i)*h, yy=j*s, scale=8n*h; // m=1
  check(xx*s+yy*c>0n&&xx*s-yy*c>0n,"open wedge");
  check(xx*xx+yy*yy<scale*scale,"original open ball");checks++;
 }
}
console.log(JSON.stringify({complementaryMinorChecks:minors,wedgeCorners:checks}));