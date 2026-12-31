function matprod(a,b,n){let c=0;for(let i=0;i<n;i++)for(let j=0;j<n;j++){let z=0;for(let k=0;k<n;k++)z^=((a>>(i*n+k))&(b>>(k*n+j))&1);c|=z<<(i*n+j)}return c}
let n=3,N=1<<(n*n),br=Array.from({length:N},()=>new Uint16Array(N));for(let a=0;a<N;a++)for(let b=0;b<N;b++)br[a][b]=matprod(a,b,n)^matprod(b,a,n)
function add(bas,v){for(let i=8;i>=0;i--)if(v>>i&1){if(bas[i])v^=bas[i];else{bas[i]=v;return true}}return false}
function closure(a,b){let bas=new Uint16Array(9),L=[];if(add(bas,a))L.push(a);if(add(bas,b))L.push(b);for(let i=0;i<L.length;i++)for(let j=0;j<i;j++){let c=br[L[i]][L[j]];if(add(bas,c))L.push(c)}return L}
function solv(a,b){let L=closure(a,b);while(L.length){let bas=new Uint16Array(9),M=[];for(let i=0;i<L.length;i++)for(let j=0;j<i;j++){let c=br[L[i]][L[j]];if(add(bas,c))M.push(c)}if(M.length===L.length)return false;L=M}return true}
let num=0,tests=0;for(let a=0;a<N;a++)for(let b=0;b<N;b++){tests++;if(solv(a,b))num++}let v=0,k=num;while(k%2===0){v++;k/=2}if(v!==11)throw Error("valuation mismatch "+num+" "+v);console.log(JSON.stringify({tests,num,v,oddPart:k}))

