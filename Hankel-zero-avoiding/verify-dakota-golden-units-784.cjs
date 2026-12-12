"use strict";
function ok(x,m){if(!x)throw Error(m);}
const p0=[1n,0n], mod=(x,p)=>(x%p+p)%p;
const norm=([a,b])=>a*a+a*b-b*b;
const mul=([a,b],[c,d])=>[a*c+b*d,a*d+b*c+b*d];
const sub=([a,b],[c,d])=>[a-c,b-d];
function div(a,[c,d]){
 const N=norm([c,d]),[x,y]=mul(a,[c+d,-d]);
 ok(N!==0n&&x%N===0n&&y%N===0n,"nonexact quadratic division");
 return [x/N,y/N];
}
function encode([a,b]){return Number(mod(a,3n)+3n*mod(b,3n));}
// Distinct representation of F9: j^2=-1 and phi=(1+j)/2=2+2j.
const digitPhi=d=>(d+5)%3+6;
const fmul=(u,v)=>((u%3*(v%3)-Math.floor(u/3)*Math.floor(v/3)+9)%3)+3*((u%3*Math.floor(v/3)+v%3*Math.floor(u/3))%3);
const fsub=(u,v)=>(u%3-v%3+3)%3+3*((Math.floor(u/3)-Math.floor(v/3)+3)%3);
const inv=Array.from({length:9},(_,a)=>Array.from({length:9},(_,x)=>x).find(x=>fmul(a,x)===1));
const toF=([a,b])=>Number(mod(a+2n*b,3n)+3n*mod(2n*b,3n));
function gauss(d,s,n){
 const A=Array.from({length:n},(_,r)=>Array.from({length:n},(_,c)=>digitPhi(d[s+r+c])));
 let det=1;
 for(let i=0;i<n;i++){
  let j=i;while(j<n&&!A[j][i])j++;
  if(j===n)return 0;
  if(j!==i){[A[j],A[i]]=[A[i],A[j]];det=fmul(2,det);}
  const pivot=A[i][i];det=fmul(det,pivot);
  for(let j=i+1;j<n;j++)if(A[j][i]){
   const factor=fmul(A[j][i],inv[pivot]);
   for(let k=i+1;k<n;k++)A[j][k]=fsub(A[j][k],fmul(factor,A[i][k]));
  }
 }
 return det;
}
const morph={1:"13",2:"23",3:"14",4:"24"}, digits={1:[0,1],2:[1,-1],3:[0,-1],4:[1,0]};
const pairWords=["13","14","23","24","31","32","41","42"];
const closure=new Set(["13"]);for(let go=true;go;){const n=closure.size;for(const s of closure){const t=morph[s[0]]+morph[s[1]];for(let i=0;i<3;i++)closure.add(t.slice(i,i+2));}go=closure.size!==n;}
ok(JSON.stringify([...closure].sort())===JSON.stringify(pairWords),"factor-pair closure");
const count=[0,0,0];let independent=0;
for(const pair of pairWords){
 let w=pair;for(let j=0;j<7;j++)w=[...w].map(c=>morph[c]).join("");
 const d=[...w].flatMap(c=>digits[c]);let older=Array(d.length+2).fill(p0),prev=d.map(a=>[BigInt(a),1n]);
 for(let n=1;n<=128;n++){
  if(n>1){
   const next=[];
   for(let s=0;s<prev.length-2;s++)
    next.push(div(sub(mul(prev[s],prev[s+2]),mul(prev[s+1],prev[s+1])),older[s+2]));
   older=prev;prev=next;
  }
  for(let s=0;s<prev.length;s++){
   const z=prev[s], N=Number(mod(norm(z),3n));ok(N!==0,"divisible norm");count[N]++;
   if(n<=10&&s%17===0){ok(gauss(d,s,n)===toF(z),"Gaussian replay");independent++;}
  }
 }
}
ok(JSON.stringify(count)==="[0,196898,197342]","norm residues");
console.log("norm residues 0,1,2: "+count.join(" "));
console.log("Gaussian F9 spot checks: "+independent);
