let count=0, thresholds=0;
for(const p of [3,5,7,11,13,17,19,23,29,31,37]){
 const mod=x=>((x%p)+p)%p;
 const pow=(a,n)=>{let v=1;for(let i=0;i<n;i++)v=mod(v*a);return v};
 for(let r=0;r<p;r++)for(let j=1;j<p;j++){
  let countsum=0;
  for(let x=1;x<p;x++)countsum+=Math.floor((j*x-r)/p);
  if(countsum!==(j-1)*(p-1)/2-Math.max(r-1,0))throw Error("integer sum");
  for(let l=1;l<=p-2;l++){
   let lhs=0,rhs=0,shift=0;
   for(let x=1;x<p;x++){
    const a=pow(x,p-2); const w=pow(a,l);
    lhs=mod(lhs+w*Math.floor((j*x-r)/p));
    rhs=mod(rhs+w*Math.floor(j*x/p));
   }
   for(let v=1;v<r;v++)shift=mod(shift+pow(pow(v,p-2),l));
   if(lhs!==mod(rhs-pow(j,l)*shift))throw Error("shifted moment");
   count++;
  }
 }
 for(let m=3;m<=200;m++)if(m%p){
   const h=(p-1)/2,rx=Math.ceil(p/m),ry=Math.floor(p/m)>0?p-Math.floor(p/m):0;
   if(!(rx>=1&&rx<=h&&(ry===0||ry>h+1)))throw Error("threshold");
   thresholds++;
 }
}
console.log(JSON.stringify({shifted_moment_checks:count,threshold_checks:thresholds,status:"PASS"}));
