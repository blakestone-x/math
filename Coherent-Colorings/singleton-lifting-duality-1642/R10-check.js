// Exact GF2 R10 parallel-extension base test. Run Node.
console.log(JSON.stringify((function(){

function rank(v){let b=Array(5).fill(0),z=0;for(let x of v){while(x){let i=31-Math.clz32(x);if(b[i])x^=b[i];else{b[i]=x;z++;break}}}return z}
function check(v){let n=v.length, all=(1<<n)-1;const base=new Uint8Array(1<<n),ms=[];for(let s=0;s<=all;s++){let a=[];for(let j=0;j<n;j++)if(s&(1<<j))a.push(v[j]);if(a.length===5&&rank(a)===5){base[s]=1;ms.push(s)}}if(n===10){return {bases:ms.length,disjoint:ms.filter(s=>base[all^s]).length}}let del=0,ok=new Int32Array(n);for(let B of ms)for(let x=0;x<n;x++)if(!(B&(1<<x))&&base[all^B^(1<<x)]){del|=1<<x;for(let y=0;y<n;y++)if(B&(1<<y))if(base[B^(1<<y)^(1<<x)])ok[x]|=1<<y}
let pairs=0,bad=0;for(let x=0;x<n;x++)for(let y=x+1;y<n;y++)if((del&(1<<x))&&(del&(1<<y))){pairs++;if(!(ok[x]&(1<<y)))bad++}return {bases:ms.length,feasible:del.toString(2).split("1").length-1,pairs,bad}}
let col=[];for(let i=1;i<32;i++)if(i.toString(2).split("1").length===4)col.push(i);
return {col,base:check(col),extensions:col.map(x=>check(col.concat(x)))}

})()));
