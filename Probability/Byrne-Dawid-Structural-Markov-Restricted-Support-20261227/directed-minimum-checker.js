// Exact independent 3-vertex support rank certification and 4-vertex witness test.
// A DAG is represented by its incoming-parent bit sets.
function catalog(n) {
  let edges=[]; for(let i=0;i<n;i++) for(let j=i+1;j<n;j++) edges.push([i,j]);
  let V=(1<<n)-1, classes=new Map;
  function t(pa) {
    let v=Array(1<<n).fill(0);v[0]=1;
    for(let j=0;j<n;j++){v[pa[j]|1<<j]++;v[pa[j]]--;}return v;
  }
  function dag(pa) {
    let m=0;for(let i=0;i<n;i++){let r=-1;
      for(let j=0;j<n;j++)if(!(m>>j&1)&&!(pa[j]&~m)){r=j;break;}
      if(r<0)return false;m|=1<<r;
    }return true;
  }
  for(let a=0;a<3**edges.length;a++){
    let b=a,pa=Array(n).fill(0);
    for(let [i,j]of edges){let k=b%3;b=Math.floor(b/3);if(k===1)pa[j]|=1<<i;if(k===2)pa[i]|=1<<j;}
    if(!dag(pa))continue;
    let stat=t(pa),key=stat.join(',');
    if(!classes.has(key))classes.set(key,{pa,t:stat,anc:{}});
    let D=classes.get(key);
    for(let A=0;A<=V;A++){
      if(!pa.every((p,i)=>!(A>>i&1)||!(p&~A)))continue;
      let D_A=Array(n).fill(0),D_R=pa.slice(),seen=0;
      for(let i=0;i<n;i++)if(A>>i&1){D_A[i]=pa[i];D_R[i]=seen;seen|=1<<i;}
      let pair=[t(D_A).join(','),t(D_R).join(',')];
      if(D.anc[A]&&D.anc[A].join('|')!==pair.join('|'))throw Error('Noninvariance');
      D.anc[A]=pair;
    }
  }
  return {ds:[...classes.values()],t};
}
function rank(M){
  if(!M.length)return 0;
  let a=M.map(r=>r.map(BigInt)),r=0;
  let gcd=(a,b)=>{a=a<0n?-a:a;b=b<0n?-b:b;while(b)[a,b]=[b,a%b];return a;};
  for(let c=0;c<a[0].length&&r<a.length;c++){
    let i=r;while(i<a.length&&a[i][c]===0n)i++;if(i===a.length)continue;
    [a[r],a[i]]=[a[i],a[r]];let d=a[r][c];
    for(let i=r+1;i<a.length;i++){let q=a[i][c];if(!q)continue;
      for(let j=c;j<a[i].length;j++)a[i][j]=d*a[i][j]-q*a[r][j];
      let g=a[i].reduce(gcd,0n);if(g>1n)a[i]=a[i].map(v=>v/g);
    }r++;
  }return r;
}
let {ds}=catalog(3);
let meta=0,bad=[],dist={};
for(let m=1;m<1<<ds.length;m++){
  let F=ds.filter((_,i)=>m>>i&1),R=[],ok=true;
  for(let A=0;A<8;A++){
    let pairs=F.map((f,i)=>f.anc[A]?[...f.anc[A],i]:null).filter(Boolean),
      a=new Set(pairs.map(x=>x[0])),b=new Set(pairs.map(x=>x[1]));
    if(a.size*b.size!==pairs.length){ok=false;break;}
    for(let [x,y,i]of pairs)for(let [z,w,j]of pairs){
      let a=pairs.find(p=>p[0]===x&&p[1]===w)[2],b=pairs.find(p=>p[0]===z&&p[1]===y)[2],
      r=Array(F.length).fill(0);r[i]++;r[j]++;r[a]--;r[b]--;R.push(r);
    }
  }
  if(ok){meta++;let rc=rank(F.map(f=>f.t)),rr=rank(R);
    dist[F.length]=(dist[F.length]||0)+1;
    if(rc+rr!==F.length)bad.push([m,rc,rr,F.length]);}
}
let four=catalog(4),F=[[6,0,0,0],[6,0,0,1],[0,13,0,0],[0,13,0,1]].map(pa=>four.ds.find(D=>four.t(pa).join(',')===D.t.join(',')));
let events=[...Array(16).keys()].map(A=>{let pairs=F.map(f=>f.anc[A]).filter(Boolean);
  return [A,pairs.length,new Set(pairs.map(p=>p[0])).size,new Set(pairs.map(p=>p[1])).size]});
if(events.some(e=>e[2]>1&&e[3]>1))throw Error('four witness failure');
if(F[0].t.some((v,j)=>v+F[3].t[j]!==F[1].t[j]+F[2].t[j]))throw Error('relation failure');
if(ds.length!==11||meta!==93||bad.length||four.ds.length!==185)throw Error('catalog failure');
console.log(JSON.stringify({three:{classes:ds.length,meta,bad,dist},four:{classes:four.ds.length,events,statRank:rank(F.map(D=>D.t))}},null,2));