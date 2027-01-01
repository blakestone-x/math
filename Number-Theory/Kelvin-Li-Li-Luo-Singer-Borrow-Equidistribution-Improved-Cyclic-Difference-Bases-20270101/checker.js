const prime=[2,3,5,7,11,13,17,19,23,29,31]; let sets=0,pairs=0,translations=0,arcChecks=0,traceRatioChecks=0,normTorusChecks=0;let rows=[];
for(const p of prime){let a,b,c; outer:for(let aa=0;aa<p;aa++)for(let bb=0;bb<p;bb++)for(let cc=1;cc<p;cc++){let ok=true;for(let t=0;t<p;t++)if((t*t*t+aa*t*t+bb*t+cc)%p===0){ok=false;break}if(ok){a=aa;b=bb;c=cc;break outer}}
const m=p**3-1, q=p*p+p+1, k=p+1;
function mod(x){return (x%p+p)%p}
function mul(x,y){let X=[x%p,Math.floor(x/p)%p,Math.floor(x/p/p)],Y=[y%p,Math.floor(y/p)%p,Math.floor(y/p/p)],z=[0,0,0,0,0];for(let i=0;i<3;i++)for(let j=0;j<3;j++)z[i+j]+=X[i]*Y[j];for(let i=4;i>=3;i--){z[i-1]-=a*z[i];z[i-2]-=b*z[i];z[i-3]-=c*z[i]}return mod(z[0])+p*mod(z[1])+p*p*mod(z[2])}
function pow(x,e){let y=1;while(e){if(e%2)y=mul(y,x);x=mul(x,x);e=Math.floor(e/2)}return y}
let fac=[];for(let v=2,w=m;v*v<=w;v++)if(w%v===0){fac.push(v);while(w%v===0)w/=v}let w=m;for(let v of fac)while(w%v===0)w/=v;if(w>1)fac.push(w);
let g=2;for(;g<=m;g++)if(fac.every(v=>pow(g,m/v)!==1))break;
let B=[];for(let i=0,z=1;i<q;i++,z=mul(z,g)){let zp=pow(z,p),zpp=pow(zp,p);if(mod(z%p+zp%p+zpp%p)==0&&mod(Math.floor(z/p)%p+Math.floor(zp/p)%p+Math.floor(zpp/p)%p)==0&&mod(Math.floor(z/p/p)+Math.floor(zp/p/p)+Math.floor(zpp/p/p))==0)B.push(i)}
if(B.length!==k)throw Error('trace count '+p);let norm=x=>{x=(x%q+q)%q;return Math.min(x,q-x)};let P=Array(q);for(let x of B)for(let y of B)if(x!==y){let d=(x-y+q)%q;if(P[d])throw Error('not unique');P[d]=[x,y];pairs++}if(P.slice(1).some(x=>!x))throw Error('not complete');let sum=0,min=q; let log=Array(p**3);for(let j=0,v=1;j<m;j++,v=mul(v,g))log[v]=j;function sub(x,y){return mod(x%p-y%p)+p*mod(Math.floor(x/p)%p-Math.floor(y/p)%p)+p*p*mod(Math.floor(x/p/p)-Math.floor(y/p/p))};let normSet=new Set(); for(let i=0;i<q;i++){let z=pow(g,i*(p*p-p));if(pow(z,q)!==1||normSet.has(z))throw Error('torus');normSet.add(z);normTorusChecks++;if(i===0)continue;let s=pow(g,i),Y=sub(pow(s,p),pow(s,p*p));if(!Y||log[Y]%q!==P[i][1]||log[mul(s,Y)]%q!==P[i][0])throw Error('trace root');if(i===q-1)continue;let N=sub(pow(g,p),mul(pow(g,p*p),z)),D0=sub(1,z),rat=mul(N,pow(D0,m-1));if(log[rat]%q!==(P[i+1][1]-P[i][1]+q)%q)throw Error('ratio');traceRatioChecks++;}
let diff=Array(q-2).fill(0),rc=Array(q).fill(0),d1=Array(q).fill(0),d2=Array(q).fill(0),D=0;
for(let i=1;i<q-1;i++){let [x,y]=P[i],[xx,yy]=P[i+1],r=(yy-y+q)%q;rc[r]++;d1[(r-i+q)%q]++;d2[(r+i+1)%q]++;D+=Math.abs(norm(i)-norm(r));diff[i-1]=2*Math.min(norm(i),norm(r));if(Math.abs(norm(i)-norm(r))!==Math.min(norm(r-i),norm(r+i)))throw Error('norm identity')}
if(rc.some((v,i)=>i!==0&&i!==q-1&&v>1)||d1.some((v,i)=>i&&v>2)||d2.some((v,i)=>i&&v>2)||d1[0]>2*k||d2[0]>2*k)throw Error('multiplicity');if(16*D<Math.max(q-4*k-6,0)**2)throw Error('integral lower');
let ac=Array(q-2).fill(0);
for(let t=0;t<q;t++){let f=[0];for(let i=1;i<q;i++){let [x,y]=P[i];f.push(((y+t)%q)+i>=q?1:0)}f.push(1);let s=0;for(let i=0;i<q;i++)if(f[i]!==f[i+1]){s++;if(i>0&&i<q-1)ac[i-1]++}sum+=s;min=Math.min(min,s);translations++}
for(let i=0;i<q-2;i++){if(Math.abs(ac[i]-diff[i])>1)throw Error('arc');arcChecks++}
if(16*sum>48*q+8*(q*q-1)+16*k-Math.max(q-4*k-6,0)**2)throw Error('bound '+p);sets++;rows.push([p,q,min,sum/(q*q)])}
console.log(JSON.stringify({sets,pairs,translations,arcChecks,traceRatioChecks,normTorusChecks,rows}));