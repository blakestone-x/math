'use strict';
const assert=require('node:assert/strict'),fs=require('node:fs'),crypto=require('node:crypto');
function gcd(a,b){a=a<0n?-a:a;b=b<0n?-b:b;while(b)[a,b]=[b,a%b];return a;}
function fr(n,d=1n){if(d<0n){n=-n;d=-d;}if(!d)throw Error('zero denominator');const g=gcd(n,d);return [n/g,d/g];}
const fra=(a,b)=>fr(a[0]*b[1]+a[1]*b[0],a[1]*b[1]),frm=(a,b)=>fr(a[0]*b[0],a[1]*b[1]),frn=x=>fr(-x[0],x[1]),frd=(a,b)=>fr(a[0]*b[1],a[1]*b[0]);
const q=(a,b=0)=>[fr(BigInt(a)),fr(BigInt(b))],one=q(1),z=q(0),two=q(2),three=fr(3n),a=(x,y)=>x.map((v,i)=>fra(v,y[i])),n=x=>x.map(frn),s=(x,y)=>a(x,n(y)),m=([a,b],[c,d])=>[fra(frm(a,c),frm(three,frm(b,d))),fra(frm(a,d),frm(b,c))];
const d=(x,[a,b])=>{const u=fra(frm(a,a),frn(frm(three,frm(b,b))));return m(x,[frd(a,u),frd(frn(b),u)]);};
const gj=x=>x.flat().map(String).join(','),sign=a=>a<0n?-1:a>0n?1:0;
function cmp(x,y){
 const [a,b]=s(x,y),A=sign(a[0]),B=sign(b[0]);if(A===0)return B;if(B===0||A===B)return A;
 const C=sign(fra(frm(a,a),frn(frm(three,frm(b,b))))[0]);return A*C;
}
const eq=(x,y)=>gj(x)===gj(y),vsub=(a,b)=>a.map((v,i)=>s(v,b[i])),norm=([x,y])=>a(m(x,x),m(y,y)),max=L=>L.reduce((a,b)=>cmp(a,b)>=0?a:b);
function matrix(p,L){const D=Array.from({length:9},()=>Array(9).fill(z));let k=0;for(let i=0;i<9;i++)for(let j=i+1;j<9;j++)D[i][j]=D[j][i]=L[p[k++]];return D;}
function allCenters(V,L){
 const H=new Set(),by=[];
 for(let i=0;i<9;i++)for(let j=0;j<i;j++)for(let k=0;k<j;k++){
  const [x,y]=vsub(V[j],V[i]),[u,v]=vsub(V[k],V[i]);
  const det=s(m(x,v),m(y,u));if(eq(det,z))continue;
  const A=d(s(norm(V[j]),norm(V[i])),two),B=d(s(norm(V[k]),norm(V[i])),two),w=[d(s(m(A,v),m(y,B)),det),d(s(m(x,B),m(A,u)),det)];
  const rr=V.map(a=>norm(vsub(w,a)));if(new Set(rr.map(gj)).size>4||rr.some(r=>cmp(r,z)<=0||cmp(r,max(L))>=0||L.some(u=>eq(u,r))))continue;
  const code=w.map(gj).join(';');if(H.has(code))continue;H.add(code);by.push({center:code,radii:[...new Set(rr.map(gj))]});
 }
 return by;
}

const sha=['1af9e30a2612fa9bbd7264b56d7a6e232ee03d31','5ce4dbc4d289fea9be3faa707068c88035da2a5d'];
assert.equal(process.argv.length,4);
const [P,S]=process.argv.slice(2).map((file,i)=>{const b=fs.readFileSync(file,'utf8');
 assert.equal(crypto.createHash('sha1').update('blob '+Buffer.byteLength(b,'utf8')+'\0').update(b,'utf8').digest('hex'),sha[i]);return JSON.parse(b);});
assert.equal(P.n,9);assert.equal(P.patterns.length,635);assert.equal(S.by_pattern.length,635);
const old4=P.patterns.map((p,i)=>[p,i]).filter(([p])=>Math.max(...p)+1<=4).map(([p,i])=>i);
assert.deepEqual(old4,[61,97,123,330]);
for(const i of old4)assert.equal(S.by_pattern[i].solutions.length,1);
const sol=i=>S.by_pattern[i].solutions[0],colors=[1,3,4,7].map(x=>q(x));
const templates=[
 [[0,0],[1,0],[0,1],[-1,1],[-1,0],[0,-1],[1,-1],[1,1],[-1,2]],
 [[0,0],[1,0],[0,1],[-1,1],[1,-1],[1,1],[-1,0],[2,-1],[0,2]]
].map(L=>L.map(([x,y])=>[d(q(2*x+y),two),d(q(0,y),two)]));
function identify(D,V){
 const G=V.map(A=>V.map(B=>norm(vsub(A,B))));
 const L=[],used=Array(9).fill(false);
 function walk(){
  const i=L.length;if(i===9)return L.slice();
  for(let k=0;k<9;k++)if(!used[k]&&L.every((j,b)=>eq(D[i][b],G[k][j]))){
   used[k]=true;L.push(k);const z=walk();if(z)return z;L.pop();used[k]=false;
  }
  return null;
 }
 return walk();
}
const rational=[];
for(const [i,w] of [[61,[7,3,1,4]],[330,[3,7,4,1]]]){
 const o=sol(i);assert.equal(o.f,null);
 const L=o.lengths.map(x=>{const [a,b='1']=x.split('/');return [fr(BigInt(a)*BigInt(w[0]),BigInt(b)),fr(0n)];});
 assert.deepEqual(L.map(gj),w.map(x=>gj(q(x))));
 const D=matrix(P.patterns[i],L),match=templates.map(V=>identify(D,V));
 assert.equal(match.filter(Boolean).length,1);
 const j=match.findIndex(Boolean),out=allCenters(templates[j],colors);
 assert(out.length<8);rational.push({i,template:j,match:match[j],count:out.length});
}
assert.deepEqual(rational.map(o=>o.count).sort((a,b)=>a-b),[4,7]);
// 97: the four chord colors of a regular nonagon of squared circumradius 1/3.
assert.deepEqual(sol(97),{f:['-1/9','1','-2','1'],lengths:[['1','0','0'],['0','4','-3'],['2','-5','3'],['0','1','0']]});
const A=matrix(P.patterns[97],[0,1,2,3].map(i=>q(i)));
const E=A.map((r,i)=>r.map((a,j)=>eq(a,q(3))?j:-1).filter(i=>i>=0));
assert(E.every(L=>L.length===2));
const cycle=[0,E[0][0]];while(cycle.length<9){const x=E[cycle.at(-1)].find(j=>j!==cycle.at(-2));assert(!cycle.includes(x));cycle.push(x);}
assert(E[cycle.at(-1)].includes(0));
const chord=[null,3,1,0,2];for(let a=0;a<9;a++)for(let b=0;b<a;b++)assert(eq(A[cycle[a]][cycle[b]],q(chord[Math.min(a-b,9-a+b)])));
// Reduce 4(4t-3t²)-3(4t-3t²)² using t³=(1/9)-t+2t².
const f=[fr(0n),fr(16n),fr(-60n),fr(72n),fr(-27n)];
for(let i=4;i>=3;i--){const z=f[i];f[i-3]=fra(f[i-3],frm(z,fr(1n,9n)));f[i-2]=fra(f[i-2],frn(z));f[i-1]=fra(f[i-1],frm(z,fr(2n)));f[i]=fr(0n);}
assert.deepEqual(f.slice(0,3).map(x=>x.map(String)),[['2','1'],['-5','1'],['3','1']]);
assert.deepEqual(sol(123),{f:['1','-14','1'],lengths:[['1','0'],['1/2','1/2'],['1/4','1/4'],['0','1']]});
const exceptional=[];
for(const e of [-1,1]){
 const T=q(7,4*e),half=d(a(one,T),two),quarter=d(half,two),L=[one,half,quarter,T],D=matrix(P.patterns[123],L);
 const X=D.map(L=>d(a(one,s(L[0],L[1])),two));X[0]=z;
 const V=D.map((L,j)=>[X[j],s(a(L[0],D[3][0]),a(L[3],m(two,m(X[j],X[3]))))]);
 for(let i=0;i<9;i++)for(let j=0;j<i;j++)assert(eq(norm(vsub(V[i],V[j])),D[i][j]));
 const outside=allCenters(V,L);assert.equal(outside.length,4);exceptional.push({e,circumcenters:outside});
}
console.log(JSON.stringify({old4,rational,nonagonCycle:cycle,exceptional}));
