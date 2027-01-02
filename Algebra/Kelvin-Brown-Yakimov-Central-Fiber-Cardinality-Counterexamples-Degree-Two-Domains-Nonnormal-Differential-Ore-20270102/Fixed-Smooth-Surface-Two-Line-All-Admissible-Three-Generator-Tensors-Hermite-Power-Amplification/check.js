// Exact arithmetic regression for fixed smooth two-line construction.
// Run: node check.js. All prime-field computations are exact for these primes;
// finite diagnostics do not replace the proof over arbitrary algebraically closed fields.
"use strict";
const output=[];
for(const p of [2,3,5,7,11,13,17,19,23]){
 const mod=a=>((a%p)+p)%p;
 const pow=(a,n)=>{let b=1;for(;n>0;n--)b=mod(b*a);return b};
 const inv=a=>{if(!mod(a))throw Error("division zero");return pow(a,p-2)};
 const assert=(c,tag)=>{if(!c)throw Error("p="+p+" "+tag)};
 let total=0;
 const norm=a=>{let b={};for(const [k,v]of Object.entries(a))if(mod(v))b[k]=mod(v);return b};
 const key=(i,j)=>i+","+j;
 const mon=(a,b,v=1)=>norm({[key(a,b)]:v});
 const add=(...args)=>{let s={};for(const a of args)for(const [k,v]of Object.entries(a))s[k]=(s[k]??0)+v;return norm(s)};
 const scale=(a,c)=>norm(Object.fromEntries(Object.entries(a).map(([k,v])=>[k,v*c])));
 const mul=(a,b)=>{let o={};for(const[i,c]of Object.entries(a))for(const[j,d]of Object.entries(b)){let x=i.split(",").map(Number),y=j.split(",").map(Number),k=key(x[0]+y[0],x[1]+y[1]);o[k]=(o[k]??0)+c*d;}return norm(o)};
 const shift=(a,i,j)=>{let b={};for(const[k,c]of Object.entries(a)){let[a0,b0]=k.split(",").map(Number);b[key(a0+i,b0+j)]=c}return b};
 const eq=(a,b,tag)=>{assert(Object.keys(add(a,scale(b,-1))).length===0,tag);total++};
 const crt=(pts,vals,M)=>{
   if(!pts.length)return [...Array(M).fill(0),1];
   let n=pts.length*2,A=[];
   for(let a=0;a<pts.length;a++){
    let t=pts[a],v=vals[a];
    A.push([...Array(n)].map((_,j)=>pow(t,M+j)).concat(v));
    A.push([...Array(n)].map((_,j)=>mod((M+j)*pow(t,M+j-1))).concat(0));
   }
   for(let i=0;i<n;i++){
    let k=A.findIndex((r,j)=>j>=i&&r[i]!==0);assert(k>=0,"CRT pivot");
    [A[i],A[k]]=[A[k],A[i]];let c=inv(A[i][i]);A[i]=A[i].map(a=>mod(a*c));
    for(let j=0;j<n;j++)if(j!==i){let c2=A[j][i];A[j]=A[j].map((a,k)=>mod(a-c2*A[i][k]));}
   }
   let a=[...Array(M).fill(0),...A.map(r=>r[n])];while(a.length>0&&a.at(-1)===0)a.pop();return a;
 };
 // Substitute X=(Y²-H)/theta, independent exact constant and H-linear coefficients.
 const bent=(f,t,swap=false)=>{
    let b={};
    for(const [k,c] of Object.entries(f)){let [i,j]=k.split(",").map(Number);if(swap)[i,j]=[j,i];let a=mod(c*pow(inv(t),i)),s0=key(2*i+j,0),s1=key(2*i+j-2,1);b[s0]=(b[s0]??0)+a;if(i)b[s1]=(b[s1]??0)-a*i;}
    return norm(b)
 };
 const straight=(f)=>{
   let b={};for(const [k,c]of Object.entries(f)){let[i,j]=k.split(",").map(Number),s=key(i+j,0),t=key(i+j-1,1);b[s]=(b[s]??0)+c;if(j)b[t]=(b[t]??0)+c*j}return norm(b);
 };
 for(let r=0;r<=Math.min(p-1,4);r++)for(let s=0;s<=Math.min(p-1,4);s++){
  let a=Array(r).fill(0).map((_,i)=>i+1),b=Array(s).fill(0).map((_,i)=>p-i-1),M=Math.max(2*r,2*s)+2;
  let va=a.map((_,i)=>1+(i*3+2)%(p-1)),vb=b.map((_,i)=>1+(i*2+1)%(p-1));
  let P=crt(a,va,M),Q=crt(b,vb,M),B=P.length-1,D=Q.length-1;
  assert(B>=M&&D>=M&&B<=2*M-2&&D<=2*M-2,"degree");
  let Nr=add(...P.map((c,d)=>mon(B-d,2*d,c))),Ns=add(...Q.map((c,d)=>mon(2*d,D-d,c)));
  let G1=shift(Ns,B,0),G2=shift(Nr,0,D),G3=mon(B,D);
  eq(mul(mon(B+1,0),shift(Ns,-1,0)),G1,"D11");
  eq(mul(mon(0,D+1),shift(Nr,0,-1)),G2,"D22");
  for(const test of [shift(Nr,1,-D-1),shift(Ns,-B-1,1),shift(mul(Nr,Ns),-B,-D)]){
    assert(Object.keys(test).every(k=>{let[i,j]=k.split(",").map(Number);return i>=0&&j>=0&&i+j>0}),"cross in m");total++;
  }
  for(let k=0;k<r;k++){
    let t=a[k],rho=va[k];
    eq(bent(add(G2,scale(G3,-rho)),t),{},"Hermite P");
    let h=add(mon(0,2),mon(1,0,-t));
    let S0=add(...Q.map((c,d)=>c===0?{}:add(mon(0,3*d,mod(c*pow(inv(t),2*d))),mul(mon(0,3*d-2,mod(-2*d*c*pow(inv(t),2*d))),h))));
    eq(bent(add(G1,scale(mul(S0,G3),-1)),t),{},"adjusted G1");
    assert(Object.keys(bent(G3,t)).length>0,"missing target");total++;
  }
  for(let k=0;k<s;k++){
    let t=b[k],sigma=vb[k];
    eq(bent(add(G1,scale(G3,-sigma)),t,true),{},"Hermite Q");
    let h=add(mon(2,0),mon(0,1,-t));
    let S0=add(...P.map((c,d)=>c===0?{}:add(mon(3*d,0,mod(c*pow(inv(t),2*d))),mul(mon(3*d-2,0,mod(-2*d*c*pow(inv(t),2*d))),h))));
    eq(bent(add(G2,scale(mul(S0,G3),-1)),t,true),{},"adjusted G2");
    assert(Object.keys(bent(G3,t,true)).length>0,"missing target2");total++;
  }
  let h=add(mon(0,1),mon(1,0,-1));
  let R0=add(...P.map((c,d)=>c===0?{}:add(mon(d,0,c),mul(mon(d-1,0,2*d*c),h))));
  let S0=add(...Q.map((c,d)=>c===0?{}:add(mon(0,d,c),mul(mon(0,d-1,-2*d*c),h))));
  eq(straight(add(G2,scale(mul(R0,G3),-1))),{},"line intersection P");
  eq(straight(add(G1,scale(mul(S0,G3),-1))),{},"line intersection Q");
 }
 for(let q=2;q<=21;q++)for(let t=1;t<q;t++)for(let u=0;u<=t;u++)for(let v=0;v<=t;v++)if(u!==v){
    let x=((v-u)%q+q)%q,y=((u-v)%q+q)%q;
    assert(u+x>=q||t-u+y>=q,"monomial wrap");total++;
 }
 output.push({p,total});
}
const result={output,checks:output.reduce((a,b)=>a+b.total,0)};
if(result.checks!==162872)throw Error("wrong check count");
console.log(JSON.stringify(result));
