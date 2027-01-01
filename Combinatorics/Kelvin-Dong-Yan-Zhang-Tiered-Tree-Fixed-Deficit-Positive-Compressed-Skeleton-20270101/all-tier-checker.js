// Exact positive fixed-deficit formula vs direct labeled code trees.
const memo=new Map(), fac=[1n];
for(let i=1;i<=30;i++)fac[i]=fac[i-1]*BigInt(i);
const bin=(n,k)=>k<0||k>n?0n:fac[n]/fac[k]/fac[n-k];
const gcd=(a,b)=>b?gcd(b,a%b):a;
function rat(a,b=1n){let g=gcd(a<0n?-a:a,b);return [a/g,b/g]}
function add(x,y){return rat(x[0]*y[1]+y[0]*x[1],x[1]*y[1])}
function mul(x,y){return rat(x[0]*y[0],x[1]*y[1])}
const qi=(q,g)=>{let s=0n,v=1n;for(let j=0;j<g;j++){s+=v;v*=q}return s};
function comps(n,k){if(k===0)return n===0?[[]]:[];let out=[];for(let i=0;i<=n;i++)for(let c of comps(n-i,k-1))out.push([i,...c]);return out}
function forests(n){if(n===0)return [[]];let a=[];for(let i=1;i<=n;i++)for(let t of trees(i))for(let f of forests(n-i))a.push([t,...f]);return a}
function trees(n){if(!memo.has(n))memo.set(n,forests(n-1));return memo.get(n)}
function flatten(t){let ds=[];function rec(x){let id=ds.length;ds.push([]);for(let c of x)ds[id].push(rec(c));return id}rec(t);return ds}
function choose(a,k){if(k===0)return [[]];if(a.length<k)return [];return [...choose(a.slice(1),k-1).map(x=>[a[0],...x]),...choose(a.slice(1),k)]}
function info(t){let ds=[],pa=[],dep=[];function rec(x,p,d){let id=ds.length;ds.push([]);pa.push(p);dep.push(d%2);for(let c of x)ds[id].push(rec(c,id,d+1));return id}rec(t,-1,0);return {ds,pa,dep}}
function tierset(ids,ds,p,fn){let A=Array(ds.length),m=p.length;function rec(at,left){if(at===ids.length){fn(A,left);return}let w=ids[at];for(let set of choose(Array.from({length:m},(_,i)=>i).filter(i=>left[i]>0),ds[w].length+1)){A[w]=set;let l=left.slice();for(let i of set)l[i]--;rec(at+1,l)}}rec(0,p.slice())}
function intervals(ds,pa,B,A){let I=Array(ds.length);for(let b of B){let a=A[pa[b]],j=a[ds[pa[b]].indexOf(b)+1];I[b]=i=>a[0]<i&&i<j}return I}
function compressed(p,k,q){
 let n=p.reduce((a,b)=>a+b,0),sum=[0n,1n];
 for(let t=1;t<=k;t++)for(let tree of trees(k+t)){
  let {ds,pa,dep}=info(tree),B=ds.map((_,i)=>i).filter(i=>dep[i]),W=ds.map((_,i)=>i).filter(i=>!dep[i]);if(B.length!==k||W.some(i=>!ds[i].length))continue;
  tierset(W,ds,p,(A,s)=>{
   let I=intervals(ds,pa,B,A),groups=new Map();for(let i=0;i<p.length;i++){let z=B.map(b=>I[b](i)?1:0).join("");if(!groups.has(z))groups.set(z,[]);groups.get(z).push(i)}
   let sig=[...groups.keys()],ss=sig.map(z=>groups.get(z).reduce((x,i)=>x+s[i],0));
   let pref=[1n,1n];for(let i=0;i<sig.length;i++){pref=mul(pref,rat(fac[ss[i]],groups.get(sig[i]).reduce((x,j)=>x*fac[s[j]],1n)))}
   let L=Array.from({length:ds.length},()=>Array(sig.length).fill(0));
   function alloc(z){
    if(z<sig.length){for(let v of comps(ss[z],k)){B.forEach((b,i)=>L[b][z]=v[i]);alloc(z+1)}return}
    let ell=L.map(c=>c.reduce((a,b)=>a+b,0)),N=Array(ds.length);
    for(let i=ds.length-1;i>=0;i--)N[i]=dep[i]?ds[i].length+ell[i]+1+ds[i].reduce((s,w)=>s+N[w]-1,0):1+ds[i].reduce((s,b)=>s+N[b],0);
    let exponent=0;
    for(let w of W)for(let b=pa[w];b>=0;b=pa[b])if(dep[b])exponent+=A[w].filter(I[b]).length;
    for(let y of B)for(let b=y;b>=0;b=pa[b])if(dep[b])for(let z=0;z<sig.length;z++)if(sig[z][B.indexOf(b)]==="1")exponent+=L[y][z];
    let pr=mul(pref,[q**BigInt(exponent),1n]);
    for(let b of B){
     let d=ds[b].length,den=fac[d]*L[b].reduce((s,v)=>s*fac[v],1n),val=[0n,1n];
     function gsum(at,G,S,x){if(at===d){val=add(val,mul(x,rat(fac[ell[b]+G]*fac[S-G],fac[ell[b]+S+1]*den)));return}
      let m=N[ds[b][at]];for(let g=1;g<=m;g++)gsum(at+1,G+g,S+m,mul(x,rat(bin(m,g)*qi(q,g),BigInt(m))))
     }gsum(0,0,0,[1n,1n]);pr=mul(pr,val)
    }sum=add(sum,pr)
   }alloc(0)
  })
 }sum=mul(sum,[fac[n-1],1n]);if(sum[1]!==1n)throw Error("fraction");return sum[0]
}
function direct(p,k,q){let n=p.reduce((a,b)=>a+b,0),tot=0n,count=0;
 for(let tree of trees(n)){let {ds,pa,dep}=info(tree),B=ds.map((_,i)=>i).filter(i=>dep[i]),W=ds.map((_,i)=>i).filter(i=>!dep[i]);if(B.length!==k)continue;
  tierset(W,ds,p,(A,s)=>{if(s.some(x=>x))return;let I=intervals(ds,pa,B,A),ex=0;
   for(let w of W)for(let b=pa[w];b>=0;b=pa[b])if(dep[b])ex+=A[w].filter(I[b]).length;
   let blocks=Array(ds.length),desc=Array(ds.length);
   function rec(at,remaining){if(at===B.length){let e=ex;for(let i=ds.length-1;i>=0;i--){desc[i]=[...(blocks[i]||[]),...ds[i].flatMap(j=>desc[j])];if(dep[i])for(let h=0;h<ds[i].length;h++)e+=desc[ds[i][h]].filter(v=>blocks[i][0]<v&&v<blocks[i][h+1]).length}tot+=q**BigInt(e);count++;return}
    let i=B[at];for(let sub of choose(remaining,ds[i].length+1)){blocks[i]=sub;rec(at+1,remaining.filter(v=>!sub.includes(v)))}
   }rec(0,Array.from({length:n-1},(_,i)=>i+2))
  })
 }return [tot,count]
}
let cases=0,allocations=0; for(let n=2;n<=6;n++)for(let m=2;m<=n;m++)for(let p0 of comps(n-m,m)){
 let p=p0.map(x=>x+1);for(let k=1;k<=n-Math.max(...p);k++)for(let q of [0n,1n,2n]){
  let a=compressed(p,k,q),[b,c]=direct(p,k,q);if(a!==b)throw Error(JSON.stringify({p,k,q:String(q),a:String(a),b:String(b)}));cases++;allocations+=c;
 }
}
let result={cases,allocations,status:"PASS"};if(typeof console!=="undefined")console.log(JSON.stringify(result,null,2));