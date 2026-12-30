const fixtures=[[2,3,[0,1,1,1]],[5,3,[0,4,1,4]],[7,3,[2,0,0,4]],[11,5,[3,0,0,4]],[11,3,[0,10,1,10]]];
let out=[];
for(const[p,r,D]of fixtures){
  let mod=x=>(x%p+p)%p,I=[1,0,0,1],
    mat=(A,B)=>[mod(A[0]*B[0]+A[1]*B[2]),mod(A[0]*B[1]+A[1]*B[3]),mod(A[2]*B[0]+A[3]*B[2]),mod(A[2]*B[1]+A[3]*B[3])],
    apply=(A,x)=>[mod(A[0]*x[0]+A[1]*x[1]),mod(A[2]*x[0]+A[3]*x[1])],
    add=(x,y)=>[mod(x[0]+y[0]),mod(x[1]+y[1])],
    eq=(A,B)=>A.every((a,i)=>a===B[i]),id=(x,k)=>x[0]+p*x[1]+p*p*k,
    V=Array.from({length:p*p},(_,i)=>[i%p,Math.floor(i/p)]),pow=[I];
  for(let i=1;i<=r;i++)pow.push(mat(pow[i-1],D));
  if(!eq(pow[r],I))throw Error("bad D");
  let lines=new Map;
  for(const x of V.slice(1)){
    let s=Array.from({length:p},(_,i)=>[mod(i*x[0]),mod(i*x[1])]);
    lines.set(s.map(v=>id(v,0)).sort((a,b)=>a-b).join(),s)
  }
  let subspaces=[[[0,0]],...lines.values(),V],
    target=new Set(subspaces.map(X=>X.map(x=>id(x,0)).sort((a,b)=>a-b).join()));
  for(const E of subspaces){
    const set=new Set(E.map(x=>id(x,0)));
    if(!E.every(x=>set.has(id(apply(D,x),0))))continue;
    for(const w of V){
      let elems=[];
      for(let k=0;k<r;k++){
        const dw=apply(pow[k],w),shift=[mod(w[0]-dw[0]),mod(w[1]-dw[1])];
        for(const e of E)elems.push(id(add(e,shift),k))
      }
      target.add(elems.sort((a,b)=>a-b).join())
    }
  }
  let got=new Set, aut=0;
  for(const a of V)for(const b of V){
    const A=[a[0],b[0],a[1],b[1]];
    if(!mod(A[0]*A[3]-A[1]*A[2]))continue;
    for(let t=1;t<r;t++){
      if(!eq(mat(A,D),mat(pow[t],A)))continue;
      for(const w of V){
        aut++;
        let fixed=[],shift=[0,0];
        for(let k=0;k<r;k++){
          if(t*k%r===k){
            for(const x of V)if(eq(add(apply(A,x),shift),x))fixed.push(id(x,k));
          }
          shift=add(shift,apply(pow[t*k%r],w))
        }
        got.add(fixed.sort((a,b)=>a-b).join())
      }
    }
  }
  let row={p,r,aut,target:target.size,got:got.size,
    missing:[...target].filter(x=>!got.has(x)).length,
    extra:[...got].filter(x=>!target.has(x)).length,zero:got.has("0")};
  if(row.extra!==0||row.missing!==(p===2?1:0)||row.zero!==(p!==2))
    throw Error("unexpected fixed subgroup count");
  out.push(row)
}
console.log(JSON.stringify(out));
