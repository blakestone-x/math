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
const I=[0,1],cases=[
{label:"x²+1 to 0",A:[1,0,1],B:[1],beta:[0,1],p:0,depth:6,expect:L=>2**L},
{label:"x² to 1",A:[0,0,1],B:[1],beta:[1,1],p:1,depth:6,expect:L=>L===0?0:2**(L-1)},
{label:"x² to 0",A:[0,0,1],B:[1],beta:[0,1],p:1,depth:6,expect:L=>0},
{label:"x² to -1",A:[0,0,1],B:[1],beta:[-1,1],p:0,depth:6,expect:L=>2**L},
{label:"x²−1 to 0",A:[-1,0,1],B:[1],beta:[0,1],p:2,depth:6,expect:L=>L===0?0:2**(L-1)},
{label:"x²−1 to -1",A:[-1,0,1],B:[1],beta:[-1,1],p:2,depth:6,expect:L=>0},
{label:"2x²−3x+1 to 0",A:[1,-3,2],B:[1],beta:[0,1],p:2,depth:5,expect:L=>L===0?0:L===1?1:3*2**(L-2)},
{label:"x³−(9/2)x²+(9/2)x+1 to 0",A:[2,9,-9,2],B:[2],beta:[0,1],p:3,depth:4},
{label:"x²−2 to 2",A:[-2,0,1],B:[1],beta:[2,1],p:1,depth:6,expect:L=>L===1?1:0},
{label:"x³−3x to 2",A:[0,-3,0,1],B:[1],beta:[2,1],p:1,depth:4,expect:L=>0},
{label:"(x²+1)/x to infinity",A:[1,0,1],B:[0,1],beta:[1,0],p:1,depth:6,expect:L=>L===0?0:2**(L-1)},
{label:"(x²+1)/x to 0",A:[1,0,1],B:[0,1],beta:[0,1],p:0,depth:5,expect:L=>2**L},
{label:"(x²−1)/(x²+1) to 0",A:[-1,0,1],B:[1,0,1],beta:[0,1],p:2,depth:6,expect:L=>L===1?1:0},
{label:"(x²+1)/(x²−1) to infinity",A:[1,0,1],B:[-1,0,1],beta:[1,0],p:2,depth:5},
{label:"1/x² to infinity",A:[1],B:[0,0,1],beta:[1,0],p:2,depth:6,expect:L=>0},
{label:"1/x² to 1",A:[1],B:[0,0,1],beta:[1,1],p:1,depth:6,expect:L=>L===0?0:2**(L-1)},
{label:"x³+1 to 0",A:[1,0,0,1],B:[1],beta:[0,1],p:0,depth:4,expect:L=>3**L},
{label:"x³−2x to 0",A:[0,-2,0,1],B:[1],beta:[0,1],p:1,depth:4,expect:L=>L===0?0:2*3**(L-1)},
{label:"(x²+x+1)/(x−1) to infinity",A:[1,1,1],B:[-1,1],beta:[1,0],p:1,depth:5},
{label:"(x²−2)/(x²+3x+1) to 0",A:[-2,0,1],B:[1,3,1],beta:[0,1],p:0,depth:5},
];
let records=[],checks=0;
for(const c of cases){let A=c.A.map(BigInt),B=c.B.map(BigInt),d=Math.max(deg(A),deg(B)),beta=c.beta.map(BigInt);if(deg(pgcd(A,B))!==0)throw Error("not coprime");let cycle=[],y=beta;
if(c.p){for(let i=0;i<c.p;i++){if(cycle.some(z=>pointEq(y,z)))throw Error("wrong period");cycle.push(y);y=apply(A,B,d,y)}if(!pointEq(y,beta))throw Error("wrong period end")}
else {for(let i=0;i<Math.min(c.depth+2,8);i++){y=apply(A,B,d,y);if(pointEq(y,beta))throw Error("unexpected period")}}
let N=[0n,1n],D=[1n],past=[],s=[],ins=[],losses=[],sumLoss=0,unramCycle=true;
for(let L=0;L<=c.depth;L++){let m=d**L,F=prim(add(scale(N,beta[1]),scale(D,-beta[0]))),g=simple(F),infV=m-deg(F),inf=infV===1;for(let u=0;u<L;u++){g=quotient(g,pgcd(g,past[u].F));if(past[u].infV>0)inf=false}
for(let z of cycle){if(z[1]===0n)inf=false;else{let line=[-z[0],z[1]];g=quotient(g,pgcd(g,line))}}
let count=deg(g)+(inf?1:0);s.push(count);if(c.expect&&count!==c.expect(L))throw Error(c.label+" expected at "+L+": "+count+" vs "+c.expect(L));checks++;
if(L>0){let b=0;if(c.p&&L<=c.p&&unramCycle){let parent=cycle[(c.p-(L-1))%c.p],child=cycle[(c.p-L)%c.p];let total=simplePreimages(A,B,d,parent);let f0=prim(add(scale(A,parent[1]),scale(B,-parent[0])));let sg=simple(f0);let cycChildSimple=child[1]===0n?(d-deg(f0)===1):deg(pgcd(sg,[-child[0],child[1]]))===1;b=total-(cycChildSimple?1:0);unramCycle=cycChildSimple}if(b<0||b>d-1)throw Error("bad injection");let l=d*s[L-1]+b-count;if(l<0)throw Error("negative loss");sumLoss+=l;if(sumLoss>4*d-4)throw Error("too many critical losses");ins.push(b);losses.push(l);checks+=3}
past.push({F,infV});
if(L<c.depth){let n=evalHom(A,N,D,d),z=evalHom(B,N,D,d),gg=gcd(n.reduce((g,v)=>gcd(g,v),0n),z.reduce((g,v)=>gcd(g,v),0n));N=scale(n,1n).map(v=>v/gg);D=scale(z,1n).map(v=>v/gg)}
}
records.push({map:c.label,s,injections:ins,losses,totalLoss:sumLoss});
}
report({cases:cases.length,checks,records,disclaimer:"Exact finite depth tests only; do not test the conditional arithmetic height inequality."})
}
run(x=>{ if(typeof report==='function')report(x);else console.log(JSON.stringify(x,null,2)); });
