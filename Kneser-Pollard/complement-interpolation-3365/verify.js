// Run: node verify.js
// Independent exact finite tests, not prerequisites for the general proof.
function bound(k,d) {
  if(k===1)return 0;
  const J=Math.floor((6*k+3*d+6)/8);
  const E=Math.floor(J*(J-2)/3)-(J-k)*(k+d-J);
  if(J<2||J>k+d||3*E>k*(k-2)||16*E>(2*(k-1)-d)*(2*(k-1)+3*d))
    throw Error("threshold");
  return E;
}
function test(mod) {
  const N=mod.reduce((x,y)=>x*y,1), end=(1<<N)-1;
  const idx=Array.from({length:N},(_,i)=>i);
  const plus=idx.map(i=>idx.map(j=>{
    let k=0, f=1;
    for(const p of mod) { k+=f*((Math.floor(i/f)+Math.floor(j/f))%p); f*=p; }
    return k;
  }));
  const elems=Array.from({length:end+1},(_,s)=>idx.filter(i=>s&(1<<i)));
  const sz=elems.map(z=>z.length);
  const shift=elems.map(z=>idx.map(i=>z.reduce((x,j)=>x|(1<<plus[i][j]),0)));
  const sets=idx.length?elems.map((_,s)=>s).filter(s=>s>0&&shift[s].every(v=>v>=s)):[];
  const stat={group:mod.join("x"),thresholds:0,positive:0,covered:0,extra:0,uncovered:0};
  function fail(A,B,t,why){throw Error(JSON.stringify([mod,A,B,t,why]));}
  for(let i=0;i<sets.length;i++)for(let j=i;j<sets.length;j++){
    const A=sets[i],B=sets[j],a=sz[A],b=sz[B],r=idx.map(()=>0);
    for(const x of elems[A])for(const y of elems[B])r[plus[x][y]]++;
    for(let t=1;t<=Math.min(a,b);t++){
      stat.thresholds++;
      const D=t*(a+b-t)-r.reduce((z,c)=>z+Math.min(t,c),0);
      if(D<=0)continue;
      stat.positive++;
      const X=idx.reduce((z,g)=>r[g]>=t?z|(1<<g):z,0);
      if(!X)fail(A,B,t,"empty");
      const s=a+b-sz[X]-t;
      const k=Math.min(t,s,a-t,a-s,b-t,b-s,...(X===end?[]:[N-a-b+t,N-a-b+s]));
      if(k<1)fail(A,B,t,"parameter");
      if(D<=bound(k,Math.abs(t-s))){stat.uncovered++;continue;}
      stat.covered++;
      if(3*D<=t*(t-2))stat.extra++;
      const H=idx.filter(z=>shift[X][z]===X), h=H.length, m=Math.floor((t-1)/h),u=t-m*h;
      const cosets=[...new Set(idx.map(i=>H.reduce((z,x)=>z|(1<<plus[i][x]),0)))];
      const hulls=(A)=>cosets.reduce((arr,c)=>{
        const next=[];
        for(const U of arr) {
          if(sz[A&c]<u)next.push(U);
          if(sz[c&~A]<h-u)next.push(U|c);
        }
        return next;
      },[0]);
      const Us=hulls(A),Vs=hulls(B);
      let ok=false;
      for(const U of Us)for(const V of Vs) {
        const l=sz[A&~U]+sz[B&~V],rho=sz[U&~A]+sz[V&~B];
        if(l>=u||rho>=h-u||D>(u-l)*(h-rho-u))continue;
        if(sz[X]!==sz[U]+sz[V]-(2*m+1)*h)continue;
        if(idx.some(g=>r[g]>=t?r[g]<(m+1)*h-rho:r[g]>m*h+l))continue;
        ok=true;
      }
      if(!ok)fail(A,B,t,"core");
    }
  }
  return stat;
}
const moduli=[[1],[2],[3],[4],[2,2],[5],[6],[7],[8],[2,4],[2,2,2],[9],[3,3],[10],[11],[12],[2,6]];
// Additional balanced cases: transformed threshold beats the unshifted test.
function balanced(j) {
  const N=18*j, t=2*j;
  const H=Array.from({length:3*j},(_,i)=>6*i);
  const B=H.concat(H.map(v=>v+1)),A=B.concat(H.slice(0,j).map(v=>v+2));
  const reps=Array(N).fill(0);
  for(const x of A)for(const y of B)reps[(x+y)%N]++;
  if(reps.some((r,i)=>r!==j*[3,6,4,1,0,0][i%6]))throw Error("counts");
  const D=t*(A.length+B.length-t)-reps.reduce((s,r)=>s+Math.min(t,r),0);
  const x=reps.filter(r=>r>=t).length,s=A.length+B.length-x-t;
  const k=Math.min(t,s,A.length-t,A.length-s,B.length-t,B.length-s,N-A.length-B.length+t,N-A.length-B.length+s);
  if(t!==k||s!==k||D!==j*j||D<=bound(k,0)||3*D>k*(k-2))throw Error("example");
}
for(let j=4;j<=100;j++)balanced(j);
const outputs=moduli.map(test).map(row=>JSON.stringify(row)).join("\n");
globalThis.console?.log(outputs);
outputs;
