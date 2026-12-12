"use strict";
const mod=(a,m)=>(a%m+m)%m;
function inv(a,m){let b=m,u=1n,v=0n;a=mod(a,m);while(b){const q=a/b;[a,b]=[b,a-q*b];[u,v]=[v,u-q*v];}if(a!==1n)throw Error("nonunit");return mod(u,m);}
function power(x,e,m){let z=1n;while(e){if(e%2)z=z*x%m;x=x*x%m;e=Math.floor(e/2);}return z;}
function probe(q,a,i,exps){
 const M=3n**BigInt(3*q+5),S=3n**BigInt(3*q-1),P=3**q;
 function row(P){
  let C=1n,vals=exps.map(()=>0n);
  for(let j=0;j<(i+1)*P;j++){
   if(j%P){let t=j,A=a*P;while(t%3===0){t/=3;A/=3;}C=mod(C*(1n-BigInt(A)*inv(BigInt(t),M)),M);}
   if(j>=i*P)for(let h=0;h<exps.length;h++) vals[h]+=BigInt((j-i*P)%2?-1:1)*power(C,exps[h],M);
  }
  return vals.map(x=>mod(x,M));
 }
 const A=row(P),B=row(P/3),R=power(2n,a*(P-P/3),M);
 return A.map((x,h)=>{const y=mod(x-B[h]*power(R,exps[h],M),M);if(y%S)throw Error("scale");return Number(y/S);});
}

const tally = {v1:0,v2:0,quadratic:0,deeper:0};
const examples = new Map([
 ["3,29,0",[459,270,648,162,8,1,"v1"]],
 ["3,56,0",[189,486,486,486,6,0,"v2"]],
 ["4,61,8",[459,0,0,486,0,2,"quadratic"]],
 ["5,61,25",[594,378,243,0,3,2,"quadratic"]],
 ["3,2,0",[0,54,0,0,0,0,"deeper"]]
]);
for(const q of [3,4,5])for(let a=2;a<=70;a++)if([2,7].includes(a%9))
 for(let i=0;i<a;i++)if((a%9===2?[0,1]:[7,8]).includes(i%9)){
  const t=a%9===2?1:2;
  const [f,g]=probe(q,a,i,[t,t+3]);
  if(f%9||g%9)throw Error("deferred mod 9");
  if(f%27)continue;
  if((g-f)%27)throw Error("rescaling");
  const A=f/27%3,B=((t+(g-f)/27)%3+3)%3;
  if(B)continue;
  const u=A*t%3,z=t+3*u;
  const [k,l,r]=probe(q,a,i,[z,z+9,z+18]);
  if(k%81||l%81||r%81||(l-k)%243||(r-k)%243)throw Error("scale");
  const C=k/81%9,D=Number(mod(BigInt((l-k)/243),3n));
  if(Number(mod(BigInt((r-k)/243),3n))!==2*D%3)throw Error("second derivative probe");
  const shape=C%3?"v1":D?"quadratic":C?"v2":"deeper";
  tally[shape]++;
  if(shape==="deeper"&&!(q===3&&a===2))throw Error("unexpected deeper");
  const key=[q,a,i].join(",");
  if(examples.has(key)){
    const actual=[f,g,k,l,C,D,shape];
    if(JSON.stringify(actual)!==JSON.stringify(examples.get(key)))throw Error("witness");
    examples.delete(key);
    console.log(key+": "+actual.join(" "));
  }
 }
if(examples.size||JSON.stringify(tally)!==JSON.stringify({v1:28,v2:4,quadratic:4,deeper:2}))throw Error("census");
console.log(JSON.stringify(tally));
