// Diagnostic exact finite sign replay, not proof of eventual theorem.
const N=180;
let h=Array.from({length:N+1},()=>Array(N+1).fill(0n));
for(let k=0;k<=N;k++)h[k][0]=1n;
for(let k=1;k<=N;k++)for(let d=1;d<=N;d++)
 h[k][d]=h[k-1][d]+BigInt(k*k)*h[k][d-1];
let a0=[1n];for(let l=1;l<=N;l++)a0[l]=a0[l-1]*8n*BigInt(l);
let total=0,even=0,zeros=0,reswitch=0;
for(let J=2;J<=N;J++){let neg=false;for(let s=J;s<=N;s++){
 let L=s-J,a=a0[L],q=0n;
 for(let r=0;r<=L;r++){q+=(r%2?-a:a)*h[J+r][L-r];
  if(r<L){let z=a*BigInt(2*J+2*r+1)*BigInt((2*r+1)**2),den=BigInt(8*(r+1));
  if(z%den)throw Error('nonintegral');a=z/den;}}
 total++;if(!q)zeros++;if(s%2===0&&q<=0n)even++;
 if(s%2&&q<0n)neg=true;else if(s%2&&neg)reswitch++;
}}
if(total!==16110||even||zeros||reswitch)throw Error('diagnostic failed');
console.log({total,even,zeros,reswitch});

