
const arr=[{m:[2,2],h:[0,2],a:[[1,3],[2,2]]},{m:[2,3,2],h:[1,0,4],a:[[2,1],[3,1,3],[1,2]]},{m:[3,2,4],h:[2,0,1],a:[[1,2,2],[4,1],[1,3,2,1]]},{m:[2,2,2,2],h:[0,2,1,4],a:[[2,1],[1,1],[2,3],[3,1]]},{m:[2,3,2,2],h:[3,1,0,2],a:[[1,2],[2,1,2],[3,1],[1,1]]}];
const outputs=[];
for(const {m,h,a} of arr){
 const n=m.length, parent=[],weights=[];let groups=[];for(let i=0;i<n;i++){let g=0;for(let x of a[i]){g|=1<<parent.length;parent.push(i);weights.push(x)}groups.push(g)}
 const q=parent.length, full=(1<<q)-1, sz=[],lo=[],hi=[],z=[],R=[],idx=[];
 for(let b=0;b<=full;b++){let k=0,l=n,r=-1,w=0,ix=[];for(let t=0;t<q;t++)if(b>>t&1){k++;l=Math.min(l,parent[t]);r=Math.max(r,parent[t]);w+=weights[t];ix.push(t)}sz[b]=k;lo[b]=l;hi[b]=r;idx[b]=ix;R[b]=k? r-l:-1;if(k>=2)for(let j=l;j<=r;j++)w+=h[j];z[b]=w;}
 let signed=new Map(),direct=new Map(),flags=0,leaves=0,neg=0,chains=0;
 const add=(map,key,v)=>map.set(key,(map.get(key)||0)+v);
 function chain(S){let j=S.length;if(j===n){if(S.at(-1)!==full)return;chains++;let marks=[];
  function next(k,sgn,rec){if(k===n){flags++;if(sgn<0)neg++;add(signed,JSON.stringify(rec),sgn);return}
   if(k===0){for(let t of idx[S[0]])for(let s of idx[S[0]])if(t!==s)next(1,sgn,[[sz[S[0]],z[S[0]],z[(1<<t)|(1<<s)]-z[1<<s]]]);return}
   let p=S[k-1],b=S[k],extra=b^p;let inside=0,newhub=[];
   for(let t of idx[extra]){if(parent[t]>=lo[p]&&parent[t]<=hi[p])inside|=1<<t;else newhub.push(t)}
   for(let u=inside;;u=(u-1)&inside){let U=p|u;let s=sz[u]%2?-sgn:sgn;
    for(let t of newhub)next(k+1,s,rec.concat([[sz[b]-sz[p],z[b]-z[p],z[U|(1<<t)]-z[U]]]));
    if(!u)break;
   }
  }next(0,1,[]);
  return;
 }
 let p=S.at(-1)||0;
 for(let b=1;b<=full;b++)if((b&p)===p&&b!==p&&sz[b]>=2&&R[b]===j){if(j===n-1&&b!==full)continue;chain(S.concat(b));}
 }chain([]);
 function ord(o,l,r){if(o.length===n){leaves++;function marked(k,rec,w){if(k===n){add(direct,JSON.stringify(rec),w);return}let i=o[k],M=h[i]+a[i].reduce((s,x)=>s+x,0);for(let x of a[i])marked(k+1,rec.concat([[m[i],M,h[i]+x]]),w*(k===0?m[i]-1:1))}marked(0,[],1);return}if(l>0)ord(o.concat(l-1),l-1,r);if(r<n-1)ord(o.concat(r+1),l,r+1)}
 for(let i=0;i<n;i++)ord([i],i,i);
 for(let [k,v] of signed){if(!v)signed.delete(k)}
 if(signed.size!==direct.size)throw Error("size");for(let [k,v] of direct)if(signed.get(k)!==v)throw Error("counts "+k+" "+signed.get(k)+" "+v)
 outputs.push({m,q,chains,signedFlagContributions:flags,negativeContributions:neg,paths:leaves,distinctRecords:direct.size})
}
console.log(JSON.stringify(outputs));