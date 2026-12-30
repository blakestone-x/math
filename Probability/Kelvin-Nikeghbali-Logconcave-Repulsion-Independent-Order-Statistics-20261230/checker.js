function abs(x){return x<0n?-x:x}
function gcd(a,b){a=abs(a);b=abs(b);while(b){[a,b]=[b,a%b]}return a}
function trim(a){while(a.length&&a.at(-1)===0n)a.pop();return a}
function norm(a){trim(a);let g=0n;for(const c of a)g=gcd(g,c);return g>1n?a.map(x=>x/g):a}
function der(a){return a.slice(1).map((x,i)=>x*BigInt(i+1))}
function prem(a,b){a=a.slice();const l=b.at(-1),s=l>0n?1n:-1n;while(a.length>=b.length){const k=a.length-b.length,c=a.at(-1);a=a.map(x=>x*abs(l));for(let i=0;i<b.length;i++)a[i+k]-=s*c*b[i];a=norm(a)}return a}
function sign(x){return x>0n?1:x<0n?-1:0}
function variations(a){let last=0,n=0;for(const x of a)if(x){if(last&&last!==x)n++;last=x}return n}
function check(p){while(p[0]===0n)p.shift();if(p.length<=1)return true;let st=[norm(p),norm(der(p))];while(true){let r=norm(prem(st.at(-2),st.at(-1)).map(x=>-x));if(!r.length)break;st.push(r)}
let vm=variations(st.map(a=>sign(a.at(-1))*(a.length%2?1:-1))),v0=variations(st.map(a=>sign(a[0])));return vm-v0===p.length-st.at(-1).length}
let total=0,repeated=0,fixtures=0;
let kernels=[d=>BigInt(d)*(1n<<BigInt(d)),d=>(1n<<BigInt(12))-(1n<<BigInt(12-d)),d=>BigInt(d*d*d),d=>BigInt(d)*(1n<<BigInt(2*d))];
for(let M=3;M<=8;M++)for(let trial=0;trial<8;trial++){let x=Array.from({length:M},(_,i)=>i+Math.floor(i*(trial%3)/3));if(x.at(-1)>12)continue;
let w=x.map((_,i)=>BigInt(1+((i*13+trial*17+i*trial)%7)));
for(const K of kernels){fixtures++;let a=Array.from({length:M+1},()=>[]);for(let mask=1;mask<(1<<M);mask++){let idx=[];for(let i=0;i<M;i++)if(mask>>i&1)idx.push(i);let v=1n;for(let i of idx)v*=w[i];for(let i of idx)for(let j of idx)if(i<j)v*=K(x[j]-x[i]);a[idx.length].push([mask,v])}
for(let n=1;n<=M;n++)for(let start=0;start<M;start++)for(let len=1;len<M;len++){let bm=0;for(let j=0;j<len;j++)bm|=1<<((start+j)%M);let p=Array(n+1).fill(0n);for(const [mask,v] of a[n]){let h=mask&bm,k=0;while(h){h&=h-1;k++}p[k]+=v}p=trim(p);if(!check(p))throw Error(JSON.stringify({M,trial,n,start,len,p:p.map(String)}));total++}}
}
console.log({fixtures,total})