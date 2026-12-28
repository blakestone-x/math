// Exact BigInt finite independent-style fixture for full nonedge fairness reduction.
function gcd(a,b){while(b){[a,b]=[b,a%b]}return a<0n?-a:a}
function R(n,d=1n){n=BigInt(n);d=BigInt(d);if(d<0n){n=-n;d=-d}let g=gcd(n,d);return[n/g,d/g]}
const add=([a,b],[c,d])=>R(a*d+b*c,b*d), sub=([a,b],[c,d])=>R(a*d-b*c,b*d), mul=([a,b],[c,d])=>R(a*c,b*d), div=([a,b],[c,d])=>R(a*d,b*c), cmp=([a,b],[c,d])=>a*d-b*c, fmt=([a,b])=>a+'/'+b;
function check(a,B,yes){
  let N=a.length,r=2,L=3*N+3,V=(r+1)*L,grp=v=>Math.floor(v/L), u=i=>i, w=(j,i)=>j*L+i;
  let E=Array.from({length:V},()=>Array(V).fill(false)), p=[], q=Array.from({length:V},()=>R(0));
  for(let x=0;x<V;x++)for(let y=x+1;y<V;y++){
    if(grp(x)===grp(y))continue;let missing=grp(x)===0&&x<N&&y%L===x;
    if(missing)p.push([x,y]);else E[x][y]=E[y][x]=true;
  }
  for(let i=0;i<N;i++)E[u(i)][N+i]=E[N+i][u(i)]=true;
  for(let j=1;j<=r;j++)for(let i=0;i<N;i++)for(let h=1;h<=2;h++){let x=w(j,i),y=j*L+h*N+i;E[x][y]=E[y][x]=true}
  let d=r*L-r+1,D=r*L+1,tau=sub(R(1),R(1,d+1)),g=R(2,D*(D+1)),alpha=div(sub(R(1),tau),sub(R(2,D),mul(g,R(1,r))));
  if(cmp(alpha,R(0))<=0n||cmp(alpha,R(1))>=0n)throw 'alpha';
  for(let i=0;i<N;i++)q[u(i)]=R(1,N);
  for(let j=1;j<=r;j++){for(let i=0;i<N;i++)q[w(j,i)]=mul(alpha,R(a[i],r*B));q[j*L+3*N]=sub(R(1),alpha)}
  let degree=E.map(row=>row.reduce((s,x)=>s+Number(x),0)),outside=E.map((row,x)=>row.reduce((s,b,y)=>s+Number(b&&grp(x)!==grp(y)),0));
  if(p.length!==N*r||degree.some(x=>x<1))throw 'candidate graph/degree';
  for(let j=0;j<=r;j++){let total=q.slice(j*L,(j+1)*L).reduce(add,R(0));if(cmp(total,R(1))!==0n)throw 'q sum'}
  let best=R(0),count=0,opt=null,passing=0;
  function rec(k,used,added,mask){
    if(used>N)return;
    if(k===p.length){count++;
      let scores=Array.from({length:r+1},()=>R(0));
      for(let v=0;v<V;v++)if(q[v][0]!==0n)scores[grp(v)]=add(scores[grp(v)],mul(q[v],R(outside[v]+added[v],degree[v]+added[v])));
      let lo=scores.reduce((x,y)=>cmp(x,y)<0n?x:y);
      let x=added.slice(0,N);if(cmp(scores[0],tau)>0n)throw 'item upper';
      if(cmp(lo,tau)>=0n){passing++;if(x.some(z=>z!==1))throw 'item exclusivity';
        for(let j=1;j<=r;j++)if(a.reduce((s,z,i)=>s+z*added[w(j,i)],0)!==B)throw 'bin total'}
      if(cmp(lo,best)>0n){best=lo;opt=mask};return;
    }
    rec(k+1,used,added,mask);const[x,y]=p[k];added[x]++;added[y]++;rec(k+1,used+1,added,mask|(1n<<BigInt(k)));added[x]--;added[y]--;
  }
  rec(0,0,Array(V).fill(0),0n);
  if((passing>0)!==yes||((cmp(best,tau)===0n)!==yes))throw 'decision mismatch';
  let deltaI=R(2,N*d*(d+1)*(d+2)),deltaB=mul(alpha,mul(g,R(1,r*B))),delta=cmp(deltaI,deltaB)<0n?deltaI:deltaB;
  if(!yes&&cmp(best,sub(tau,delta))>0n)throw 'gap';
  return {a,B,N,r,L,V,candidates:p.length,checked:count,tau:fmt(tau),alpha:fmt(alpha),optimum:fmt(best),gap:fmt(sub(tau,best)),claimedGap:fmt(delta),passing,bestMask:opt.toString()};
}
let result=[check([4,4,4,4,5,5],13,true),check([4,4,4,4,4,6],13,false)];
console.log(JSON.stringify(result,null,2));
