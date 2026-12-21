// Verify individual stem/crown launch-column off-diagonal identities.
function run(m,A,len,e,s){
 const x=Array(m).fill(0);
 for(let side=0;side<2;side++){
   const dest=side?m-A:A;
   const q=e+((dest+len-e)&1);
   const d=Math.abs(dest-q);
   if(d>len||(len-d)%2)throw Error("bad stem parity");
   x[e]+=len-d;
   for(let k=Math.min(dest,q);k<Math.max(dest,q);k++)x[k]++;
   x[side?m-1:0]+=s;
 }
 if(x.reduce((p,q)=>p+q,0)!==2*(len+s))throw Error("edge conservation");
 for(let f=0;f<m;f++)if(f!==e){
   const expect=(f===0||f===m-1)?s+1-A:1;
   if(x[f]!==expect)throw Error("off-diagonal");
 }
 return x;
}
let launches=0,short=0,bare=0;
for(let m=3;m<=101;m+=2)for(let A=0;A<2;A++) {
 for(let len=m-1-A;len<=m+7;len++) {
  const sums=Array(m).fill(0);
  for(let e=0;e<m;e++){
   const q=run(m,A,len,e,A?2:0);q.forEach((z,f)=>sums[f]+=z);
   launches++;
  }
  if(!A){if(!sums.every(x=>x===2*len))throw Error("single stem uniform mean");bare++;}
 }
 for(let len=Math.max(1,m-2-A);len<=m+3;len++) for(let e=1;e<m-1;e++) {
  run(m,A,len,e,A?2:0);short++;
 }
}
if(launches!==49400||short!==32499||bare!==450)throw Error(JSON.stringify({launches,short,bare}));
console.log({launches,short,bare});
