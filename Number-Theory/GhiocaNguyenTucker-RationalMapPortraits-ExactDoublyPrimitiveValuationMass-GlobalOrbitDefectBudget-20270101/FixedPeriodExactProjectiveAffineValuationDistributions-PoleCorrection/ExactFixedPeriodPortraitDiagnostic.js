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
["z+1/z",[1,0,1],[0,1],2,3],["z²+1",[1,0,1],[1],2,3],
["z²−1",[-1,0,1],[1],2,3],["z²",[0,0,1],[1],3,3],
["z²−2",[-2,0,1],[1],2,3],["z²−3/4",[-3,0,4],[4],2,3],
["1/z²",[1],[0,0,1],2,3],["(z²−1)/(z²+1)",[-1,0,1],[1,0,1],3,3],
["z³−3z",[0,-3,0,1],[1],1,3],["z+z²",[0,1,1],[1],2,3]
];let checks=0,records=[];
const sparse=v=>Array.from(v.entries()).filter(([k,x])=>x!==0).sort((a,b)=>a[0]-b[0]);
for(let [label,AA,BB,nmax,depth] of cases){
let A=AA.map(BigInt),B=BB.map(BigInt),d=Math.max(deg(A),deg(B)),N=[[0n,1n]],D=[[1n]];for(let j=1;j<=nmax+depth;j++){N.push(evalHom(A,N[j-1],D[j-1],d));D.push(evalHom(B,N[j-1],D[j-1],d))}
function co(L,n){return prim(add(mul(N[L+n],D[L]),scale(mul(N[L],D[L+n]),-1n)))}
for(let n=1;n<=nmax;n++){
let last=new Map(),allCorr=0,leafWeight=null,rs=[];
for(let L=1;L<=depth;L++){
let F=co(L,n),homdeg=d**(L+n)+d**L,ex=[{f:co(L-1,n),H:d**(L-1+n)+d**(L-1)}];
for(let j=1;j<n;j++)if(n%j===0)ex.push({f:co(L,j),H:d**(L+j)+d**L});
let V=new Map();
for(let [r,item] of layers(F,homdeg)){
for(let {f,H} of ex){item.g=quotient(item.g,pgcd(item.g,f));if(H>deg(f))item.inf=false}
let count=deg(item.g)+(item.inf?1:0);if(count){if(r>(d**n+1)*2**(2*d-2))throw Error("label bound");V.set(r,count)}
}
let weight=Array.from(V.entries()).reduce((s,[r,v])=>s+r*v,0);
if(L===1)leafWeight=weight;else{
if(weight!==leafWeight*d**(L-1))throw Error("weight mismatch");
let C=new Map();for(let r of new Set([...last.keys(),...V.keys()]))C.set(r,(V.get(r)||0)-d*(last.get(r)||0));
if(Array.from(C.entries()).reduce((s,[r,c])=>s+r*c,0)!==0)throw Error("weighted correction");allCorr+=Array.from(C.values()).reduce((s,c)=>s+Math.abs(c),0);if(allCorr>6*d-6)throw Error("critical budget");checks+=3;
}
rs.push(sparse(V));last=V;checks++;
}
if(label==="z+1/z"&&n===1){for(let L=1;L<=depth;L++){if(JSON.stringify(rs[L-1])!==JSON.stringify([[3,2**(L-1)]]))throw Error("infinity projective strata");checks++}}
records.push({label,n,d,weightedDepth1:leafWeight,allCorr,levels:rs});
}
}
// Exact pole valuation relation for wandering 1 under z+1/z.
let pchecks=0,examples=[],a=[1n,1n];function vp(x,p){if(x===0n)throw Error("zero");let v=0;while(x%p===0n){v++;x/=p}return v}
for(let m=0;m<8;m++){let [x,y]=a,b=normalizePoint([x*x+y*y,x*y]);for(let p0 of [2,3,5,7,11,13,17,19,23,29,31,37,41,43,47,53,59,61,67,71,73,79,83,89,97]){let p=BigInt(p0),t=vp(y,p);if(t){let vproj=vp(b[0]*y-b[1]*x,p),vaff=vproj-vp(y,p)-vp(b[1],p);if(vproj!==3*t||vaff!==t)throw Error("pole correction");pchecks++;if(examples.length<20)examples.push({m,p:p0,t,vproj,vaff})}}a=b}
report({cases:records.length,geometricChecks:checks,poleChecks:pchecks,records,examples,disclaimer:"Fixed-depth exact multiplicity and local valuation diagnostics only."});
}
run(x=>process.stdout.write(JSON.stringify(x,null,2)));