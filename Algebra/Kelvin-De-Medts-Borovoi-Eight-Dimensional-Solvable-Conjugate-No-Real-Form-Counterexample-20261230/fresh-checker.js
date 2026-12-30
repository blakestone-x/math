// Independent exact Gaussian integer bracket replay. No floats beyond safe exact integer operations.
const names=['x','y','w','c','d','e','z','t'],n=8,I=names.indexOf.bind(names);
const zero=()=>Array.from({length:n},()=>[0n,0n]);
const add=(a,b)=>[a[0]+b[0],a[1]+b[1]];
const neg=a=>[-a[0],-a[1]];
const mul=(a,b)=>[a[0]*b[0]-a[1]*b[1],a[0]*b[1]+a[1]*b[0]];
const basis=k=>{let a=zero();a[k]=[1n,0n];return a};
const t=Array.from({length:n},()=>Array.from({length:n},zero));
function put(a,b,c,r=1,i=0){let j=I(a),k=I(b),l=I(c);t[j][k][l]=[BigInt(r),BigInt(i)];t[k][j][l]=[-BigInt(r),-BigInt(i)]}
for(const [a,b,c,r,i] of [
['x','y','c'],['x','w','d'],['y','w','e'],['x','d','z'],['x','e','z'],['y','d','z',-1],['y','e','z'],['w','c','z',-2],
['t','x','x'],['t','x','d',0,1],['t','x','e'],['t','y','y'],['t','y','d',-1],['t','y','e',0,-1],['t','c','c',2],['t','c','z',-2],['t','d','d'],['t','e','e'],['t','z','z',2]])put(a,b,c,r,i);
function bracket(u,v){let r=zero();for(let j=0;j<n;j++)for(let k=0;k<n;k++){let p=mul(u[j],v[k]);if(!p[0]&&!p[1])continue;for(let l=0;l<n;l++)r[l]=add(r[l],mul(p,t[j][k][l]))}return r}
function sum(...vs){return vs.reduce((r,a)=>r.map((x,j)=>add(x,a[j])),zero())}
function equal(a,b){return a.every((x,j)=>x[0]===b[j][0]&&x[1]===b[j][1])}
const rp=[1,0,2,3,5,4,6,7],rs=[1,-1,1,1,1,-1,1,1];
function rho(a){let r=zero();for(let j=0;j<n;j++)r[rp[j]]=[BigInt(rs[j])*a[j][0],-BigInt(rs[j])*a[j][1]];return r}
let E=names.map((_,j)=>basis(j)), J=0,A=0,D=0,S=0;
for(let i=0;i<n;i++)for(let j=0;j<n;j++){if(!equal(rho(bracket(E[i],E[j])),bracket(rho(E[i]),rho(E[j]))))throw Error('anti');A++;
for(let k=0;k<n;k++){let q=sum(bracket(E[i],bracket(E[j],E[k])),bracket(E[j],bracket(E[k],E[i])),bracket(E[k],bracket(E[i],E[j])));if(!equal(q,zero()))throw Error('Jacobi '+[i,j,k]);J++}
if(i<7&&j<7){if(!equal(bracket(E[7],bracket(E[i],E[j])),sum(bracket(bracket(E[7],E[i]),E[j]),bracket(E[i],bracket(E[7],E[j])))))throw Error('D');D++}}
for(let i=0;i<n;i++){let expected=E[i].map(x=>[BigInt([0,1,4,5].includes(i)?-1:1)*x[0],x[1]]);if(!equal(rho(rho(E[i])),expected))throw Error('square');S++}
console.log(JSON.stringify({jacobi:J,antiBracket:A,derivation:D,antiSquare:S,pass:true}));