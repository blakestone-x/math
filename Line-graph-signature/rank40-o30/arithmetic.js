/* Rank40 O30 integer split-shore exception ledger. No graph enumeration. */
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
for(const [name,args] of Object.entries({
 d4t0:[26,8,4,null,4],d6t1blocked:[24,8,5,[0,5],3],d6t1adjacent:[25,9,5,[0,5],3],
 d6t2:[28,6,4,null,5],d6t3:[27,9,3,null,5],d8t3:[27,9,5,[0,5],4]
})) console.log(name,JSON.stringify(check(...args)));
