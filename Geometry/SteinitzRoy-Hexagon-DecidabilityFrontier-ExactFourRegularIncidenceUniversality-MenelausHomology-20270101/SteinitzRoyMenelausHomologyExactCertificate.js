// Exact finite diagnostics. Run with node; no packages.
function primeField(p) {
  const n=x=>((x%p)+p)%p;
  const add=(x,y)=>n(x+y), neg=x=>n(-x), mul=(x,y)=>n(x*y);
  const pow=(x,e)=>{let a=1;while(e){if(e%2)a=mul(a,x);x=mul(x,x);e=Math.floor(e/2)}return a};
  return {q:p,add,neg,mul,inv:x=>{if(!x)throw Error("zero inverse");return pow(x,p-2)}};
}
function gf16(){
 const mul=(x,y)=>{let z=0;for(let i=0;i<4;i++){if(y&1)z^=x;y>>=1;x<<=1;if(x&16)x^=19;}return z};
 const inv=x=>{if(!x)throw Error("zero inverse");for(let y=1;y<16;y++)if(mul(x,y)==1)return y;throw Error("not field")};
 return {q:16,add:(x,y)=>x^y,neg:x=>x,mul,inv};
}
function engine(F) {
 const {add,neg,mul,inv}=F,sub=(a,b)=>add(a,neg(b));
 const sum=A=>A.reduce(add,0), scale=(a,v)=>v.map(x=>mul(a,x));
 const vadd=(a,b)=>a.map((x,i)=>add(x,b[i]));
 const dot=(a,b)=>sum(a.map((x,i)=>mul(x,b[i])));
 const cross=(a,b)=>[sub(mul(a[1],b[2]),mul(a[2],b[1])),sub(mul(a[2],b[0]),mul(a[0],b[2])),sub(mul(a[0],b[1]),mul(a[1],b[0]))];
 const isZero=v=>v.every(x=>x===0), normalize=v=>{let a=v.find(x=>x!==0);return a===undefined?null:scale(inv(a),v).join(",")};
 function assert(x,msg){if(!x)throw Error(msg);}
 function check(S){
   const {P,L,I}=S;let count=0;
   assert(P.every(p=>!isZero(p))&&L.every(l=>!isZero(l)),"zero vector");
   assert(new Set(P.map(normalize)).size===P.length,"point duplicate");
   assert(new Set(L.map(normalize)).size===L.length,"line duplicate");
   for(let j=0;j<L.length;j++)for(let i=0;i<P.length;i++){
     assert((dot(P[i],L[j])===0)===I[j].includes(i),"flag mismatch "+i+","+j);
     count++;
   }
   return count;
 }
 function tile(a,b){
   const gamma=mul(a,b);assert(a!==0&&a!==1&&b!==0&&b!==1&&gamma!==0&&gamma!==1,"illegal");
   const e=[[1,0,0],[0,1,0],[0,0,1]], P=e.map(v=>v.slice()), u=[1,1,neg(1)], t=[a,b,inv(gamma)];
   for(let i=0;i<3;i++)P.push(vadd(e[i],scale(u[i],e[(i+1)%3])));
   for(let i=0;i<3;i++)P.push(vadd(e[i],scale(mul(t[i],u[i]),e[(i+1)%3])));
   const I=[[0,1,3,6],[1,2,4,7],[2,0,5,8],[3,4,5],[6,7,8]];
   const L=I.map(row=>cross(P[row[0]],P[row[1]]));
   // Extract direct side coordinates, then compare with t_i and output inverse.
   for(let i=0;i<3;i++){
     const j=(i+1)%3;
     const r=mul(P[3+i][j],inv(P[3+i][i]));
     const v=mul(P[6+i][j],inv(P[6+i][i]));
     assert(mul(v,inv(r))===t[i],"frame value");
   }
   assert(mul(mul(t[0],t[1]),t[2])===1,"Menelaus");
   return {P,L,I};
 }
 function degrees(S){
   const d=S.P.map(()=>0);S.I.forEach(row=>row.forEach(i=>d[i]++));return d;
 }
 function pad(S,r,M,ts){
   const cols=[0,1,2].map(j=>M.map(row=>row[j]));
   assert(dot(cols[0],cross(cols[1],cols[2]))!==0,"singular placement");
   const co=[cross(cols[1],cols[2]),cross(cols[2],cols[0]),cross(cols[0],cols[1])];
   const lin=(C,x)=>[0,1,2].reduce((p,i)=>vadd(p,scale(x[i],C[i])),[0,0,0]);
   const P0=S.P.map(p=>lin(cols,p)), L0=S.L.map(l=>lin(co,l));
   const n=P0.length, m=L0.length, P=[],L=[],I=[];
   for(let i=0;i<r;i++){
     let t=ts[i];for(let [a,b,c] of P0)P.push([a,b,mul(c,t)]);
     for(let j=0;j<m;j++){let [a,b,c]=L0[j];L.push([a,b,mul(c,inv(t))]);I.push(S.I[j].map(x=>i*n+x));}
   }
   let d=degrees(S);
   for(let j=0;j<n;j++)if(d[j]<r){
      L.push(cross([0,0,1],P0[j]));I.push(ts.map((_,i)=>i*n+j));
   }
   for(let j=0;j<m;j++)if(S.I[j].length<r){
      let idx=P.length;P.push(cross([0,0,1],L0[j]));
      for(let i=0;i<r;i++)I[i*m+j].push(idx);
   }
   let T={P,L,I};check(T);assert(degrees(T).every(x=>x<=r)&&I.every(row=>row.length<=r),"degree bound");return T;
 }
 return {tile,check,degrees,pad};
}
let tiles=0, flags=0;
for(let F of [primeField(5),primeField(11),primeField(13),primeField(23),gf16()]){
 let E=engine(F), c=0;
 for(let a=2;a<F.q;a++)for(let b=2;b<F.q;b++)if(F.mul(a,b)!==1){
   flags+=E.check(E.tile(a,b));c++;
 }
 tiles+=c;console.log("field",F.q,"tiles",c);
}
console.log("tiles",tiles,"incidence evaluations",flags);
const F=primeField(1000003), E=engine(F);
let seed=78234833;
function rand(){seed=(1664525*seed+1013904223)>>>0;return seed%F.q;}
let S=E.tile(2,3);E.check(S);
for(let round=1;round<=2;round++){
 let T=null,k=0;
 for(;k<1000;k++){
   const M=Array.from({length:3},()=>Array.from({length:3},rand));
   try {T=E.pad(S,4,M,[1,2,3,4]);break;}catch{}
 }
 if(!T)throw Error("no padding witness");S=T;
 console.log("padding round",round,"points",S.P.length,"lines",S.L.length,"flags",S.I.reduce((a,b)=>a+b.length,0),"attempts",k+1,"evaluations",E.check(S));
}
if(S.P.length!==152||S.L.length!==152||E.degrees(S).some(x=>x!==4)||S.I.some(row=>row.length!==4))throw Error("not exact n4");
console.log("PASS");
