// Finite independent diagnostic of the three-line rank deficiency only.
const res=[];
for(const p of [3,5,7,11,13,17,19,23,29,31,37]){
 const mod=x=>((x%p)+p)%p;
 const pow=(a,n)=>{let x=1;for(let i=0;i<n;i++)x=mod(x*a);return x};
 const inv=x=>pow(x,p-2);
 const pts=[];
 for(let x=0;x<p;x++)for(let y=0;y<p;y++)if(x===0||y===0||mod(x+y)===0)pts.push([x,y]);
 const moment=[];
 for(let d=0;d<=p-1;d++)for(let l=0;l<=d;l++)moment.push(pts.map(([x,y])=>mod(pow(x,l)*pow(y,d-l))));
 let rank=0;
 for(let c=0;c<pts.length;c++){
  const pivot=moment.findIndex((row,i)=>i>=rank&&row[c]!==0);
  if(pivot<0)continue;
  [moment[pivot],moment[rank]]=[moment[rank],moment[pivot]];
  const iv=inv(moment[rank][c]);
  moment[rank]=moment[rank].map(x=>mod(x*iv));
  for(let row=rank+1;row<moment.length;row++){
   const f=moment[row][c];if(f)moment[row]=moment[row].map((x,i)=>mod(x-f*moment[rank][i]));
  }
  rank++;
 }
 if(pts.length!==3*p-2||rank>3*p-3||pts.length-rank<1)throw Error("moment deficiency");
 res.push({p,points:pts.length,rank,deficit:pts.length-rank});
}
console.log(JSON.stringify({status:"PASS",cases:res},null,2));
