// Exact deterministic enumeration of connected binary profiles with equal row sizes, d_i=1.
// Checks longest interval chain, every shorter chain and synchronized local exponent products.

function comb(a,q){let out=[];function rec(x,j){if(x.length===q){out.push(x);return;}for(let k=j;k<=a.length-q+x.length;k++)rec(x.concat([a[k]]),k+1);}rec([],0);return out;}
function perms(a){let out=[];function rec(p,r){if(p.length)out.push(p);for(let i=0;i<r.length;i++)rec(p.concat(r[i]),r.slice(0,i).concat(r.slice(i+1)));}rec([],a);return out;}
function conn(rows,s){let seen=new Set([0]);for(let q=0;q<s+rows.length;q++)for(let a of rows)if(a.some(i=>seen.has(i)))for(let i of a)seen.add(i);return seen.size===s;}
function good(P,rows){return rows.some(a=>P.every(i=>a.includes(i)))&&rows.every(a=>{let b=P.map((i,k)=>a.includes(i)?k:-1).filter(k=>k>=0);return b.length===0||b[b.length-1]-b[0]+1===b.length;});}
let stats={profiles:0,chains:0,strict:0,product_checks:0,interval_constructions:0};
for(let s=2;s<=5;s++)for(let n=1;n<=Math.min(s,4);n++){let rr=comb(Array.from({length:s},(_,i)=>i),n);for(let q=1;q<=Math.min(4,rr.length);q++)for(let rows of comb(rr,q)){if(!conn(rows,s))continue;stats.profiles++;let all=perms(Array.from({length:s},(_,i)=>i)),P=[];for(let a of all){stats.chains++;if(a.length>P.length&&good(a,rows))P=a;}if(P.length<n)stats.strict++;for(let len=2;len<=P.length;len++){let Q=P.slice(0,len),K=len+1;stats.interval_constructions++;let pos=new Map(Q.map((x,i)=>[x,i]));function alpha(a,b){if(a===b)return 0;if(pos.has(a)&&pos.has(b)&&pos.get(a)<pos.get(b))return pos.get(b)-pos.get(a);return K;}for(let a=0;a<s;a++)for(let b=0;b<s;b++)for(let c=0;c<s;c++){if(a===b||b===c)continue;let supp=rows.filter(z=>z.includes(a)&&z.includes(c));let results=supp.map(z=>z.includes(b)&&alpha(a,b)+alpha(b,c)===alpha(a,c));if(results.some(Boolean)&&!results.every(Boolean))throw Error("not synchronized");stats.product_checks++;if(results.some(Boolean)&&!(pos.has(a)&&pos.has(b)&&pos.has(c)&&pos.get(a)<pos.get(b)&&pos.get(b)<pos.get(c)))throw Error("unexpected product");}if(!good(Q,rows))throw Error("bad prefix");}}}
console.log(JSON.stringify(stats,null,2));

