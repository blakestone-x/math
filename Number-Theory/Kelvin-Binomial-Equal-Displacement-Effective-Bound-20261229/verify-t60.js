function cmp(n,k,t){
 let a=1n,b=1n,N=BigInt(n),K=BigInt(k),T=BigInt(t);
 for(let j=0n;j<T;j++){a*= (N-j)*(K+j+1n);b*= (N-K-2n*j)*(N-K-2n*j-1n);}
 return a===b?0:a>b?1:-1
}
// Floating root guess only an acceleration. EVERY row is resolved by exact integer comparisons.
// If guess not adjacent, binary search, so floating arithmetic cannot cause skipping.
function scan(t0,t1){
 let results=[];
 for(let t=t0;t<=t1;t++){
  let rows=0,cmpCount=0,hits=[],limit=49*t*t;
  for(let n=2*t+1;n<limit;n++){
   rows++;let lo=1,hi=n-2*t;
   let k=Math.max(lo,Math.min(hi,Math.floor((3-Math.sqrt(5))/2*n-(3*t)/(2*Math.sqrt(5)))));
   function test(k){cmpCount++;return cmp(n,k,t)}
   let c=test(k);
   if(c===0){hits.push([n,k]);continue}
   if(c<0){lo=k+1;if(lo>hi)continue;let d=test(lo);if(d===0){hits.push([n,lo]);continue}if(d>0)continue;lo++}
   else {hi=k-1;if(hi<lo)continue;let d=test(hi);if(d===0){hits.push([n,hi]);continue}if(d<0)continue;hi--}
   while(lo<=hi){let mid=(lo+hi)>>1,d=test(mid);if(!d){hits.push([n,mid]);break}if(d<0)lo=mid+1;else hi=mid-1;}
  }
  results.push({t,rows,cmpCount,hits});
 }
 return results;
}
let r=scan(2,60);console.log(JSON.stringify({totals:r.reduce((a,x)=>[a[0]+x.rows,a[1]+x.cmpCount,a[2]+x.hits.length],[0,0,0]),results:r}));

