'use strict';
// Exact small regression for the forced-smoothing criterion. The proof has no finite premise.
const pairs=[[[0,1],[2,3]],[[0,2],[1,3]],[[0,3],[1,2]]]; // port indices L,R,I,O
function permutations(a){
  if(!a.length)return [[]];
  return a.flatMap((x,i)=>permutations(a.filter((_,j)=>j!==i)).map(b=>[x,...b]));
}
function vectors(k,A){return k===0?[[]]:vectors(k-1,A).flatMap(x=>A.map(y=>[...x,y]));}
const succ=a=>a.map(i=>a[(a.indexOf(i)+1)%a.length]).reduce((p,x,j)=>(p[a[j]]=x,p),[]);
function connected(k,S,M,partial){
  const p=Array.from({length:4*k},(_,i)=>i);
  const f=i=>p[i]===i?i:(p[i]=f(p[i]));
  const join=(a,b)=>{p[f(a)]=f(b);};
  for(let i=0;i<k;i++){
    join(4*i+1,4*((i+1)%k));
    join(4*i+3,4*S[i]+2);
    if(partial&&(M[i]&(M[i]-1))){
      for(let j=1;j<4;j++)join(4*i,4*i+j);
    }else{
      if(![1,2,4].includes(M[i]))throw Error('missing exact choice');
      for(const [x,y] of pairs[Math.log2(M[i])])join(4*i+x,4*i+y);
    }
  }
  return p.every((_,i)=>f(i)===f(0));
}
function brute(k,S,A,i=0,x=[]){
  if(i===k)return connected(k,S,x,false);
  return [1,2,4].some(b=>(A[i]&b)&&brute(k,S,A,i+1,[...x,b]));
}
let total=0;
for(let k=1;k<=4;k++){
 const orders=permutations(Array.from({length:k-1},(_,i)=>i+1)).map(a=>succ([0,...a]));
 for(const S of orders)for(const A of vectors(k,[2,4,3,5,6,7])){
   if(connected(k,S,A,true)!==brute(k,S,A))throw Error(JSON.stringify({k,S,A}));
   total++;
 }
}
function cyclesOne(P){let i=P[0],n=1;while(i!==0){i=P[i];n++;}return n===P.length;}
let orbitTotal=0;
for(let k=1;k<=7;k++)for(const order of permutations(Array.from({length:k-1},(_,i)=>i+1))){
 const S=succ([0,...order]),inv=S.map((_,i)=>S.indexOf(i)),N=S.map((_,i)=>(i+1)%k);
 for(const mask of [2,4]){
   const P=N.map(i=>(mask===2?inv:S)[i]);
   if(cyclesOne(P)!==connected(k,S,Array(k).fill(mask),false))throw Error('orbit formula');
   orbitTotal++;
 }
}
console.log({total,orbitTotal});
