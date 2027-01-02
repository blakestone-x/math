// Diagnostic only: finite field exact degree-L and degree-(L+1) syzygy ranks.
// The manuscript proves the general characteristic-zero statements independently.
const p=100003, mod=x=>((x%p)+p)%p;
function pow(x,k){let y=1;for(;k;k>>=1,x=mod(x*x))if(k&1)y=mod(y*x);return y}
const one=new Map([[0,1]]),stride=200;
function add(a,b){let c=new Map(a);for(const [k,v] of b){let w=mod((c.get(k)||0)+v);if(w)c.set(k,w);else c.delete(k)}return c}
function lm(v){return new Map(v.map((x,i)=>[i===0?stride*stride:i===1?stride:1,mod(x)]).filter(x=>x[1]))}
function mul(a,b){let c=new Map();for(const [i,v] of a)for(const [j,w] of b){const k=i+j;let s=mod((c.get(k)||0)+v*w);if(s)c.set(k,s);else c.delete(k)}return c}
function diff(a,i){let c=new Map(),step=i===0?stride*stride:i===1?stride:1;for(const[k,v] of a){let e=i===0?Math.floor(k/step):i===1?Math.floor(k/stride)%stride:k%stride;if(e)c.set(k-step,mod(v*e))}return c}
function shift(a,k){return new Map([...a].map(([i,v])=>[i+k,v]))}
const cross=(a,b)=>a.map((x,i)=>mod(a[(i+1)%3]*b[(i+2)%3]-a[(i+2)%3]*b[(i+1)%3]));
function rank(cols){let bs=new Map();for(let a of cols){a=new Map(a);while(a.size){let k=Math.min(...a.keys()),v=a.get(k);if(!v){a.delete(k);continue}if(bs.has(k)){for(let [j,w] of bs.get(k)){let c=mod((a.get(j)||0)-v*w);if(c)a.set(j,c);else a.delete(j)}}else{let iv=pow(v,p-2);for(let[j,w]of a)a.set(j,mod(w*iv));bs.set(k,a);break}}}return bs.size}
const ans=[];
for(let N=5;N<=10;N++){
 let P=[[1,0,0],[0,1,0],[0,0,1],[1,1,1]];
 for(let i=4;i<N;i++)P.push([1,mod(3**i+7*i),mod(5**i+11*i)]);
 let pairs=[];for(let i=0;i<N;i++)for(let j=i+1;j<N;j++)pairs.push({i,j,L:lm(cross(P[i],P[j]))});
 let pre=[one],post=Array(pairs.length+1);post[pairs.length]=one;
 for(let i=0;i<pairs.length;i++)pre.push(mul(pre[i],pairs[i].L));
 for(let i=pairs.length-1;i>=0;i--)post[i]=mul(post[i+1],pairs[i].L);
 let F=pre.at(-1),dz=[0,1,2].map(i=>diff(F,i)),dt=[];
 for(let h=4;h<N;h++)for(let c=1;c<=2;c++){let d=new Map(),e=[0,0,0];e[c]=1;for(let k=0;k<pairs.length;k++){let {i,j}=pairs[k];if(i!==h&&j!==h)continue;let v=i===h?cross(e,P[j]):cross(P[i],e);d=add(d,mul(mul(pre[k],post[k+1]),lm(v)))}dt.push(d)}
 let m1=[stride*stride,stride,1],m2=[];for(let i=0;i<3;i++)for(let j=i;j<3;j++)m2.push(m1[i]+m1[j]);
 let a=[...dz.flatMap(g=>m1.map(k=>shift(g,k))),...dt],b=[...dz.flatMap(g=>m2.map(k=>shift(g,k))),...dt.flatMap(g=>m1.map(k=>shift(g,k)))];
 let d0=a.length-rank(a),d1=b.length-rank(b);if(d0!==0||d1<N-3)throw Error([N,d0,d1]);ans.push({N,L:pairs.length,d0,d1});
}
console.log(JSON.stringify(ans));