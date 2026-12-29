let dcounts={words:0,zero:0,nonzero:0,lead:0,dimensions:0};
function add(a,b,c=1){for(let [k,v] of b){a.set(k,(a.get(k)||0)+c*v);if(!a.get(k))a.delete(k)}return a}
function mulBasis(x,y){if(x.at(-1)!==y[0])return new Map();let d=x.length,r=new Map();for(let s=1;s<d;s++)add(r,new Map([[x.slice(0,s).concat(y.slice(s)).join(","),1]]));for(let s=1;s<d-1;s++)add(r,new Map([[x.slice(0,s).concat(y[0],y.slice(s+1)).join(","),1]]),-1);return r}
function mul(a,b){let r=new Map();for(let [x,u]of a)for(let[y,v]of b)add(r,mulBasis(x.split(",").map(Number),y.split(",").map(Number)),u*v);return r}
function E(d,a,x,y){return new Map([[Array.from({length:d},(_,i)=>i<a?x:y).join(","),1]])}
function arrow(d,c,x,y){return c===0?E(d,d-1,x,y):add(E(d,c+1,x,y),E(d,c,x,y),-1)}
function choose(n,k){let v=1;for(let i=1;i<=k;i++)v=v*(n-i+1)/i;return Math.round(v)}
for(let d=2;d<=7;d++)for(let l=1;l<=6;l++){
 let set=new Set();
 function go(j,last,valid,word,A){if(j===l){dcounts.words++;if(!valid){if(A.size)throw Error("nonzero bad");dcounts.zero++;return;}dcounts.nonzero++;let lead=Array(d).fill(0);lead[d-1]=l;let prev=0,k=0;for(let p=1;p<d-1;p++){for(let i=0;i<l;i++)if(word[i]===p){prev=i+1;k++}lead[p]=prev}let key=lead.join(",");if(A.get(key)!==(-1)**k||set.has(key))throw Error("lead");for(let a of A.keys())if(a.split(",").map(Number).some((x,i)=>x>lead[i]))throw Error("order");set.add(key);dcounts.lead++;return;}
 for(let c=0;c<=d-2;c++){let ok=valid&&(c===0||c>last);go(j+1,c||last,ok,[...word,c],mul(A,arrow(d,c,j,j+1)))}
 }
 go(0,0,true,[],E(d,d,0,0));if(set.size!==choose(l+d-2,d-2))throw Error("dim");dcounts.dimensions++;
}
console.log(dcounts);
