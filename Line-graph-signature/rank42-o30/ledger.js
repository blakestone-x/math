/* Rank42 O30 integer split-shore exception ledger. No graph enumeration. */
const tokens=[[1,6,1],[2,6,1],[2,8,1],[3,10,2],[4,11,2],[5,12,3],[6,13,3],
 ...Array.from({length:7},(_,i)=>[i+7,2*(i+7),Math.floor((2*(i+7)-2)/3)])];
function F(n,r,i=0){
 if(!r)return 0;
 return Math.max(-100,...tokens.map(([a,b,c],j)=>j>=i&&a<=r&&b<=n?c+F(n-b,r-a,j):-100));
}
function packing(n,r){
 let a=0;while(r>0){if(r===4&&n<=15)return a+2;r-=r>1&&n<6*r?2:1;n--;a++;}return a;
}
function low(d){return [Infinity,Infinity,14,13,12,11][d]??6}
function check(o,B,s,subset,target){
 let Z=[];
 for(let c=2;c<=B-c;c++){
  let d=B-c;
  for(let n=low(c);n<=o-low(d);n++){
   let m=o-n;
   if(n%2!==c%2||m%2!==d%2||c===2&&n>16||d===2&&m>16||c===3&&n>17||d===3&&m>17)continue;
   for(let q of subset??Array.from({length:s+1},(_,i)=>i)){
    const p=s-q,min=[0,8,10,11,12,13,14];
    if(n<min[q]||m<min[p])continue;
    const r=1+(n-c)/2-q,t=1+(m-d)/2-p;
    if(Math.min(r,t)<1)continue;
    const f=(v,d,q,r)=>Math.min(packing(v,r),F(v,r),Math.floor((3*v-d-2*q)/10));
    const a=f(n,c,q,r),b=f(m,d,p,t);
    if(a+b>target)Z.push([[n,c,q,r,a],[m,d,p,t,b]]);
   }
  }
 }
 return Z;
}

function partitions(n,r,i=0){
 if(!r)return [[]];
 return tokens.flatMap(([a,b,c],j)=>j>=i&&a<=r&&b<=n?partitions(n-b,r-a,j).map(t=>[[a,b,c],...t]):[]);
}
const R1=[1,6,1], R3=[3,10,2], R5=[5,12,3], R7=[7,14,4], R10=[10,20,6];
const rows=[
 [26,11,6,[[R1,R10]]],
 [29,11,6,[[R1,R10]]],
 [23,9,5,[]],
 [29,9,5,[[R1,R1,R7],[R1,R3,R5]]],
 [17,6,3,[]]
];
for(const [n,r,b,expect] of rows){
 const score=t=>t.reduce((a,z)=>a+z[2],0),all=partitions(n,r);
 const bad=all.filter(t=>score(t)>b);
 if(JSON.stringify(bad)!==JSON.stringify(expect))throw Error(JSON.stringify({n,r,b,bad}));
 console.log(JSON.stringify({n,r,max:Math.max(...all.map(score)),bad}));
}
const bad=check(27,9,5,null,4);
if(bad.length)throw Error(JSON.stringify(bad));
console.log("d8t3 two cyclic components, all six allocations:",JSON.stringify(bad));
