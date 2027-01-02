
function run(n) {
 const es=[]; for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)es.push([i,j]);
 const N=1<<es.length, qr=new Int8Array(N), rr=new Int8Array(N);
 qr.fill(-1);
 let good=0,bad=0,nonnull=0,checks=0;
 for(let mask=0;mask<N;mask++){
   const adj=Array(n).fill(0);
   for(let i=0;i<es.length;i++)if(mask>>i&1){const[a,b]=es[i];adj[a]|=1<<b;adj[b]|=1<<a;}
   let rk=0, a=adj.slice();
   for(let c=0;c<n;c++){
     let j=rk;while(j<n&&!(a[j]>>c&1))j++;
     if(j==n)continue;
     [a[j],a[rk]]=[a[rk],a[j]];
     for(let k=rk+1;k<n;k++)if(a[k]>>c&1)a[k]^=a[rk];
     rk++;
   }
   rr[mask]=rk;
   let found=false;
   for(let v=1;v<(1<<n)&&!found;v++){
     let nullv=true;for(let x of adj){let t=x&v,p=0;while(t){p^=1;t&=t-1;}if(p){nullv=false;break;}}
     if(!nullv)continue;
     let q=0;for(let i=0;i<es.length;i++)if((mask>>i&1)&&(v>>es[i][0]&1)&&(v>>es[i][1]&1))q^=1;
     if(q)found=true;
   }
   if(found){qr[mask]=rk;nonnull++;}
 }
 // Submask dynamic maxima: deletion only to lower integers.
 for(let mask=0;mask<N;mask++){
   for(let t=mask;t;t&=t-1){const b=t&-t;qr[mask]=Math.max(qr[mask],qr[mask^b]);rr[mask]=Math.max(rr[mask],rr[mask^b]);checks++;}
   const adj=Array(n).fill(0);
   for(let i=0;i<es.length;i++)if(mask>>i&1){const[a,b]=es[i];adj[a]|=1<<b;adj[b]|=1<<a;}
   const dp=new Int8Array(1<<n); dp.fill(0);
   for(let s=1;s<(1<<n);s++){
      const b=s&-s, i=31-Math.clz32(b), rest=s^b; dp[s]=dp[rest];
      for(let t=rest&adj[i];t;t&=t-1)dp[s]=Math.max(dp[s],1+dp[rest^(t&-t)]);
   }
   const all=(1<<n)-1, nu=dp[all]; let D=0;
   for(let i=0;i<n;i++)if(dp[all^(1<<i)]==nu)D|=1<<i;
   let dEdge=false;for(let i=0;i<n;i++)if((D>>i&1)&&(adj[i]&D))dEdge=true;
   if(rr[mask]!=2*nu || (qr[mask]==2*nu)!=dEdge)throw Error("failure n="+n+" mask="+mask);
   if(dEdge)bad++;else good++;
 }
 return {n,graphs:N,good,bad,nonnull,submask_updates:checks};
}

for(let n=0;n<=6;n++) console.log(JSON.stringify(run(n)));
