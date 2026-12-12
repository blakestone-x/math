'use strict';
const assert=require('node:assert/strict');
const G=[-1,0,1].flatMap(x=>[-1,0,1].map(y=>[x,y])),OLD=[2,4,8],ROOT=[1,5];
function gcd(a,b){a=Math.abs(a);b=Math.abs(b);while(b)[a,b]=[b,a%b];return a;}
function bis([x,y],[u,v]){
 let a=2*(x-u),b=2*(y-v),c=x*x+y*y-u*u-v*v,g=gcd(gcd(a,b),c);
 if(a<0||!a&&b<0)g=-g;return [a/g,b/g,c/g];
}
const L=new Map();
for(let i=0;i<9;i++)for(let j=0;j<i;j++){
 const z=bis(G[i],G[j]),k=z.join(',');if(!L.has(k))L.set(k,{z,pairs:[]});L.get(k).pairs.push([i,j]);}
const Ls=[...L.values()],generic={};let live=[],checked=0,valid=[];
for(const {z,pairs} of Ls){
 const P=Array.from({length:9},(_,i)=>i);
 for(const [a,b] of pairs){const x=P[a],y=P[b];for(let i=0;i<9;i++)if(P[i]===y)P[i]=x;}
 const n=new Set(P).size;generic[n]=(generic[n]||0)+1;if(n<=6)live.push(z);
}
function check(x0,x1,y0,y1,n,d,kind){
 checked++;
 const s=Math.floor(Math.sqrt(d));if(s*s===d){x0+=x1*s;y0+=y1*s;x1=y1=0;}
 const E=new Set(OLD.map(x=>(x*n*n)+',0'));
 for(const [x,y] of G){
  const a=x0-x*n,b=y0-y*n,A=a*a+b*b+d*(x1*x1+y1*y1),B=2*(a*x1+b*y1);
  assert(Number.isSafeInteger(A)&&Number.isSafeInteger(B));
  if(B===0&&(A===0||ROOT.some(r=>A===r*n*n)))return;
  E.add(A+','+B);
 }
 if(E.size<=6)valid.push({x0,x1,y0,y1,n,d,E:[...E],kind});
}
for(let i=0;i<Ls.length;i++)for(let j=0;j<i;j++){
 const [a,b,c]=Ls[i].z,[e,f,g]=Ls[j].z,n=a*f-b*e;if(n)check(c*f-b*g,0,a*g-c*e,0,n,0,'intersection');
}
for(const [a,b,c] of live)for(const [x,y] of G)for(const r of OLD){
 const z=c-a*x-b*y,n=a*a+b*b,d=r*n-z*z;if(d>=0){
 check(x*n+a*z,-b,y*n+b*z,a,n,d,'line');
 if(d)check(x*n+a*z,b,y*n+b*z,-a,n,d,'line');
 }}

assert.equal(Ls.length,20);assert.deepEqual(generic,{6:8,8:12});
assert.equal(checked,578);assert.equal(valid.length,60);
const uniq=new Set();
for(const z of valid){
 assert.equal(z.x1,0);assert.equal(z.y1,0);
 const X=2*z.x0/z.n,Y=2*z.y0/z.n;assert(Math.abs(X)===1&&Math.abs(Y)===1);
 uniq.add([X,Y].join(','));
}
assert.deepEqual([...uniq].sort(),['-1,-1','-1,1','1,-1','1,1']);
console.log(JSON.stringify({bisectors:Ls.length,genericLevels:generic,candidateEvaluations:checked,passingEvaluations:valid.length,twiceOutsideCoordinates:[...uniq].sort()}));

