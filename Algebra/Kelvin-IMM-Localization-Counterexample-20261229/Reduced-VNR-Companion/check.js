let total=0, failures=0;
for (const [p,m] of [[2,2],[3,2],[5,2],[2,3],[3,3],[2,4]]) {
  let forms=[], accepted=0, num=p**(m*m);
  for(let i=0;i<m;i++){
    forms.push([i]);
    for(let j=i+1;j<m;j++) forms.push([i,j]);
  }
  for(let a=0;a<num;a++){
    let x=a,B=[];
    for(let i=0;i<m*m;i++){B.push(x%p);x=Math.floor(x/p);}
    let ok=forms.every(F=>{
      let v=Array.from({length:m},(_,j)=>
        F.reduce((s,i)=>s+B[i*m+j],0)%p);
      return v.every((u,j)=>u===(F.includes(j)?v[F[0]]:0));
    });
    let scalar=B.every((v,i)=>v===(i%(m+1)===0?B[0]:0));
    if(ok) accepted++;
    if(ok!==scalar) failures++;
  }
  total+=num;
  console.log({p,m,num,accepted});
}
console.log({total,failures});
