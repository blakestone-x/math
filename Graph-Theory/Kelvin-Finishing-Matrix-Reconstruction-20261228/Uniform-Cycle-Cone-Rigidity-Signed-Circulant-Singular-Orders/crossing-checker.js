// Exact modular cross-check of crossing-chord derivative coefficients.
// Independently differentiate absorbing-set hitting probabilities on cycle paths.
// Run node checker.js. The cone transversality proof is analytic.
let results=[];
for(const p of [1009,1013]){
 const mod=x=>((x%p)+p)%p,iv=Array(p).fill(0);
 for(let d=1;d<p;d++)for(let j=1;j<p;j++)if(d*j%p===1){iv[d]=j;break}
 let comparisons=0,nterms=0;
 for(let n=4;n<=10;n++){
  let chords=[];for(let i=0;i<n;i++)for(let j=0;j<n;j++)if(j!==i&&j!==(i+1)%n&&j!==(i+n-1)%n)chords.push([i,j]);
  let d=chords.length,idx=Array.from({length:n},()=>[]);chords.forEach(([i,j],s)=>idx[i].push([j,s]));
  let D=Array.from({length:n*n},()=>new Int32Array(d));
  for(let y=0;y<n;y++)for(let mask=1;mask<1<<n;mask++)if(mask>>y&1){
   let B=Array.from({length:n},(_,i)=>i).filter(i=>mask>>i&1);
   if(B.length<=1||B.length===n)continue;
   let h=new Int32Array(n);h[y]=1;let seg=[];
   for(let j=0;j<B.length;j++){
    let l=B[j],r=B[(j+1)%B.length],dist=(r-l+n)%n,ids=[];
    for(let t=1;t<dist;t++){
     let id=(l+t)%n;h[id]=mod(((l===y?dist-t:0)+(r===y?t:0))*iv[dist]);ids.push(id)
    }
    seg.push([dist,ids])
   }
   for(let [dist,ids] of seg)for(let t=1;t<dist;t++){
    let x=ids[t-1],row=x*n+y;
    for(let u=1;u<dist;u++){
     let i=ids[u-1],g=mod(2*Math.min(t,u)*(dist-Math.max(t,u))*iv[dist]*(B.length%2?1:-1));
     for(let [j,c] of idx[i]){D[row][c]=mod(D[row][c]+g*(h[j]-h[(i+1)%n]));nterms++}
    }
   }
  }
  for(let [x,y] of chords){
   let L=(y-x+n)%n-1,M=n-2-L;
   for(let c=0;c<d;c++){
    let [z,w]=chords[c],r1=(z-x+n)%n,r2=(w-x+n)%n,predicted=0;
    if(r1>=1&&r1<=L&&r2>=L+2&&r2<n){
     let j=r1,k=n-r2;predicted=mod(j*(M+1-k)*iv[L]*iv[L+1]*iv[M]*iv[M+1])
    }else if(r2>=1&&r2<=L&&r1>=L+2&&r1<n){
     let j=n-r1,k=r2;predicted=mod(j*(L+1-k)*iv[L]*iv[L+1]*iv[M]*iv[M+1])
    }
    let direct=mod(D[x*n+y][c]-iv[2]*(D[((x+1)%n)*n+y][c]+D[((x+n-1)%n)*n+y][c])+(x===z&&y===w?iv[n-1]:0));
    if(direct!==predicted)throw Error([p,n,x,y,z,w,direct,predicted].join(" "));comparisons++;
   }
  }
 }
 results.push({p,comparisons,nterms,result:"PASS"})
}
console.log(JSON.stringify(results));
// Actual output:
// [{"p":1009,"comparisons":10640,"nterms":598060,"result":"PASS"},{"p":1013,"comparisons":10640,"nterms":598060,"result":"PASS"}]