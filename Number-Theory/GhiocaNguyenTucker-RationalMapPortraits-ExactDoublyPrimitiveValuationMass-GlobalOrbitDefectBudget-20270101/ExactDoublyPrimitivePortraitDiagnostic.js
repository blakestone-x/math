// Exact polynomial tests of the simple first-hit backward coefficient.
// Node.js or compatible JS, no external data.
function run(report){
const abs=x=>x<0n?-x:x;function gcd(a,b){a=abs(a);b=abs(b);while(b){[a,b]=[b,a%b]}return a}
function trim(a){a=a.slice();while(a.length>1&&a.at(-1)===0n)a.pop();return a}
const zero=a=>a.length===1&&a[0]===0n;
const deg=a=>zero(a)?-1:a.length-1;
function prim(a){a=trim(a);if(zero(a))return a;let c=a.reduce((g,x)=>gcd(g,x),0n);if(a.at(-1)<0n)c=-c;return a.map(x=>x/c)}
function add(a,b){return trim(Array.from({length:Math.max(a.length,b.length)},(_,i)=>(a[i]||0n)+(b[i]||0n)))}
const scale=(a,c)=>trim(a.map(x=>x*c));
function mul(a,b){const z=Array(a.length+b.length-1).fill(0n);for(let i=0;i<a.length;i++)for(let j=0;j<b.length;j++)z[i+j]+=a[i]*b[j];return trim(z)}
function rem(a,b){if(zero(b))throw Error("div0");a=prim(a);b=prim(b);while(!zero(a)&&deg(a)>=deg(b)){let k=deg(a)-deg(b),q=a.at(-1),r=b.at(-1);a=prim(add(scale(a,r),Array(k).fill(0n).concat(scale(b,-q))))}return a}
function pgcd(a,b){a=prim(a);b=prim(b);while(!zero(b)){[a,b]=[b,rem(a,b)]}return a}
function quotient(a,b){a=prim(a);b=prim(b);let z=Array(Math.max(1,deg(a)-deg(b)+1)).fill(0n);while(!zero(a)&&deg(a)>=deg(b)){let k=deg(a)-deg(b);if(a.at(-1)%b.at(-1)!==0n)throw Error("nonintegral quotient");let q=a.at(-1)/b.at(-1);z[k]=q;a=add(a,Array(k).fill(0n).concat(scale(b,-q)))}if(!zero(a))throw Error("nonzero quotient remainder");return prim(z)}
function deriv(a){return trim(a.length<2?[0n]:a.slice(1).map((x,i)=>BigInt(i+1)*x))}
function simple(a){a=prim(a);if(deg(a)<=0)return [1n];let g=pgcd(a,deriv(a)),r=quotient(a,g);return quotient(r,pgcd(r,g))}
function evalHom(a,N,D,d){let ns=[[1n]],ds=[[1n]];for(let i=1;i<=d;i++){ns.push(mul(ns.at(-1),N));ds.push(mul(ds.at(-1),D))}let z=[0n];for(let i=0;i<=d;i++)z=add(z,scale(mul(ns[i],ds[d-i]),a[i]||0n));return z}
function normalizePoint(p){let g=gcd(...p);if(!g)throw Error("zero point");if(p[1]<0n||p[1]===0n&&p[0]<0n)g=-g;return p.map(x=>x/g)}
function pointEq(a,b){return a[0]===b[0]&&a[1]===b[1]}
function apply(A,B,d,p){return normalizePoint([evalHom(A,[p[0]],[p[1]],d)[0],evalHom(B,[p[0]],[p[1]],d)[0]])}
function simplePreimages(A,B,d,w){let f=prim(add(scale(A,w[1]),scale(B,-w[0])));return deg(simple(f))+(d-deg(f)===1?1:0)}

// Multiplicity layers from successive gcd with derivative.
function layers(F,homdeg){F=prim(F);let out=new Map(),last=F,chain=[];
while(deg(last)>0){let next=pgcd(last,deriv(last));chain.push(quotient(last,next));last=next}
for(let r=1;r<=chain.length;r++){let cur=chain[r-1],nxt=chain[r]||[1n];let g=quotient(cur,nxt);if(deg(g)>0)out.set(r,{g,inf:false})}
let iv=homdeg-deg(F);if(iv>0){let item=out.get(iv)||{g:[1n],inf:false};item.inf=true;out.set(iv,item)}return out}
function removePoint(item,z){if(z[1]===0n)item.inf=false;else item.g=quotient(item.g,pgcd(item.g,[-z[0],z[1]]))}
function degreeAt(F,homdeg,z){for(let [m,item] of layers(F,homdeg)){if(z[1]===0n?item.inf:deg(pgcd(item.g,[-z[0],z[1]]))===1)return m}return 0}

const cases=[
["x2+1",[1,0,1],[1],[0,1]],["x2-1",[-1,0,1],[1],[2,1]],["x2-2",[-2,0,1],[1],[3,1]],["x2",[0,0,1],[1],[2,1]],["x3-3x",[0,-3,0,1],[1],[3,1]],["4x3-6x2+1",[1,0,-6,4],[1],[0,1]],["(x2+1)/x",[1,0,1],[0,1],[1,1]],["(x2-1)/(x2+1)",[-1,0,1],[1,0,1],[2,1]],["(x2+x+1)/(x-1)",[1,1,1],[-1,1],[3,1]],["(x2-2)/(x2+3x+1)",[-2,0,1],[1,3,1],[2,1]]
];let results=[],checks=0;
for(let [label,AA,BB,aa] of cases){
let A=AA.map(BigInt),B=BB.map(BigInt),d=Math.max(deg(A),deg(B)),M=2**(2*d-2),a=aa.map(BigInt),orb=[a];for(let m=0;m<5;m++){let z=apply(A,B,d,orb.at(-1));if(orb.some(w=>pointEq(w,z)))throw Error("orbit repeat "+label);orb.push(z)}
let N=[[0n,1n]],D=[[1n]];for(let L=1;L<=4;L++){N.push(evalHom(A,N[L-1],D[L-1],d));D.push(evalHom(B,N[L-1],D[L-1],d))}
let allCorrection=0,exc=0,records=[];
for(let m=0;m<=4;m++){
let b=orb[m],bp=m?orb[m-1]:null,q=m?degreeAt(add(scale(A,b[1]),scale(B,-b[0])),d,bp):0;
let previous=null,corrections=[],normsum=0;
for(let L=1;L<=4;L++){
let degL=d**L,F=prim(add(scale(N[L],b[1]),scale(D[L],-b[0]))),prev=m?prim(add(scale(N[L-1],bp[1]),scale(D[L-1],-bp[0]))):[1n],prevInf=m&&d**(L-1)>deg(prev),V=Array(M+1).fill(0);
for(let [r,item] of layers(F,degL)){item.g=quotient(item.g,pgcd(item.g,prev));if(prevInf)item.inf=false;let count=deg(item.g)+(item.inf?1:0);if(count&&r>M)throw Error("multiplicity bound");if(count)V[r]=count}
if(V.reduce((s,v,r)=>s+v*r,0)!==(d-q)*d**(L-1))throw Error("weight");
let C=V.map((v,r)=>v-(L===1?(r===1?d-q:0):d*previous[r]));let z=C.reduce((s,c)=>s+Math.abs(c),0);normsum+=z;allCorrection+=z;if(C.reduce((s,c,r)=>s+r*c,0)!==0)throw Error("correction");checks+=3;corrections.push(C.flatMap((x,i)=>x?[[i,x]]:[]));previous=V;
}
if(normsum||q>1)exc++;records.push({m,q,corrections,weightedFinal:previous.reduce((s,v,r)=>s+r*v,0)})
}
if(allCorrection>6*d-6||exc>2*d-2)throw Error("global budget "+label);checks+=2;results.push({label,d,exc,allCorrection,records})
}
report({cases:results.length,checks,results,disclaimer:"Finite exact multiplicity diagnostic only, not verification of moving binary form inequality."});
}
run(x=>process.stdout.write(JSON.stringify(x,null,2)));