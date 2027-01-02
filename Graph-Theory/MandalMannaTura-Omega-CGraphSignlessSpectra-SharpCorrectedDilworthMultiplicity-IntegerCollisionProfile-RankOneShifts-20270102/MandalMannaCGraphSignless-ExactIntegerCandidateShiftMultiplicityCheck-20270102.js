// Exact BigInt regression for amended C-graph quotient multiplicities.
function gcd(a,b){a=a<0n?-a:a;b=b<0n?-b:b;while(b){[a,b]=[b,a%b]}return a}
function lcm(a,b){return a/gcd(a,b)*b}
function rank(A){A=A.map(r=>r.slice());let m=A.length,k=0;for(let j=0;j<m;j++){let i=k;while(i<m&&!A[i][j])i++;if(i===m)continue;[A[k],A[i]]=[A[i],A[k]];for(i=k+1;i<m;i++)if(A[i][j]){let a=A[k][j],b=A[i][j],g=0n;for(let u=j;u<m;u++){A[i][u]=a*A[i][u]-b*A[k][u];g=gcd(g,A[i][u]);}if(g>1n)for(let u=j;u<m;u++)A[i][u]/=g;}k++}return k}
function det(A,l,r,c){let u=1n,v=A[l];for(let j=l+1;j<=r;j++){[u,v]=[v,A[j]*v-c[j-1]*c[j-1]*u]}return l>r?1n:v}
let cases=0,profiles=0,largest=0;
function check(a){let m=a.length,E=0,P=0,deg=[];for(let i=1;i<m;i+=2)E+=a[i];for(let i=0;i<m;i++){if(i%2){E-=a[i];deg.push(P+E)}else deg.push(a[i]-1+E);P+=a[i]}
let z=a.map((v,i)=>deg[i]+(v-1)*(1-i%2)-v*(i%2)),w=1+a.slice(2).filter(v=>v>1).length,L=a.reduce((r,v)=>lcm(r,BigInt(v)),1n);for(let x of new Set(z.slice(1))){
let b=a.map((v,i)=>BigInt(i%2)*L+BigInt(z[i]-x)*(L/BigInt(v)));
let d=b.map((v,i)=>i<m-1?v+b[i+1]-2n*BigInt((i+1)%2)*L:v),
c=b.slice(1).map((v,i)=>BigInt((i+1)%2)*L-v);
let split=0,r=0;for(let i=0;i<m-1;i++)if(!c[i]){if(det(d,split,i,c)===0n)r++;split=i+1;}
let p=det(d,split,m-1,c),q=L*det(d,split,m-2,c),ss=[[-2n,1n],[-1n,1n],[0n,1n],[1n,1n]];
if(q)ss.push([-p,q]);else if(!p)throw Error('identically singular final block');
for(let [s,t] of ss){if(t<0n){s=-s;t=-t}
let D=a.map((v,i)=>a.map((u,j)=>i===j?t*BigInt(deg[i]+(v-1)*(1-i%2)-x)+s*BigInt(v):t*BigInt(u*(Math.max(i,j)%2))+s*BigInt(u)));
let nu=m-rank(D),pred=r+Number(p*t+q*s===0n);
if(nu!==pred||nu>w+1||(s!==-t&&nu>m/2))throw Error(JSON.stringify({a,x,nu,pred,w,s:String(s),t:String(t)}));
profiles++;largest=Math.max(largest,nu-w);
}
}cases++}
for(let m=2;m<=8;m+=2){let a=Array(m).fill(1),max=m<=6?3:2;function rec(i){if(i===m){check(a);return}for(let v=1;v<=max;v++){a[i]=v;rec(i+1)}}rec(0)}
let seed=123456789;function rnd(){seed=(Math.imul(1664525,seed)+1013904223)>>>0;return seed}
for(let i=0;i<1000;i++){let m=4+2*(rnd()%6),a=Array.from({length:m},()=>1+rnd()%7);check(a)}
console.log('PASS sequences',cases,'integer candidate/shift profiles',profiles,'maximum nullity-width',largest);
