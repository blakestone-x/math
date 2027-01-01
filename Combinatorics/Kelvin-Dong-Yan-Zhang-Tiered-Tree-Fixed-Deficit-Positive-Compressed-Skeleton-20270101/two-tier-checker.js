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
function calc(n,k,q){
 let sum=[0n,1n];
 for(let t of trees(k)){let ds=flatten(t);
 for(let l of comps(n-2*k,k)){
  let N=Array(k);for(let i=k-1;i>=0;i--)N[i]=2+l[i]+ds[i].reduce((s,j)=>s+N[j],0);
  let pr=[1n,1n];
  for(let i=0;i<k;i++){
    let c=ds[i],den=fac[c.length]*fac[l[i]],v=[0n,1n];
    function rec(pos,G,S,f){
      if(pos===c.length){v=add(v,mul(f,rat(fac[l[i]+G]*fac[S-G],fac[l[i]+S+1]*den)));return}
      let m=N[c[pos]];
      for(let g=1;g<=m;g++)rec(pos+1,G+g,S+m,mul(f,rat(bin(m,g)*qi(q,g),BigInt(m))))
    }rec(0,0,0,[1n,1n]);pr=mul(pr,v);
  }sum=add(sum,pr)
 }}
 sum=mul(sum,[fac[n-1],1n]);if(sum[1]!==1n)throw Error("not integer");return sum[0];
}
// Direct independent shapes on n-k white nodes, leaf marks arbitrary.
// Internal-marked white has one black block of outdegree+1, unmarked is singleton leaf.
// Direct onto label allocation: recurse all subsets per block, then sigma from labels.
function choose(a,k){if(k===0)return [[]];if(a.length<k)return [];return [...choose(a.slice(1),k-1).map(x=>[a[0],...x]),...choose(a.slice(1),k)]}
function direct(n,k,q){
 let total=0n,assignments=0;
 for(let t of trees(n-k)){let ds=flatten(t),r=ds.length;
 for(let mark of Array.from({length:1<<r},(_,i)=>i).filter(x=>(x&1)&&x.toString(2).replaceAll("0","").length===k)){
  if(ds.some((c,i)=>c.length&&!(mark&(1<<i))))continue;
  let ids=ds.map((_,i)=>i).filter(i=>mark&(1<<i)),B=Array(r),desc=Array(r);
  function rec(at,remaining){
    if(at===ids.length){
      let s=0;
      for(let i=r-1;i>=0;i--){desc[i]=[...(B[i]||[]),...ds[i].flatMap(j=>desc[j])];if(B[i])for(let h=0;h<ds[i].length;h++)s+=desc[ds[i][h]].filter(v=>B[i][0]<v&&v<B[i][h+1]).length;}
      total+=q**BigInt(s);assignments++;return
    }
    let i=ids[at];for(let b of choose(remaining,ds[i].length+1)){B[i]=b;rec(at+1,remaining.filter(x=>!b.includes(x)))}
  }
  rec(0,Array.from({length:n-1},(_,i)=>i+2))
 }}
 return [total,assignments]
}
let cases=0,allocations=0;const rows=[];
for(let n=2;n<=8;n++)for(let k=1;k<=Math.floor(n/2);k++){
 let vals=[];for(let q of [0n,1n,2n,3n]){let a=calc(n,k,q),[b,c]=direct(n,k,q);if(a!==b)throw Error(JSON.stringify({n,k,q:String(q),a:String(a),b:String(b)}));cases++;allocations+=c;vals.push(String(a))}
 rows.push({n,k,values:vals})
}
const result={cases,allocations,rows,status:"PASS"};
if(typeof console!=="undefined")console.log(JSON.stringify(result,null,2));
