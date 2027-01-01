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
{label:"x²+1 to 0",A:[1,0,1],B:[1],beta:[0,1],p:0,depth:6},
{label:"x² to 1",A:[0,0,1],B:[1],beta:[1,1],p:1,depth:6},
{label:"x² to 0",A:[0,0,1],B:[1],beta:[0,1],p:1,depth:6},
{label:"x² to -1",A:[0,0,1],B:[1],beta:[-1,1],p:0,depth:6},
{label:"x²−1 to 0",A:[-1,0,1],B:[1],beta:[0,1],p:2,depth:6},
{label:"x²−1 to -1",A:[-1,0,1],B:[1],beta:[-1,1],p:2,depth:6},
{label:"2x²−3x+1 to 0",A:[1,-3,2],B:[1],beta:[0,1],p:2,depth:5},
{label:"x³−(9/2)x²+(9/2)x+1 to 0",A:[2,9,-9,2],B:[2],beta:[0,1],p:3,depth:4},
{label:"x²−2 to 2",A:[-2,0,1],B:[1],beta:[2,1],p:1,depth:6},
{label:"x³−3x to 2",A:[0,-3,0,1],B:[1],beta:[2,1],p:1,depth:4},
{label:"(x²+1)/x to infinity",A:[1,0,1],B:[0,1],beta:[1,0],p:1,depth:6},
{label:"(x²+1)/x to 0",A:[1,0,1],B:[0,1],beta:[0,1],p:0,depth:5},
{label:"(x²−1)/(x²+1) to 0",A:[-1,0,1],B:[1,0,1],beta:[0,1],p:2,depth:6},
{label:"(x²+1)/(x²−1) to infinity",A:[1,0,1],B:[-1,0,1],beta:[1,0],p:2,depth:5},
{label:"1/x² to infinity",A:[1],B:[0,0,1],beta:[1,0],p:2,depth:6},
{label:"1/x² to 1",A:[1],B:[0,0,1],beta:[1,1],p:1,depth:6},
{label:"4x³−6x²+1 to -1",A:[1,0,-6,4],B:[1],beta:[-1,1],p:0,depth:4},
{label:"2x³−3x²+1 to 0",A:[1,0,-3,2],B:[1],beta:[0,1],p:2,depth:4},
{label:"x³+1 to 0",A:[1,0,0,1],B:[1],beta:[0,1],p:0,depth:4},
{label:"x³−2x to 0",A:[0,-2,0,1],B:[1],beta:[0,1],p:1,depth:4},
{label:"(x²+x+1)/(x−1) to infinity",A:[1,1,1],B:[-1,1],beta:[1,0],p:1,depth:5},
{label:"(x²−2)/(x²+3x+1) to 0",A:[-2,0,1],B:[1,3,1],beta:[0,1],p:0,depth:5}
];
let records=[],checks=0;
for(let c of cases){let A=c.A.map(BigInt),B=c.B.map(BigInt),d=Math.max(deg(A),deg(B)),beta=c.beta.map(BigInt),M=2**(2*d-2);
let cyc=[],y=beta;for(let i=0;i<c.p;i++){cyc.push(y);y=apply(A,B,d,y)}if(c.p&&!pointEq(y,beta))throw Error("bad period");
let N=[0n,1n],D=[1n],past=[],vecs=[],injs=[],corrections=[],totalCorrection=0,cycPathDegree=1,cycleDegree=1;
if(c.p){for(let i=0;i<c.p;i++){let point=cyc[i],w=cyc[(i+1)%c.p];let F=prim(add(scale(A,w[1]),scale(B,-w[0])));cycleDegree*=degreeAt(F,d,point)}}
for(let L=0;L<=c.depth;L++){let M0=d**L,F=prim(add(scale(N,beta[1]),scale(D,-beta[0]))),vals=Array(M+1).fill(0),ls=layers(F,M0);
for(let [r,item] of ls){for(let u=0;u<L;u++){item.g=quotient(item.g,pgcd(item.g,past[u].F));if(past[u].infV>0)item.inf=false}for(let z of cyc)removePoint(item,z);let k=deg(item.g)+(item.inf?1:0);if(k&&r>M)throw Error("first-hit multiplicity exceeds bound");if(k)vals[r]=k}
vecs.push(vals);if(!c.p){if(vals.reduce((s,v,i)=>s+i*v,0)!==M0)throw Error("weighted identity");checks++}else if(L>=c.p){if(vals.reduce((s,v,i)=>s+i*v,0)!==M0-cycleDegree*d**(L-c.p))throw Error("weighted periodic identity");checks++}
if(L>0){let inj=Array(M+1).fill(0);if(c.p&&L<=c.p){let parent=cyc[(c.p-(L-1))%c.p],child=cyc[(c.p-L)%c.p],pF=prim(add(scale(A,parent[1]),scale(B,-parent[0])));let childDeg=degreeAt(pF,d,child);for(let [r,item] of layers(pF,d)){removePoint(item,child);let k=deg(item.g)+(item.inf?1:0);if(k)inj[r*cycPathDegree]+=k}cycPathDegree*=childDeg}
let C=vals.map((v,m)=>v-d*vecs[L-1][m]-inj[m]),norm=C.reduce((s,a)=>s+Math.abs(a),0);totalCorrection+=norm;if(totalCorrection>6*d-6)throw Error("too much critical transfer");if(C.reduce((s,a,m)=>s+m*a,0)!==0)throw Error("critical transfer not weight preserving");if(inj.reduce((s,a)=>s+a,0)>d-1)throw Error("too much injection");checks+=3;injs.push(inj);corrections.push(C)}
past.push({F,infV:M0-deg(F)});if(L<c.depth){let Nnext=evalHom(A,N,D,d);let Dnext=evalHom(B,N,D,d);N=Nnext;D=Dnext}
}
const sparse=v=>v.flatMap((x,i)=>x?[[i,x]]:[]);
records.push({map:c.label,levels:vecs.map(sparse),injections:injs.map(sparse),criticalCorrections:corrections.map(sparse),totalCorrection,cycleDegree});
}
report({cases:cases.length,checks,records,disclaimer:"Exact finite root multiplicity tests at bounded depth only, not a verification of the moving height inequality."})
}
run(x=>{if(typeof report==='function')report(x);else console.log(JSON.stringify(x,null,2));});
