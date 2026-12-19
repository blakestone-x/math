'use strict';
const A=[[2n,3n,2n],[2n,-2n,-3n],[1n,2n,-2n]],W=[-5n,-2n,-3n],Y=[-2n,-1n,1n];
const E=[[1n,0n,0n],[0n,1n,0n],[0n,0n,1n],[-5n,-2n,-4n],[4n,1n,3n]];
const lead=[...A,A[2].map(x=>-x),A[0].map((x,i)=>-x-A[1][i])];
const abs=x=>x<0n?-x:x,dot=(a,b)=>a.reduce((c,x,i)=>c+x*b[i],0n);
function gcd(a,b){a=abs(a);b=abs(b);while(b)[a,b]=[b,a%b];return a;}
function ok(q,msg){if(!q)throw Error(msg);}
function triples(lo,hi){const z=[];for(let a=lo;a<=hi;a++)for(let b=lo;b<=hi;b++)for(let c=lo;c<=hi;c++)if(a||b||c)z.push([a,b,c]);return z;}
const expected=[[0,1],[0,0,0,0,0]];
for(const [row,p] of [2n,5n].entries())for(let m=0n;m<p;m++)
 ok(triples(0n,p-1n).filter(z=>dot(W,z)%p===0n&&A.every((a,j)=>(m*dot(a,z)+z[j])%p===0n)).length===expected[row][Number(m)],'rank census');
const WA=A[0].map((_,j)=>dot(W,A.map(a=>a[j])));
ok(Y[0]*(W[1]*WA[2]-W[2]*WA[1])-Y[1]*(W[0]*WA[2]-W[2]*WA[0])+Y[2]*(W[0]*WA[1]-W[1]*WA[0])===100n,'row determinant');
// Exact coefficient verification for the signed maximal minors of M and its fourth row.
const pol=[...A.map((a,i)=>a.map((x,j)=>[i===j?1n:0n,x])),A[2].map((x,j)=>[W[j]-(j===2?1n:0n),-x])];
const ps=[[0,1,2,1n],[1,2,0,1n],[2,0,1,1n],[1,0,2,-1n],[2,1,0,-1n],[0,2,1,-1n]];
function mul(a,b){const c=Array(a.length+b.length-1).fill(0n);for(let i=0;i<a.length;i++)for(let j=0;j<b.length;j++)c[i+j]+=a[i]*b[j];return c;}
function d3(M){const out=[0n,0n,0n,0n];for(const [i,j,k,s] of ps)mul(mul(M[0][i],M[1][j]),M[2][k]).forEach((c,l)=>out[l]+=s*c);return out;}
const expectedP=[[5n,-27n,70n,0n],[2n,-21n,35n,0n],[4n,-6n,-41n,35n],[1n,-2n,-6n,35n]];
for(const [i,row] of expectedP.entries()){
 const minor=d3(pol.filter((_,j)=>j!==i));
 ok(minor.every((x,j)=>((i+3)%2?-x:x)===row[j]),'signed polynomial minor');
}
const adj=[[10n,10n,-5n],[1n,-6n,10n],[6n,-1n,-10n]];
ok(adj.every((a,i)=>A[0].every((_,j)=>dot(a,A.map(r=>r[j]))===(i===j?35n:0n))),'inverse identity');
const vertices=[[1n,0n,0n],[-1n,0n,0n],[0n,1n,0n],[0n,-1n,0n],[1n,-1n,0n],[-1n,1n,0n],[0n,0n,1n],[0n,0n,-1n]];
ok(adj.every(a=>vertices.every(z=>abs(dot(a,z))<=10n)&&vertices.some(z=>abs(dot(a,z))===10n)),'endpoint dual norms');
const expectedOrders=[[5,-1],[6,0],[5,0],[5,5],[8,-2],[5,-4],[5,-7],[8,0],[5,1],[5,-8],[11,1],[8,2],[8,2]];
for(const [j,z] of triples(-1n,1n).filter(z=>z.find(Boolean)===1n).entries()){
 let s=0n,c=0n;for(const [i,a] of lead.entries()){
  const l=dot(a,z),e=dot(E[i],z);
  if(l)ok(l*(10n*l+e)>0n,'sign change at or beyond m=10');
  s+=abs(l);c+=l>0n?e:l<0n?-e:abs(e);
 }
 ok(s===2n*BigInt(expectedOrders[j][0])&&c===2n*BigInt(expectedOrders[j][1]),'affine order');
}
let checks=0,classes=0;
for(let m=10n;m<=500n;m+=2n){
 const p=[35n*m*m-21n*m+2n,70n*m*m-27n*m+5n,35n*m**3n-41n*m*m-6n*m+4n,35n*m**3n-6n*m*m-2n*m+1n];
 ok(p.every((x,j)=>x>(p[j-1]||0n))&&p.reduce(gcd,0n)===1n,'ordered primitive marks');
 const row=[p[1],p[0],p[2],p[3],0n];
 let best=null;
 for(const z of triples(-3n,3n)){
  const v=lead.map((a,j)=>m*dot(a,z)+dot(E[j],z));
  ok(v.reduce((s,x)=>s+x,0n)===0n&&dot(row,v)===0n,'relation');
  const d=v.reduce((s,x)=>s+abs(x),0n)/2n;
  if(best===null||best>d)best=d;checks++;
 }
 ok(best===5n*m-8n,'first relation order');classes++;
}
console.log({checks,classes,affineDirections:13});
