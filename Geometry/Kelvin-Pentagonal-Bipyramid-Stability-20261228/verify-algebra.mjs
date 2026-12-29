const add=(a,b)=>{let r=Array(Math.max(a.length,b.length)).fill(0n);for(let i=0;i<r.length;i++)r[i]=(a[i]??0n)+(b[i]??0n);return r};
const mul=(a,b)=>{let r=Array(a.length+b.length-1).fill(0n);for(let i=0;i<a.length;i++)for(let j=0;j<b.length;j++)r[i+j]+=a[i]*b[j];return r};
const sc=(a,c)=>a.map(x=>x*c);
const eq=(a,b)=>Array.from({length:Math.max(a.length,b.length)},(_,i)=>(a[i]??0n)===(b[i]??0n)).every(Boolean);
// In the narrow branch k=2/(1+e), v0=1-(1+e)^2/2.
// H has degree two in V; these are its coefficients in e.
const s=[1n,2n,1n],v02=[1n,-2n,-1n];
const H0=[0n,8n], H1=add(add([0n,-8n],sc(s,-4n)),sc(mul(v02,v02),4n)),H2=add([16n],sc(v02,-16n));
const checks=[
eq(H0,[0n,8n]),eq(H1,[0n,-32n,4n,16n,4n]),eq(H2,[0n,32n,16n]),
270n*16n<512n*9n, // squared mixed coefficient bound < (3/4)^2
4n*63n*16n===9n*7n*64n, // 4*(1/7)*(63/64) = (3/4)^2
4n*7n-27n===1n, // 4/27 - 1/7 = 1/189
64n-63n===1n
];
if(!checks.every(Boolean))throw Error("algebra mismatch");
const result={exact_coefficient_checks:checks.length,H0:H0.map(String),H1:H1.map(String),H2:H2.map(String)};
console.log(JSON.stringify(result,null,2));
