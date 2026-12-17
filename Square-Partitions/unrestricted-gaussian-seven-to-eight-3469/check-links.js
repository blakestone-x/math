/* Exact finite check for the seven-dimensional hull argument.
   Standard Node.js; arithmetic and every acceptance test are integer. */
'use strict';
const assert = (x) => { if (!x) throw new Error('certificate failed'); };
const range = (n) => Array.from({length:n}, (_,i) => i);
const eid = (x,y) => x<y? ''+x+y : ''+y+x;
const tri = (xs) => [...xs].sort((x,y)=>x-y).join('');
const Eof = (fs) => [...new Set(fs.flatMap(f =>
  [eid(f[0],f[1]),eid(f[0],f[2]),eid(f[1],f[2])]))].sort();
const fstr = ["012 013 023 123","013 014 023 024 123 124","023 025 034 045 123 125 134 145","014 015 023 024 035 123 124 135","023 026 034 045 056 123 126 134 145 156","025 026 034 036 045 123 125 134 145 236","015 016 023 024 035 046 123 124 135 146","014 015 024 026 035 036 123 124 135 236","014 015 023 026 035 046 123 124 135 246"];
const Gs = fstr.map(fs => {const F=fs.split(' '),E=Eof(F),n=E.length/3+2; return {F,E,n};});
// Independently regenerate the graph list by stacking and the two minimum-degree-four seeds.
function* permutations(a) {
  if(!a.length) { yield []; return; }
  for(const i of a) for(const q of permutations(a.filter(j=>i!==j))) yield [i,...q];
}
const perm = [4,5,6,7].map(n=>[...permutations(range(n))]);
const canon = (F,n) => perm[n-4].map(p=>F.map(f=>tri([...f].map(i=>p[i]))).sort().join(' ')).sort()[0];
const by = [new Set([canon(Gs[0].F,4)])];
for(let n=5;n<=7;n++){
  const out=new Set();
  if(n===6)out.add(canon(Gs[2].F,n));
  if(n===7)out.add(canon(Gs[4].F,n));
  for(const fs of by[n-5]) {
    const F=fs.split(' ');
    for(const f of F)out.add(canon(F.filter(g=>g!==f).concat(
      [tri([+f[0],+f[1],n-1]),tri([+f[0],+f[2],n-1]),tri([+f[1],+f[2],n-1])]),n));
  }
  by.push(out);
}
for(let n=4;n<=7;n++){
  const got=Gs.filter(g=>g.n===n).map(g=>canon(g.F,n));
  assert(got.length===by[n-4].size && new Set(got).size===got.length && got.every(g=>by[n-4].has(g)));
}
// Lower angular bounds in units of 10^-6: alpha, p, beta, gamma_CC, gamma_AC.
const A=1403348, P=1150261, B=2300523, C=1823476, G=2229854, TWOPI=6283186;
const lower=[A,P,B,C,G];
function fac(n){let p=1n;for(let j=1n;j<=n;j++)p*=j;return p;}
const D=1000000n;
const den=D**22n*fac(22n);
for(let k=0;k<5;k++){
  const x=BigInt(lower[k]);let c=0n;
  for(let j=0n;j<=11n;j++)c+=((-1n)**j)*x**(2n*j)*D**(22n-2n*j)*fac(22n)/fac(2n*j);
  // Alternating series through the negative x^22 term is a lower bound on cosine.
  if(k===0)assert(6n*c>den);
  if(k===1)assert(c>0n && 6n*c*c>den*den);
  if(k===2)assert(3n*c> -2n*den);
  if(k===3)assert(4n*c> -den);
  if(k===4)assert(c>=0n || 8n*c*c<3n*den*den);
}
assert(710n*1000000n<113n*BigInt(TWOPI)); // pi < 355/113
function masks({F,E,n}) {
  const bits=F.map(f=>Eof([f]).map(e=>1<<E.indexOf(e)));
  const aut=perm[n-4].filter(p=>F.every(f=>F.includes(tri([...f].map(i=>p[i])))))
    .map(p=>E.map(e=>1<<E.indexOf(eid(p[e[0]],p[e[1]]))));
  const out=[];
  outer:for(let m=0;m<1<<E.length;m++){
    const val=Array(n).fill(0);let nG=0;
    for(let j=0;j<F.length;j++){
      const f=F[j], b=bits[j], l=b.map(v=>+(!!(m&v))), s=l.reduce((x,y)=>x+y,0);
      if(s===3)continue outer;
      nG+=+(s===2);
      for(let k=0;k<3;k++){
        const opp=l[[2,1,0][k]];
        val[+f[k]] += s===0?A:s===1?(opp?B:P):(opp?G:C);
      }
    }
    if(nG>=4 || val.some(x=>x>=TWOPI))continue;
    if(aut.some(p=>p.reduce((z,v,i)=>z|(m>>i&1?v:0),0)<m))continue;
    out.push(m);
  }
  return out;
}
const M=Gs.map(masks);
assert(JSON.stringify(M)===JSON.stringify([
  [0,1,3,7,12,13],[0,1,3,7,20,21],[0,328],[37],[],[],[],[],[]
]));
const mat=(n,f)=>range(n).map(i=>range(n).map(j=>f(i,j)));
function det(M) {
  if(!M.length)return 1n;
  let d=0n;
  for(let j=0;j<M.length;j++)if(M[0][j])
    d+=(j%2?-1n:1n)*M[0][j]*det(M.slice(1).map(r=>r.filter((_,i)=>i!==j)));
  return d;
}
const sub = (M,I,J) => I.map(i=>J.map(j=>M[i][j]));
const combos = (a,k) => !k ? [[]] : a.flatMap((x,i)=>combos(a.slice(i+1),k-1).map(z=>[x,...z]));
const table=[];
const seen={};
function cosine(K,i,j,u,v) {
  const a=K[i][i], b=K[i][j], D=a*a-b*b;
  const x=(u,v)=>D*K[u][v]-a*(K[i][u]*K[i][v]+K[j][u]*K[j][v])
       +b*(K[i][u]*K[j][v]+K[j][u]*K[i][v]);
  return [x(u,v), x(u,u)*x(v,v)];
}
function cosIs(c, sg, n, d) {
  return BigInt(sg)*c[0] > 0n && c[0]*c[0]*BigInt(d) === c[1]*BigInt(n);
}
function badSupport(K,V,F) {
  let J=combos(V,4).find(I=>det(sub(K,I,I))>0n);
  assert(J);
  return F.some(f=>{
    const W=[...f].map(Number), v=V.map(j=>det(sub(K,J,[...W,j])));
    return v.some(t=>t>0n)&&v.some(t=>t<0n);
  });
}
for(const j of [4,5]){
  const {F,E,n}=Gs[3], V=range(n).filter(i=>i!==j), L=E.filter((_,i)=>37>>i&1);
  const J=mat(n,(i,j)=>BigInt(i===j?105:L.includes(eid(i,j))?-63:({25:49,34:49}[+eid(i,j)]??21)));
  assert(badSupport(J,V,F.filter(f=>!f.includes(''+j))));
}
for(const T of [0,1,3,7,20,21]) {
  const {E,n}=Gs[1], L=E.filter((_,i)=>T>>i&1);
  const expected={
    0:[2320,96,-112],1:[960,128,-64],3:[80,224,-48],
    7:[208,-160,-48],20:[-64,128,-64],21:[336,-32,-48]
  }[T];
  for(const X of [-1n,0n,1n]) {
    const J=mat(n,(i,j)=>i===j?5n:L.includes(eid(i,j))?-3n:eid(i,j)==='34'?X:1n);
    assert(det(J)===BigInt(expected[0])+X*BigInt(expected[1])+X*X*BigInt(expected[2]));
  }
}
for(let k=0;k<4;k++)for(const m of M[k]){
  const {F,E,n}=Gs[k],V=range(n),L=E.filter((_,i)=>m>>i&1);
  let miss = k===1?{34:{0:-87,1:-63,3:-7,7:-91,20:21,21:-63}[m]}:
    k===2?{1:-63,24:-63,35:-63}:k===3?{25:-63,34:-63,45:-63}:{};
  const K=mat(n,(i,j)=>BigInt(i===j?105:L.includes(eid(i,j))?-63:(miss[+eid(i,j)]??21)));
  const J=combos(V,4).find(I=>det(sub(K,I,I))>0n);
  if(!J){assert(k===0&&m===12);continue;}
  const found=new Set();let bad=false;
  for(const f of F){
    const I=[...f].map(Number);
    const Vd=V.map(i=>det(sub(K,J,[...I,i])));
    if(Vd.some(t=>t>0n)&&Vd.some(t=>t<0n)){bad=true;break;}
    const Q=V.filter(i=>Vd[i]===0n).join('');
    if(Q.length===n){bad=true;break;}
    found.add(Q);
  }
  if(bad){assert(k===1&&m===20);continue;}
  const facets=[...found].sort();
  const type = new Map(facets.map(f=>{
    const W=[...f].map(Number);
    const es=combos(W,2).map(([i,j])=>Number(K[i][j])).sort((x,y)=>x-y).join(',');
    const t = {
      '21,21,21':'A','-63,21,21':'P','-63,-63,21':'G',
      '-63,-63,21,21,21,21':'Q','-91,21,21,21,21,21':'B'
    }[es];
    assert(t);return [f,t];
  }));
  const KK=sub(K,J,J), d=det(KK), nums=range(4).map(j=>det(KK.map(r=>r.map((x,i)=>i===j?1n:x))));
  const spherical=V.every(i=>J.reduce((s,j,l)=>s+K[i][j]*nums[l],0n)===d);
  let radius=null;
  if(spherical){
    let a=15n*d+105n*nums.reduce((x,y)=>x+y,0n),b=40n*d;
    const gcd=(x,y)=>y?gcd(y,x%y):x, g=gcd(a,b);radius=(a/g)+'/'+(b/g);
    if(radius==='1/1')for(const f of facets)if(type.get(f)==='G'){
      const W=[...f].map(Number),O=sub(K,J,W).map(r=>[...r,1n]);
      const i=V.find(i=>!f.includes(''+i));
      assert(det(O)*det(sub(K,J,[...W,i]))>0n);
    }
  }
  for(const e of E) {
    const f=facets.filter(f=>[...e].every(i=>f.includes(i)));
    if(f.length===1)continue; // diagonal of triangulated support face
    assert(f.length===2);
    const [i,j]=[...e].map(Number), [u,v]=f.map(f=>+[...f].find(t=>!e.includes(t)));
    const c=cosine(K,i,j,u,v), t=f.map(f=>type.get(f)).sort().join('');
    assert(c[1]>0n);
    if(t==='AA'&&cosIs(c,-1,2209,2401))
      (seen.AA1??=[]).push([k,m,e]);
    if(t==='AA'&&cosIs(c,-1,1,49))
      (seen.AA2??=[]).push([k,m,e]);
    if(t==='PP'&&L.includes(e)&&cosIs(c,-1,1,9))
      (seen.PP??=[]).push([k,m,e]);
    if(t==='GP'&&L.includes(e)&&cosIs(c,-1,25,27))
      (seen.GP??=[]).push([k,m,e]);
    if(t==='GG'&&L.includes(e)&&cosIs(c,-1,1,9))
      (seen.GG??=[]).push([k,m,e]);
  }
  table.push([k,m,facets.map(f=>type.get(f)+f).join(' '),radius]);
}
const expected=[
  [0,0,'A012 A013 A023 A123','7/16'],
  [0,1,'P012 P013 A023 A123','1/2'],
  [0,3,'G012 P013 P023 A123','3/4'],
  [0,7,'G012 G013 G023 A123','1/1'],
  [0,13,'G012 G013 P023 P123','3/4'],
  [1,0,'A013 A014 A023 A024 A123 A124',null],
  [1,1,'Q0134 A023 A024 A123 A124','1/2'],
  [1,3,'P013 P014 P023 P024 A123 A124',null],
  [1,7,'G013 P014 G023 P024 B1234',null],
  [1,21,'G013 P014 P023 A024 Q1234','3/4'],
  [2,0,'A023 A025 A034 A045 A123 A125 A134 A145','1/2'],
  [2,328,'Q0123 Q0245 A034 A125 Q1345','3/4'],
  [3,37,'Q0145 Q0235 A024 Q1234 A135','3/4']
];
assert(JSON.stringify(table)===JSON.stringify(expected));
const special={
  AA1:[[1,0,'01'],[1,0,'02'],[1,0,'12']], AA2:[[1,3,'12']],
  PP:[[1,3,'01'],[1,3,'02']], GP:[[1,7,'01'],[1,7,'02']],
  GG:[[0,7,'01'],[0,7,'02'],[0,7,'03'],[1,7,'03']]
};
for(const k of Object.keys(special))assert(JSON.stringify(seen[k])===JSON.stringify(special[k]));
// G6 unit-edge graph in the cross-facet coordinates from the proof.
const gv=range(27);
function adj(i,j) {
  if(i===j)return false;
  if(i>j)return adj(j,i);
  if(j<10)return (i>>1)!==(j>>1);
  if(j===26)return i>=10;
  const X=range(32).filter(a=>range(5).reduce((x,k)=>x^(a>>k&1),0)===0);
  if(i<10)return (X[j-10]>>(i>>1)&1)===(i&1);
  return range(5).reduce((x,k)=>x+((X[i-10]^X[j-10])>>k&1),0)===2;
}
for(const i of gv)assert(gv.filter(j=>adj(i,j)).length===16);
assert(combos(gv,4).filter(J=>combos(J,2).every(([i,j])=>adj(i,j))).length===1080);
console.log('OK:',M.flat().length,'angle masks;',table.length,'metric survivors');
for(const row of table) console.log(...row);
