// exact finite checker: all simple graphic matroid pairs on <=10 labels are 3-colorable
const edges=[];for(let i=0;i<5;i++)for(let j=i+1;j<5;j++)edges.push([i,j]);
function forest(mask){let p=[0,1,2,3,4];function f(i){while(p[i]!==i)i=p[i];return i;}for(let i=0;i<10;i++)if(mask>>i&1){let x=f(edges[i][0]),y=f(edges[i][1]);if(x===y)return false;p[x]=y}return true}
const good=Array.from({length:1024},(_,i)=>forest(i));let cols=[];
for(let a=1;a<1024;a++)if((a&1)&&good[a]){let r=1023^a;for(let b=r;b;b=(b-1)&r)if(good[b]&&good[r^b]&&(b&(-b))===(r&(-r)))cols.push([a,b,r^b])}
if(cols.length!==1620)throw Error("color count"); 
let stats={partitions:0,maxfirst:0};function part(rem,groups){if(!rem.length){stats.partitions++;let ct=cols.findIndex(c=>groups.every(g=>c.every(b=>{let x=b&g;return (x&(x-1))===0})));if(ct<0)throw Error("bad "+groups);stats.maxfirst=Math.max(stats.maxfirst,ct);return}let r=rem[0];part(rem.slice(1),groups.concat([1<<r]));for(let i=1;i<rem.length;i++){let s=rem[i];part(rem.filter(x=>x!==r&&x!==s),groups.concat([(1<<r)|(1<<s)]));for(let j=i+1;j<rem.length;j++){let t=rem[j];part(rem.filter(x=>x!==r&&x!==s&&x!==t),groups.concat([(1<<r)|(1<<s)|(1<<t)]))}}}
part([...Array(10).keys()],[]);if(stats.partitions!==61136)throw Error("partition count");
let pp=[...Array(10).keys()],count=0,maxfirst=0;
function rec(i){if(i===10){count++;let found=false;for(let j=0;j<cols.length;j++){let c=cols[j],ok=true;for(let b of c){let v=0;while(b){let z=b&(-b);b^=z;v|=1<<pp[31-Math.clz32(z)]}if(!good[v]){ok=false;break}}if(ok){found=true;maxfirst=Math.max(maxfirst,j);break}}if(!found)throw Error("bad perm "+pp);return}for(let j=i;j<10;j++){[pp[i],pp[j]]=[pp[j],pp[i]];rec(i+1);[pp[i],pp[j]]=[pp[j],pp[i]]}}
rec(0);if(count!==3628800)throw Error("permutation count");console.log({status:"PASS",normalizedK5ColorCount:cols.length,...stats,permutations:count,maxfirstPermutation:maxfirst});