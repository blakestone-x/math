const assert=require('node:assert/strict');
const fixtures=[
 {N:11,path:[1,3,4,7,10],R:[2,5,6,8,9,11],d:5,target:23,fit:[[6,8,9]],moves:[2,-2,-2,-2,-2,-2]},
 {N:12,path:[1,3,10,5,6,4],R:[2,7,8,9,11,12],d:1,target:25,fit:[[2,11,12]],moves:[-4,2,2,-4,-4,-4]},
];
const sum=A=>A.reduce((s,x)=>s+x,0);
const omit=(A,i)=>A.filter((_,j)=>j!==i);
function sub(A,n){return A.filter((_,j)=>(n>>j)&1)}
function single(A,d){
 if(!A.length)return -d;
 return Math.max(...A.map((x,j)=>x<d?single(omit(A,j),d-x):-single(omit(A,j),x-d)));
}
function whole(A,d){
 const s=sum(A);
 if(!A.length||s<d)return s-d;
 let v=-Infinity;
 for(let k=1;k<(1<<A.length);k++){
  const X=sub(A,k), w=sum(X);
  if(w<d||(X.length>1&&w-Math.max(...X)>=d))continue;
  v=Math.max(v,-whole(sub(A,((1<<A.length)-1)^k),w-d));
 }
 return v;
}
function actions(A,d,rec){return A.map((x,j)=>x<d?rec(omit(A,j),d-x):-rec(omit(A,j),x-d))}
for(const f of fixtures){
 const {N,R,d,target,path,fit,moves}=f;
 assert.deepEqual(actions(R,d,single),moves);
 assert.deepEqual(actions(R,d,whole),moves);
 assert.equal(single(R,d),2);assert.equal(whole(R,d),2);
 const hits=[];
 for(let m=0;m<(1<<R.length);m++){
  const s=sub(R,m);if(sum(s)===target)hits.push(s);
 }
 assert.deepEqual(hits,fit);
 assert(R.some((x,i)=>moves[i]>0&&!hits.some(s=>s.includes(x))));
 assert(R.every((x,i)=>!hits.some(s=>s.includes(x))||moves[i]<0));
 for(let blocks=0;blocks<=100;blocks++){
  const R0=new Set(Array.from({length:N+4*blocks},(_,i)=>i+1)), sc=[0,0];
  let p=0, passed=false;
  const play=x=>{
   assert(R0.delete(x));assert(sc[p]<=sc[p^1]);
   sc[p]+=x;passed=sc[p]>=sc[p^1];if(passed)p^=1;
  };
  play(1);
  for(let a=N+1;a<N+4*blocks+1;a+=4){
   for(const x of [a,a+1,a+3,a+2]){play(x);assert(passed);}
   assert.equal(p,1);assert.equal(sc[0]-sc[1],1);
  }
  for(const x of path.slice(1))play(x);
  assert.equal(p,1);assert(passed);assert.equal(sc[0]-sc[1],d);
  const n=N+4*blocks;
  assert.equal(n*(n+1)/4-sc[p],target);assert.deepEqual([...R0],R);
 }
}
console.log('PASS: 12 exact action values by two recurrences, 2 complete subset lists, 202 legal histories');
