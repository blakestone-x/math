
const trim=a=>{while(a.length&&a.at(-1)===0)a.pop();return a};
const norm=(a,p)=>((a%p)+p)%p;
function inv(x,p){for(let i=1;i<p;i++)if(x*i%p===1)return i;throw Error('inv')}
function mod(a,b,p){a=[...a];while(a.length>=b.length&&a.length){let k=a.length-b.length,c=a.at(-1)*inv(b.at(-1),p)%p;for(let i=0;i<b.length;i++)a[k+i]=norm(a[k+i]-c*b[i],p);trim(a)}return a}
function div(a,b,p){a=[...a];let q=Array(Math.max(0,a.length-b.length+1)).fill(0);while(a.length>=b.length&&a.length){let k=a.length-b.length,c=a.at(-1)*inv(b.at(-1),p)%p;q[k]=c;for(let i=0;i<b.length;i++)a[k+i]=norm(a[k+i]-c*b[i],p);trim(a)}if(a.length)throw Error('not exact');return trim(q)}
function gcd(a,b,p){while(b.length){let t=mod(a,b,p);a=b;b=t}return a.length?a.map(x=>x*inv(a.at(-1),p)%p):[]}
function rad(a,p){if(a.length<=1)return [1];let d=trim(a.slice(1).map((x,i)=>x*(i+1)%p));if(!d.length)return rad(a.filter((x,i)=>i%p===0),p);let g=gcd(a,d,p),h=div(a,g,p),r=rad(g,p),c=gcd(h,r,p);let h0=div(h,c,p),v=Array(h0.length+r.length-1).fill(0);for(let i=0;i<h0.length;i++)for(let j=0;j<r.length;j++)v[i+j]=(v[i+j]+h0[i]*r[j])%p;return trim(v)}
const vp=(m,p)=>{let v=0;while(m%p===0){m/=p;v++}return v};
function pred(n,k,p){let N=n+k-1,a=N%p,M=(N-a)/p,B=Math.floor((n-2-a)/p);if(B<0)return null;let J=0;for(let i=M-B;i<=M;i++)J=Math.max(J,vp(i,p));let C=Math.ceil((M-B)/p**J),v=vp(M,p);return {a,M,B,J,C,min:a===0&&M-B<=p**v?1:a===0&&J===v?C:C+1}}
let cases=0,polys=0,yes=0;
for(let p of [2,3,5,7]) for(let n=2;n<=14;n++)for(let k=2;k<=28;k++){let P=pred(n,k,p);if(!P)continue;let {a,M,B,min}=P;if(p**(B+1)>4000)continue;let mi=1e9;for(let z=1;z<p**(B+1);z++){let q=z,T=Array(M+1).fill(0);T[M]=1;for(let i=0;i<=B;i++){T[i]=norm(-(q%p),p);q=Math.floor(q/p)}let r=rad(T,p),c=r.length-1+(a>0&&T[0]!==0?1:0);mi=Math.min(mi,c);polys++}if(mi!==min)throw Error(JSON.stringify({p,n,k,P,mi}));cases++;if(mi<=k-1)yes++}
const result={status:'PASS',cases,polys,singular:yes};
if(typeof text==='function') text(result); else console.log(JSON.stringify(result));

