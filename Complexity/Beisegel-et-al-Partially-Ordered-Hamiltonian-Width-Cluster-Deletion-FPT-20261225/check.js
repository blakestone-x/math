function* perms(a){if(!a.length)yield[];for(let i=0;i<a.length;i++)for(let p of perms(a.filter((_,j)=>i!==j)))yield[a[i],...p]}
function solve(A,P,chains,W,comp){
  const n=A.length,w=chains.length,k=W.length, rank=Array(n);
  chains.forEach((c,i)=>c.forEach((v,j)=>rank[v]=[i,j+1]));
  if(comp.length>k+1)return false;
  const f=chains.map(ci=>chains.map(cj=>Array.from({length:ci.length+1},(_,s)=>{
    let z=0;for(let a=0;a<s;a++)for(let b=0;b<cj.length;b++)if(P[cj[b]][ci[a]])z=Math.max(z,b+1);return z
  })));
  function singleton(cands){return chains.flatMap((ch,i)=>{let domain=ch.flatMap((v,j)=>cands.includes(v)?[j+1]:[]);return domain.length?[{kind:'s',i,domain}]:[]})}
  for(let p of perms(W)){
    let opts=[];
    for(let g=0;g<=k;g++){
      let l=g?p[g-1]:null,r=g<k?p[g]:null, arr=[];
      if(l===null||r===null||A[l][r])arr.push([]);
      for(let Q of comp){
        let L=Q.filter(v=>l===null||A[l][v]),R=Q.filter(v=>r===null||A[r][v]);
        for(let a of singleton(L.filter(v=>R.includes(v))))arr.push([a]);
        for(let a of singleton(L))for(let b of singleton(R))arr.push([a,{kind:'I',Q},b]);
      }
      opts.push(arr);
    }
    function check(steps){
      let D=[],rules=[], num=(steps.length+1)*w;
      let idx=(t,i)=>t*w+i;
      for(let t=0;t<=steps.length;t++)for(let i=0;i<w;i++){
        let m=chains[i].length;
        D[idx(t,i)]=t===0?[0]:t===steps.length?[m]:Array.from({length:m+1},(_,x)=>x)
      }
      if(!steps.length&&n)return false;
      for(let t=0;t<=steps.length;t++)for(let i=0;i<w;i++)for(let j=0;j<w;j++)rules.push([idx(t,j),idx(t,i),x=>f[i][j][x]]);
      for(let t=0;t<steps.length;t++){
        let s=steps[t];
        for(let i=0;i<w;i++){
          let x=idx(t,i),y=idx(t+1,i);
          if(s.kind==='s'){
            let c=i===s.i?1:0;
            rules.push([y,x,a=>a+c],[x,y,b=>b-c]);
            if(c)D[y]=D[y].filter(z=>s.domain.includes(z))
          }else{
            rules.push([y,x,a=>a],[x,y,b=>{
              let z=0;for(let j=0;j<b;j++)if(!s.Q.includes(chains[i][j]))z=j+1;return z
            }])
          }
        }
      }
      if(D.some(d=>!d.length))return false;
      let z=D.map(d=>d[0]);
      for(;;){let change=false;for(let [a,b,g] of rules){let d=g(z[b]);if(z[a]<d){let y=D[a].find(t=>t>=d);if(y===undefined)return false;z[a]=y;change=true}}if(!change)return true}
    }
    function dfs(g,steps){
      if(g>k)return check(steps);
      for(let s of opts[g]){
        let extra=g<k?[{kind:'s',i:rank[p[g]][0],domain:[rank[p[g]][1]]}]:[];
        if(dfs(g+1,[...steps,...s,...extra]))return true
      }return false
    }
    if(dfs(0,[]))return true
  }
  return false
}
function brute(A,P,cyc=false){
 const n=A.length;
 function dfs(path,done){
   if(path.length===n)return !cyc||A[path[0]][path[n-1]];
   for(let v=0;v<n;v++)if(!done[v]&&(!path.length||A[path[path.length-1]][v])&&P.every((r,u)=>!r[v]||u===v||done[u])){
     done[v]=true;if(dfs([...path,v],done))return true;done[v]=false
   }return false
 }
 return dfs([],Array(n).fill(false))
}
function close(P){const n=P.length;for(let k=0;k<n;k++)for(let i=0;i<n;i++)for(let j=0;j<n;j++)if(P[i][k]&&P[k][j])P[i][j]=true;return P}
let seed=178237;function rnd(){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed/2**32}
function ri(n){return Math.floor(rnd()*n)}
let cnt=0,yes=0,no=0,cycCnt=0;
for(let it=0;it<1000;it++){
 let n=1+ri(8),k=ri(Math.min(2,n)+1),W=Array.from({length:k},(_,i)=>i),comp=Array.from({length:1+ri(Math.max(1,Math.min(k+2,n-k)))},()=>[]);
 for(let i=k;i<n;i++)comp[ri(comp.length)].push(i);
 comp=comp.filter(Q=>Q.length);
 let A=Array.from({length:n},()=>Array(n).fill(false)),P=Array.from({length:n},(_,i)=>Array.from({length:n},(_,j)=>i===j));
 for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)A[i][j]=A[j][i]=i<k?rnd()<.5:comp.some(Q=>Q.includes(i)&&Q.includes(j));
 let order=Array.from({length:n},(_,i)=>i);for(let i=n-1;i>0;i--){let j=ri(i+1);[order[i],order[j]]=[order[j],order[i]]}
 let chains=Array.from({length:1+ri(Math.min(3,n))},()=>[]);for(let v of order)chains[ri(chains.length)].push(v);chains=chains.filter(c=>c.length);
 for(let c of chains)for(let i=0;i<c.length;i++)for(let j=i+1;j<c.length;j++)P[c[i]][c[j]]=true;
 for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)if(rnd()<.2)P[order[i]][order[j]]=true;
 close(P);
 let a=solve(A,P,chains,W,comp),b=brute(A,P);if(a!==b)throw Error(JSON.stringify({n,W,comp,chains,A,P,a,b}));
 cnt++;if(a)yes++;else no++;
 if(it<100&&n>=3){
  let z=false;
  for(let s=0;s<n&&!z;s++)for(let t=0;t<n&&!z;t++)if(A[s][t]){
    let PP=P.map(r=>r.slice());for(let i=0;i<n;i++)PP[s][i]=PP[i][t]=true;close(PP);
    if(PP.some((r,i)=>r.some((v,j)=>i!==j&&v&&PP[j][i])))continue;
    z=solve(A,PP,chains,W,comp)
  }
  let bc=brute(A,P,true);if(z!==bc)throw Error(JSON.stringify({cycle:true,n,W,comp,chains,A,P,z,bc}));
  cycCnt++
 }
}
console.log('PASS',cnt,yes,no,cycCnt);
