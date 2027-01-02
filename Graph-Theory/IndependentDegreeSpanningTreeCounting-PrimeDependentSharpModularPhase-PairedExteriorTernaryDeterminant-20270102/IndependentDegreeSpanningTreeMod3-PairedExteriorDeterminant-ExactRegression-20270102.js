// Exact F3 comparison: actual-tree subsets vs paired exterior determinant.
const mod=x=>(x%3+3)%3;
function det(A){A=A.map(r=>r.map(mod));let d=1,n=A.length;for(let i=0;i<n;i++){let j=i;while(j<n&&!A[j][i])j++;if(j===n)return 0;if(j!==i){[A[j],A[i]]=[A[i],A[j]];d=-d}let a=A[i][i];d=mod(d*a);for(let k=i+1;k<n;k++){let t=mod(A[k][i]*a);for(let l=i;l<n;l++)A[k][l]=mod(A[k][l]-t*A[i][l])}}return mod(d)}
function brute(r,ns,E,D){const n=r+ns.length,F=E.concat(ns.flatMap((a,i)=>a.map(j=>[r+i,j])));let ans=0;for(let m=0;m<(1<<F.length);m++){let z=m,k=0;while(z){z&=z-1;k++}if(k!==n-1)continue;let p=Array.from({length:n},(_,i)=>i),find=x=>p[x]===x?x:find(p[x]),deg=Array(n).fill(0),ok=true;for(let i=0;i<F.length;i++)if(m>>i&1){let [a,b]=F[i];deg[a]++;deg[b]++;let u=find(a),v=find(b);if(u===v){ok=false;break}p[u]=v}if(ok&&D.every((d,i)=>d>>deg[r+i]&1))ans++}return mod(ans)}
function algebra(r,ns,E,D){const q=r-1,e=i=>Array.from({length:q},(_,j)=>+(i===j)), add=(a,b,c=1)=>a.map((x,i)=>mod(x+c*b[i])),v=(i,j)=>add(e(i),e(j),-1),W=[],O=[];let C=1;
for(let [a,b] of E)O.push([v(a,b),1]);
for(let i=0;i<ns.length;i++){let y=ns[i],mask=D[i],d=j=>mask>>j&1;if(y.length===1){if(!d(1))return 0}else if(y.length===2){let a=v(...y);if(d(1)){C=mod(C*2);if(d(2))O.push([a,2])}else if(d(2))W.push(a);else return 0}else {let a=v(y[0],y[2]),b=v(y[1],y[2]),s=add(a,b);if(d(2)){C=mod(-C);W.push(s);if(d(3))O.push([a,2])}else if(d(3))W.push(s,a);else return 0}}
let basis=W.map(a=>a.slice()),piv=[];
for(let i=0;i<basis.length;i++){let a=basis[i];for(let j=0;j<i;j++){let t=a[piv[j]];a=add(a,basis[j],-t)}let p=a.findIndex(x=>x);if(p<0)return 0;a=a.map(x=>mod(x*a[p]));basis[i]=a;piv.push(p)}
let free=Array.from({length:q},(_,i)=>i).filter(i=>!piv.includes(i)),M=free.map(()=>free.map(()=>0));
for(let [a,l] of O){for(let i=0;i<basis.length;i++)a=add(a,basis[i],-a[piv[i]]);for(let i=0;i<free.length;i++)for(let j=0;j<free.length;j++)M[i][j]=mod(M[i][j]+l*a[free[i]]*a[free[j]])}
return mod(C*det(M))}
let count=0,seed=91;function rnd(n){seed=(1664525*seed+1013904223)>>>0;return seed%n}
let check=(r,ns,E,D)=>{let a=brute(r,ns,E,D),b=algebra(r,ns,E,D);if(a!==b)throw Error(JSON.stringify({r,ns,E,D,a,b}));count++};
for(let r=1;r<=4;r++){let E0=[];for(let i=0;i<r;i++)for(let j=i+1;j<r;j++)E0.push([i,j]);for(let m=1;m<(1<<r);m++){let y=Array.from({length:r},(_,i)=>i).filter(i=>m>>i&1);if(y.length>3)continue;for(let d=0;d<1<<(y.length+1);d+=2)for(let h=0;h<1<<E0.length;h++)check(r,[y],E0.filter((_,i)=>h>>i&1),[d])}}
for(let z=0;z<1400;z++){let r=2+rnd(4),nx=rnd(4),ns=[],D=[],E=[];for(let i=0;i<r;i++)for(let j=i+1;j<r;j++)if(rnd(5)<2)E.push([i,j]);for(let i=0;i<nx;i++){let y=[];while(y.length===0){for(let j=0;j<r&&y.length<3;j++)if(rnd(5)<2)y.push(j)}ns.push(y);D.push(2*rnd(1<<y.length))}check(r,ns,E,D)}
console.log("PASS "+count+" exact mod3 comparisons");