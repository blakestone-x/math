"use strict";
function must(x){if(!x)throw Error("core verification failed");}
const H=[];
for(let a=-2;a<=2;a++)for(let b=-2;b<=2;b++)if([0,1,3].includes(a*a+a*b+b*b))H.push([a,b]);
must(H.length===13);
const E1=[...H,[-2,0],[-2,2],[0,-2]], E2=[...H,[-2,0],[0,2],[2,-2]];
const F=H.filter(([a,b])=>!(a===-1&&b===-1)&&!(a===-2&&b===1)).concat([[2,0],[0,2],[-2,2],[2,1]]);
const horizontal=(a,b)=>Array.from({length:4},(_,j)=>[a+j,b]);
const disjointAPs=[
  [H,[horizontal(-2,1)]],
  [E1,[horizontal(-2,1),horizontal(-1,-1),horizontal(-2,0)]],
  [E2,[horizontal(-2,1),horizontal(-1,-1),horizontal(-2,0)]],
  [F,[horizontal(-1,0),horizontal(-1,1)]],
];
for(const [P,lines] of disjointAPs){
 const V=new Set(P.map(p=>p.join())),L=lines.flat().map(p=>p.join());
 must(new Set(L).size===L.length&&L.every(q=>V.has(q)));
}
const T=[];
for(const [b,a,n] of [[0,0,3],[1,-1,4],[2,-1,3],[3,-1,2]])for(let j=0;j<n;j++)T.push([a+j,b]);
must(T.length===12&&horizontal(-1,1).every(p=>T.some(q=>p.join()===q.join())));
const distances=new Set;
for(let i=0;i<T.length;i++)for(let j=0;j<i;j++){
 const a=T[i][0]-T[j][0],b=T[i][1]-T[j][1];distances.add(a*a+a*b+b*b);
}
must([...distances].sort((a,b)=>a-b).join()==="1,3,4,7,9");

const trim=p=>{while(p.length&&p.at(-1)===0n)p.pop();return p;};
const add=(p,q,s=1n)=>trim(Array.from({length:Math.max(p.length,q.length)},(_,i)=>(p[i]??0n)+s*(q[i]??0n)));
function mul0(p,q){
 if(!p.length||!q.length)return [];
 const a=Array(p.length+q.length-1).fill(0n);
 for(let i=0;i<p.length;i++)for(let j=0;j<q.length;j++)a[i+j]+=p[i]*q[j];
 return trim(a);
}
function cosineData(n){
 const C=[[2n],[0n,1n]];
 for(let j=2;j<=14;j++)C.push(add(mul0([0n,1n],C[j-1]),C[j-2],-1n));
 // z has order 13 or 15 for the odd cases; order 28 for the even case.
 const f=n===13?C.slice(1,7).reduce((a,b)=>add(a,b),[1n]):
   n===15?add(add(add(C[4],C[3],-1n),C[1]),[1n],-1n):
   add(add(add(C[6],C[4],-1n),C[2]),[1n],-1n);
 const exp={13:"-1,3,6,-4,-5,1,1",14:"-7,0,14,0,-7,0,1",15:"1,4,-4,-1,1"};
 must(f.join()===exp[n]);
 function red(x){
  x=trim(x.slice());
  while(x.length>=f.length){
   let a=x.at(-1),d=x.length-f.length;
   for(let j=0;j<f.length;j++)x[d+j]-=a*f[j];
   trim(x);
  }
  return x;
 }
 const Cs=C.map(red);
 const D=Array.from({length:Math.floor(n/2)},(_,i)=>red(add([2n],C[(n===14?2:1)*(i+1)],-1n)));
 if(n===13)D.splice(2,0,[1n]); // 4π/13 < π/3 < 6π/13.
 return {Cs,D,mul:(p,q)=>red(mul0(p,q))};
}
function classify(n,axis,sign){
 const {Cs,D,mul}=cosineData(n);
 const J=n===14?Array.from({length:8-axis},(_,i)=>2*i+axis):
  Array.from({length:(n+1)/2},(_,i)=>i).filter(i=>axis!==1||i!==0);
 if(sign<0)J.reverse();
 let tests=0,passes=0,existing=0,missing=0;
 for(let omit=-1;omit<J.length;omit++){
  // At most one distinct q-to-ring distance can be a new color.
  // Its rank may be anywhere. omit=-1 means all levels are old.
  const L=J.filter((_,i)=>i!==omit);
  function choose(K,j){
   if(K.length!==L.length){
    for(let i=j;i<=D.length-(L.length-K.length);i++)choose([...K,i],i+1);
    return;
   }
   tests++;
   const A=add(D[K[0]],D[K[1]],-1n),B=add(Cs[L[1]],Cs[L[0]],-1n);
   must(A.length&&B.length);
   const A2=mul(A,A),B2=mul(B,B),AB=mul(A,B);
   for(let j=0;j<L.length;j++)
    if(add(add(mul(add([1n],D[K[j]],-1n),B2),A2),mul(AB,Cs[L[j]]),-1n).length)return;
   passes++;
   // Passing levels force r=A/B. For n=14 both ±1 are ring
   // vertices on a vertex axis. For the odd cases r=1 is the axis vertex.
   if(n===14){
    must(axis===0&&add(A,B,sign===1?-1n:1n).length===0);existing++;
   }else{
    must(sign===1&&!add(A,B,-1n).length);
    if(n===15&&axis===1)missing++;else existing++;
   }
  }
  choose([],0);
 }
 return [tests,passes,existing,missing];
}
const expected={
 13:[[50,1,1,0],[50,0,0,0]],
 14:[[8,1,1,0],[8,1,1,0],[50,0,0,0],[50,0,0,0]],
 15:[[8,1,1,0],[8,0,0,0],[50,8,0,8],[50,0,0,0]]
};
for(const n of [13,14,15]){
 const rows=[];
 for(const axis of n===13?[0]:[0,1])for(const sign of [1,-1])rows.push(classify(n,axis,sign));
 must(JSON.stringify(rows)===JSON.stringify(expected[n]));
 console.log(JSON.stringify({n,counts:rows,columns:["order-preserving assignments","metric identities","existing vertex","omitted vertex"]}));
}
