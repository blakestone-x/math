"use strict";
// Exact small integer replay of rank-one rectangle, low-cluster circuit,
// and alternate pivot lifting algebra. This is a regression, not the estimates.
const gcd=(x,y)=>{x=Math.abs(x);y=Math.abs(y);while(y){let z=x%y;x=y;y=z;}return x;};
const mod=(x,n)=>(x%n+n)%n;
const assert=(v,msg)=>{if(!v)throw new Error(msg);};
let rectangles=0, full=0, vertical=0, nonaxis=0, mixed=0, weighted=0, circuit=0, lifts=0, transformed=0;
for(let ell=2;ell<=23;ell++)for(let h=0;h<ell;h++)if(gcd(h,ell)===1)
 for(let U=1;U<=Math.min(8,ell);U++)for(let A=1;A<=Math.min(9,ell+2);A++){
  const S=[];
  for(let x=-U;x<=U;x++)for(let y=1;y<=A;y++)if(mod(y-h*x,ell)===0)S.push([x,y]);
  rectangles++;
  const symbolic=Array.from({length:A},(_,n)=>S.filter(([x,y])=>y<=n+1).length);
  for(let N=1;N<=A;N++){
   let direct=0;for(let x=-U;x<=U;x++)for(let y=1;y<=N;y++)direct+=mod(y-h*x,ell)===0;
   assert(direct===symbolic[N-1],"mixed subset");mixed++;
  }
  if(!S.length)continue;
  if(S.some(([x,y])=>x*S[0][1]!==y*S[0][0])){full++;continue;}
  if(S.every(([x])=>x===0)){assert(S.length===Math.floor(A/ell),"vertical");vertical++;}
  else nonaxis++;
  const [x0,y0]=S.slice().sort((a,b)=>a[1]-b[1])[0];
  let b=3*ell, wg=0;
  assert(S.every(([x,y])=>y%y0===0 && x===x0*(y/y0)),"ray multiples");
  for(const [x,y] of S){
   const t=y/y0;wg+=gcd(y,b);
   assert(gcd(y,b)<=gcd(t,b)*gcd(y0,b),"gcd product");
   if(y!==A)for(const [z,w] of S)if(w>y){
    const s=w/y0;
    const rawGap=w-y, numGap=z-x;
    assert(mod(rawGap-h*numGap,ell)===0,"difference coordinate");
    assert(s*y===t*w && s>=t,"cluster homogeneous circuit");
    circuit++;transformed++;
   }
  }
  assert(wg<=gcd(y0,b)*S.reduce((c,[x,y])=>c+gcd(y/y0,b),0),"weighted ray sum");weighted++;
 }
for(let b=8;b<=30;b++)for(let a=1;a<b-2;a++)for(let c=a+1;c<b-1;c++) {
 const n=c-a, w=[0,(c+b)>>1,b];
 for(let x=-5;x<=5;x++)for(let y=-5;y<=5;y++)for(let t=-2;t<=2;t++){
  const v=[x,y,t], som=v.reduce((z,p)=>z+p,0), wt=v.reduce((z,p,j)=>z+p*(w[j]-a),0);
  if(wt%n)continue;
  const u_j=-wt/n,u_i=-som-u_j;
  assert(som+u_i+u_j===0 && v.reduce((z,p,j)=>z+p*w[j],0)+a*u_i+c*u_j===0,"pivot modulus lift");
  assert((-a)*x+(b-a)*t===(-a)*(x+t)+b*t,"endpoint coefficient shift");
  lifts++;
 }
}
console.log({rectangles,full,vertical,nonaxis,mixed,weighted,circuit,lifts,transformed});
