'use strict';
const assert=require('node:assert/strict');
const abs=x=>x<0n?-x:x, gcd=(a,b)=>b?gcd(b,a%b):a;
const Z=n=>Array(n).fill(0n);
const tests=[[65,8,80],[91,8,72],[109,10,130],[129,10,120],[145,12,168],[171,12,180],[197,14,224],[257,16,288]];
let maps=0,slots=0,phases=0;
for(const [m,Q,L] of tests){
 const d=Math.min(L-Q,m-1),s=Math.floor(Q/4),h0=L/Q-1;
 const R=Math.ceil(Math.max(1000*m/L,32*m/d)),E=BigInt(R*(L+h0)),I=BigInt(R*h0-1);
 assert(d>=Q*Q&&L%Q===0&&m%2===1&&2n*BigInt(Q)*I>=BigInt(R*L));
 let s0=1n;for(let i=1n;i<=BigInt(s);i++)s0=s0*i/gcd(s0,i);
 const S=s0*BigInt(s),n=BigInt(m),DS=Z(m),JS=Z(m),rowsD=Z(m),rowsJ=Z(m),End=Z(m+1);
 const requests=[];
 for(let i=1;i<m;i++){
  const step=i%2?1:-1,j=i%2?Math.min(m,i+d):Math.max(0,i-d),D=Math.abs(i-j),e=Math.min(i,i+step);
  const K=1+Math.floor((i%2?i-1:m-1-i)/d);
  if(j===0||j===m)End[j]+=BigInt(3*K);
  assert(BigInt(3*K*d)<=6n*n);
  const nb=Math.min(D,s),scale=S/BigInt(nb*s),DE=Z(m),JE=Z(m);
  assert(scale*BigInt(nb*s)===S);
  for(let pad=D-nb+1;pad<=D;pad++) for(let b=0;b<=2*(s-1);b+=2){
   const v=[i],p0=L-D-b;
   for(let r=1;r<=p0;r++)v.push(i+step*(r%2));
   for(let u=1;u<=D;u++){
    const a=i+(u-1)*step;
    if(u===pad)for(let x=1;x<=b;x++)v.push(a+step*(x%2));
    v.push(a+step);
   }
   assert(v.length===L+1&&v[0]===i&&v[L]===j);
   let hCount=0;
   for(let k=1;k<=L;k++){
    const a=v[k-1],c=v[k];assert(a>=0&&a<=m&&c>=0&&c<=m&&Math.abs(a-c)===1);
    const f=Math.min(a,c);DE[f]+=scale;
    if(k>1&&(k-1)%Q===0){
     assert(k<=p0+(pad-1)); // after entering padding no hair
     DE[f]+=scale;JE[f]+=a<c?scale:-scale;hCount++;
    }
   }
   assert(hCount===h0);
   DE[e]-=BigInt(L+h0)*scale;JE[e]-=(i===e?1n:-1n)*BigInt(h0)*scale;
   maps++;phases+=L;
  }
  assert(DE.reduce((a,b)=>a+b,0n)===0n);
  for(let f=0;f<m;f++){
   DS[f]+=BigInt(3*K)*DE[f];JS[f]+=BigInt(3*K)*JE[f];
   rowsD[f]+=abs(DE[f]);rowsJ[f]+=abs(JE[f]);
  }
  // Buffer per-origin available orientation check until q is computed.
  requests.push([e,i===e?1n:-1n,K]);
  slots++;
 }
 assert(DS.reduce((a,b)=>a+b,0n)===0n);
 const q=DS.map(D=>E*S-D), delt=JS.map(J=>-J);
 for(let f=0;f<m;f++){
  assert(rowsD[f]<=BigInt(12*d)*S);
  assert(rowsJ[f]*BigInt(Q)<=BigInt(20*d)*S);
  assert(2n*(q[f]*I+E*delt[f])>=E*I*S&&2n*(q[f]*I-E*delt[f])>=E*I*S);
  assert(E*S===q[f]+DS[f]&&delt[f]+JS[f]===0n);
  if(f>0)assert(3n*E*S>=q[f-1]+q[f]);
 }
 assert(4n*n*E*S>=q[0]+End[0]*E*S&&4n*n*E*S>=q[m-1]+End[m]*E*S, JSON.stringify([m,Q,L]));
 const used=new Set();
 for(const [e,phase,K] of requests){
  assert(!used.has(e+','+phase));used.add(e+','+phase);
  assert(BigInt(R)*(q[e]*I+phase*E*delt[e])>=BigInt(6*K)*E*I*S);
 }
}
console.log({tests:tests.length,maps,origins:slots,sourceTraversals:phases});
