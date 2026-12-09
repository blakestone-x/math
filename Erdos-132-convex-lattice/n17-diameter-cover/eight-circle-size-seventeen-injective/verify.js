// Node.js >=16. Exact off-circle audit for eight anchors in an angular
// progression of at most ten terms, with seventeen signed differences.
// BigInt polynomials are in X = 2*cos(theta), without numerical roots.
const Z=0n,O=1n;
const sq=x=>m(x,x);
const zero=x=>x.every(y=>y===Z);
const trim=a=>{while(a.length>1&&!a.at(-1))a.pop();return a;};
const plus=(a,b,k=O)=>trim(Array.from({length:Math.max(a.length,b.length)},(_,j)=>(a[j]??Z)+(b[j]??Z)*k));
const scale=(a,k)=>trim(a.map(x=>x*k));
function m(a,b){let c=Array(a.length+b.length-1).fill(Z);for(let i=0;i<a.length;i++)for(let j=0;j<b.length;j++)c[i+j]+=a[i]*b[j];return trim(c);}
const ig=(a,b)=>{if(a<Z)a=-a;if(b<Z)b=-b;while(b)[a,b]=[b,a%b];return a;};
function primitive(a){
 if(zero(a))return [Z];let g=a.reduce((u,v)=>ig(u,v),Z);if(a.at(-1)<Z)g=-g;
 return a.map(x=>x/g);
}
function gcd(a,b){
 a=primitive(a);b=primitive(b);
 while(!zero(b)){
   if(b.length===1)return [O];
   const B=b.at(-1);
   while(a.length>=b.length&&!zero(a)){
     const d=a.length-b.length,A=a.at(-1);
     a=primitive(scale(a,B).map((v,i)=>v-A*(b[i-d]??Z)));
   }
   [a,b]=[b,a];
 }
 return a;
}
function quot(a,b){
 a=primitive(a);b=primitive(b);
 const B=b.at(-1), q=Array(Math.max(1,a.length-b.length+1)).fill(Z);
 while(a.length>=b.length&&!zero(a)){
  const d=a.length-b.length,A=a.at(-1);
  for(let i=0;i<q.length;i++)q[i]*=B;
  q[d]+=A;
  a=trim(scale(a,B).map((v,i)=>v-A*(b[i-d]??Z)));
 }
 if(!zero(a))throw Error("nonexact division");
 return primitive(q);
}

function ck(ok,msg){if(!ok)throw Error(msg);}
function remove(a,f){
 let g;
 while(a.length>1&&(g=gcd(a,f)).length>1)a=quot(a,g);
 return a;
}


function pal(a,b){for(let i=0;i<a.length;i++)if(a[i]!==b[i])return a[i]-b[i];return 0;}
function signatures(){
 const a=[];
 for(let m=8;m<=10;m++)for(let mask=0;mask<(1<<(m-2));mask++){
  const I=[0];for(let i=1;i<m-1;i++)if(mask&(1<<(i-1)))I.push(i);I.push(m-1);
  if(I.length!==8)continue;
  const D=[...new Set(I.flatMap((x,i)=>I.slice(i+1).map(y=>y-x)))].sort((a,b)=>a-b);
  if(D.length!==8)continue;
  const J=I.slice().reverse().map(x=>m-1-x);
  if(pal(I,J)>0)continue;
  a.push({m,I,D});
 }
 return a;
}
const C=[[2n],[0n,1n]],U=[[0n],[1n]];
for(let i=2;i<=40;i++){
 C.push(plus(m(C[1],C.at(-1)),C.at(-2),-O));
 U.push(plus(m(C[1],U.at(-1)),U.at(-2),-O));
}
const o=x=>C[Math.abs(x)], b=x=>x>=0?U[x]:scale(U[-x],-O);
const Delta=plus([2n],C[1],-O),Delta2=sq(Delta),M=plus([4n],sq(C[1]),-O);
function audit({m:ord,I,D}){
 const w=D.map(x=>plus([2n],C[x],-O));
 const k=I.find(j=>I.includes(j-1)&&I.includes(j+1));
 if(k===undefined)throw Error("no consecutive triple");
 const rest=I.filter(j=>Math.abs(j-k)>1).map(j=>j-k);
 const badPhase=Array.from({length:ord===9?17:18},(_,i)=>plus(C[i+1],[2n],-O));
 const memo=new Map;
 function strip(g){
  if(zero(g)||g.length===1)return g;
  const key=primitive(g).join(",");
  if(!memo.has(key)){
   let h=g;
   for(const p of badPhase)h=remove(h,p);
   memo.set(key,h);
  }
  return memo.get(key);
 }
 let total=0,ident=0,phase=0,further=0,res=0,generic=0;
 const rows=[];
 for(let u=0;u<8;u++)for(let v=0;v<8;v++)for(let z=0;z<8;z++){
  total++;
  const A=plus(plus(w[u],w[z]),scale(w[v],2n),-O),B=plus(w[u],w[z],-O),ctr=gcd(A,B);
  const ee=plus(m(sq(A),M),m(sq(B),Delta2));
  const unit=plus(ee,scale(m(Delta2,M),4n),-O);
  if(zero(unit)||zero(ctr)){ident++;continue;}
  const F=plus(plus(m(sq(plus(A,scale(Delta,2n),-O)),M),m(sq(B),Delta2)),scale(m(m(w[v],Delta2),M),4n),-O);
  function prune(g){return remove(remove(strip(g),unit),ctr);}
  let gs=[prune(primitive(F))];
  if(gs[0].length===1&&!zero(gs[0])){phase++;continue;}
  for(const j of rest){
   const V=new Map;
   for(let l=0;l<8;l++){
    const f=primitive(plus(plus(scale(m(Delta,plus(w[l],w[v],-O)),2n),m(A,plus([2n],o(j),-O)),-O),m(m(B,Delta),b(j))));
    for(const g of gs){
     const q=prune(gcd(g,f));
     if(q.length>1||zero(q))V.set(q.join(","),q);
    }
   }
   gs=[...V.values()];
   if(!gs.length)break;
  }
  if(!gs.length){further++;continue;}
  for(const g of gs){
   res++;
   if(zero(g))generic++;
   rows.push({u,v,z,g:g.map(String),A:A.map(String),B:B.map(String)});
  }
 }
 return {ord,I,D,k,rest,total,ident,phase,further,res,generic,rows};
}

const expected=[[9,[0,1,2,3,4,5,6,8],[1,2,3,4,5,6,7,8],1,[2,3,4,5,7],512,20,57,435,0,0],[9,[0,1,2,3,4,5,7,8],[1,2,3,4,5,6,7,8],1,[2,3,4,6,7],512,20,57,435,0,0],[9,[0,1,2,3,4,6,7,8],[1,2,3,4,5,6,7,8],1,[2,3,5,6,7],512,20,57,435,0,0],[9,[0,1,2,3,5,6,7,8],[1,2,3,4,5,6,7,8],1,[2,4,5,6,7],512,20,57,435,0,0],[10,[0,2,3,4,5,6,7,9],[1,2,3,4,5,6,7,9],3,[-3,2,3,4,6],512,18,54,440,0,0]];
const list=signatures();
if(list.length!==5)throw Error("signature coverage changed");
for(let j=0;j<list.length;j++){
 const {rows,...r}=audit(list[j]);
 const actual=[r.ord,r.I,r.D,r.k,r.rest,r.total,r.ident,r.phase,r.further,r.res,r.generic];
 if(rows.length||JSON.stringify(actual)!==JSON.stringify(expected[j]))throw Error("angular AP verification changed");
 console.log(JSON.stringify(r));
}
