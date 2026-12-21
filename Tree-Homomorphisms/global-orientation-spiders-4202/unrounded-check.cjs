'use strict';
const assert=require('node:assert/strict');
const abs=x=>x<0n?-x:x, gcd=(a,b)=>b?gcd(b,a%b):a;
const Z=n=>Array(n).fill(0n);
const tests=[[65,8,82],[91,8,74],[109,10,138],[129,10,122],[145,12,174],[171,12,182],[197,14,230],[257,16,290], [67,8,80]];
let maps=0,slots=0,phases=0;
for(const [m,Q,L] of tests){
 const h0=Math.floor((L-1)/Q),a=h0*Q,N=a+1,rTail=L-a,d=Math.min(a-Q,m-1),s=Math.floor(Q/4);
 const R=Math.ceil(Math.max(1000*m/L,32*m/d)),E=BigInt(R*(L+h0)),I=BigInt(R*h0-1);
 assert(d>=Q*Q&&L%2===0&&m%2===1&&2n*BigInt(Q)*I>=BigInt(R*L));
 let s0=1n;for(let i=1n;i<=BigInt(s);i++)s0=s0*i/gcd(s0,i);
 const S=s0*BigInt(s),n=BigInt(m),DS=Z(m),JS=Z(m),rowsD=Z(m),rowsJ=Z(m),End=Z(m+1);
 const baseMass=Z(m),polarity=Z(m);
 for(let i=1;i<m;i++){
  const step=i%2?1:-1,j=i%2?Math.min(m,i+d):Math.max(0,i-d),D=Math.abs(i-j)-1,e=Math.min(i,i+step);
  const K=1+Math.floor((i%2?i-1:m-1-i)/d);
  if(j===0||j===m)End[j]+=BigInt(3*K);
  assert(BigInt(3*K*d)<=6n*n);
  const nb=Math.min(D,s),scale=S/BigInt(nb*s),DE=Z(m),JE=Z(m);
  assert(scale*BigInt(nb*s)===S);
  for(let pad=D-nb+1;pad<=D;pad++) for(let b=0;b<=2*(s-1);b+=2){
   const v=[i+step],p0=N-D-b;
   for(let r=1;r<=p0;r++)v.push(i+step-step*(r%2));
   for(let u=1;u<=D;u++){
    const a=i+u*step;
    if(u===pad)for(let x=1;x<=b;x++)v.push(a+step*(x%2));
    v.push(a+step);
   }
   assert(v.length===N+1&&v[0]===i+step&&v[N]===j);
   let hCount=0;
   for(let k=1;k<=N;k++){
    const a=v[k-1],c=v[k];assert(a>=0&&a<=m&&c>=0&&c<=m&&Math.abs(a-c)===1);
    const f=Math.min(a,c);DE[f]+=scale;
    if(k>1&&k<N&&(k-1)%Q===0){
     assert(k<=p0+(pad-1)); // after entering padding no hair
     DE[f]+=scale;JE[f]+=a<c?scale:-scale;hCount++;
    }
   }
   assert(hCount===h0-1);
   const w=v[N-1],kTail=rTail/2,sd=w>=kTail?-1:1;
   let w0=w;
   for(let kk=1;kk<=rTail;kk++){
    const w1=w+sd*Math.min(kk,rTail-kk);
    assert(Math.abs(w1-w0)===1&&0<=w1&&w1<=m);
    DE[Math.min(w0,w1)]+=scale;
    w0=w1;
   }
   assert(w0===w);
   DE[e]-=BigInt(L+h0)*scale;JE[e]-=(i+step===e?1n:-1n)*BigInt(h0-1)*scale;
   maps++;phases+=L+h0;
  }
  assert(DE.reduce((a,b)=>a+b,0n)===0n);
  for(let f=0;f<m;f++){
   DS[f]+=BigInt(3*K)*DE[f];JS[f]+=BigInt(3*K)*JE[f];
   rowsD[f]+=abs(DE[f]);rowsJ[f]+=abs(JE[f]);
  }
  // Buffer per-origin available orientation check until q is computed.
  baseMass[e]+=1n;polarity[e]+=i===e?1n:-1n;
  slots++;
 }
 assert(DS.reduce((a,b)=>a+b,0n)===0n);
 const q=DS.map(D=>E*S-D), delt=JS.map(J=>-J);
 for(let f=0;f<m;f++){
  assert(rowsD[f]<=BigInt(20*d)*S);
  assert(rowsJ[f]*BigInt(Q)<=BigInt(20*d)*S);
  assert(q[f]*I+E*delt[f]>=E*I*S/2n&&q[f]*I-E*delt[f]>=E*I*S/2n);
  assert(E*S===q[f]+DS[f]&&delt[f]+JS[f]===0n);
  if(f>0)assert(3n*E*S>=q[f-1]+q[f]);
 }
 assert(4n*n*E*S>=q[0]+End[0]*E*S&&4n*n*E*S>=q[m-1]+End[m]*E*S, JSON.stringify([m,Q,L]));
 assert(BigInt(R*d)>=24n*n); // guarantees every t_i <= R/(4m)
}
console.log({tests:tests.length,maps,origins:slots,sourceTraversals:phases});
