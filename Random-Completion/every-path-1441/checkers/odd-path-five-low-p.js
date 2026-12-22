const text = console.log;
// Exact m=7 energy certificate, all integer arithmetic.
const P=(terms=[])=>new Map(terms.map(([i,j,c])=>[i+","+j,BigInt(c)]));
const add=(A,B,sg=1n)=>{let C=new Map(A);for(let [k,v] of B){let w=(C.get(k)||0n)+sg*v;if(w)C.set(k,w);else C.delete(k)}return C};
const mul=(A,B)=>{let C=new Map;for(let [k,v] of A){let [i,j]=k.split(",").map(Number);for(let [l,w] of B){let [a,b]=l.split(",").map(Number),h=(a+i)+","+(b+j);C.set(h,(C.get(h)||0n)+v*w)}}return new Map([...C].filter(([k,v])=>v))};
const pow=(A,n)=>{let C=P([[0,0,1]]);for(let i=0;i<n;i++)C=mul(C,A);return C};
const sc=(A,n)=>new Map([...A].map(([k,v])=>[k,v*BigInt(n)]));
const bi=(n,k)=>{let x=1n;for(let i=1;i<=k;i++)x=x*BigInt(n+1-i)/BigInt(i);return x};

// m5 low-p negative spectral integrand certificate
let p=P([[0,0,1],[4,0,-1]]),q=P([[4,0,1]]),x=P([[0,1,1]]);
let g=add(pow(add(sc(p,2),mul(q,x)),5),mul(add(add(P([[0,0,1]]),sc(pow(q,5),2),-1n),sc(mul(p,pow(q,4)),8),-1n),pow(x,5)));
g=add(g,sc(mul(mul(pow(p,4),q),x),160),-1n);g=add(g,sc(mul(mul(pow(p,2),pow(q,3)),pow(x,3)),24),-1n);
let A=add(sc(pow(p,5),32),mul(pow(P([[0,0,1],[5,0,-1]]),4),g),-1n);
let B=new Map;for(let [k,c] of A){let [i,j]=k.split(",").map(Number);for(let l=0;l<=i;l++){let key=l+","+j,v=(B.get(key)||0n)+c*bi(i,l)*(l%2?-1n:1n);if(v)B.set(key,v);else B.delete(key)}}
let sh=Math.min(...[...B.keys()].map(k=>+k.split(",")[0]));if(sh!==5)throw Error("factor");
B=new Map([...B].map(([k,c])=>{let [i,j]=k.split(",").map(Number);return [(i-sh)+","+j,c]}));
let d=Math.max(...[...B.keys()].map(k=>+k.split(",")[0])),h=Math.max(...[...B.keys()].map(k=>+k.split(",")[1]));
let R=Array.from({length:d+1},()=>Array(h+1).fill(0n));for(let [k,c] of B){let [i,j]=k.split(",").map(Number),v=c*16n**BigInt(d-i);for(let u=i;u<=d;u++)for(let w=j;w<=h;w++)R[u][w]+=v*bi(d-i,u-i)*bi(h-j,w-j)}
if(d!==35||h!==5||!R.flat().every(x=>x>0n))throw Error("certificate");
text({d,h,coefficients:(d+1)*(h+1),positive:true});