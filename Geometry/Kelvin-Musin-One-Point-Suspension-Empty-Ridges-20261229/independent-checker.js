const P0=[[0,0,0],[84,0,0],[6,38,0],[-7,0,38],[-5,-10,49],[-6,51,-8],[59,-2,2],[16,10,-2]].map(p=>p.map(BigInt));
function det(M){let A=M.map(r=>r.slice()),n=A.length,sgn=1n,prev=1n;for(let k=0;k<n-1;k++){let i=k;while(i<n&&A[i][k]===0n)i++;if(i===n)return 0n;if(i!==k){[A[k],A[i]]=[A[i],A[k]];sgn=-sgn}let p=A[k][k];for(i=k+1;i<n;i++)for(let j=k+1;j<n;j++){let num=A[i][j]*p-A[i][k]*A[k][j];if(num%prev)throw Error('Bareiss division');A[i][j]=num/prev}for(i=k+1;i<n;i++)A[i][k]=0n;prev=p}return sgn*A[n-1][n-1]}
function comb(n,k){let o=[];function f(a,v){if(a.length===k){o.push(a);return}for(let j=v;j<=n-(k-a.length);j++)f([...a,j],j+1)}f([],0);return o}
const key=a=>a.slice().sort((a,b)=>a-b).join(',');
const sq=p=>p.reduce((v,x)=>v+x*x,0n);
let sphereChecks=0,hullChecks=0,dependent=0;
function direct(P){let n=P.length,d=P[0].length,F=new Set(),T=[];
 let row=P.map(p=>[...p,1n]),lifts=P.map(p=>[...p,1n,sq(p)]);
 for(let a of comb(n,d)){let s=0n,good=true;for(let j=0;j<n;j++)if(!a.includes(j)){let v=det([...a,j].map(i=>row[i]));hullChecks++;if(v===0n||s*v<0n){good=false;break}s=v}if(good)F.add(key(a))}
 for(let a of comb(n,d+1)){let D=det(a.map(i=>row[i]));if(D===0n){dependent++;continue}let good=true;for(let j=0;j<n;j++)if(!a.includes(j)){let v=det([...a,j].map(i=>lifts[i]));sphereChecks++;if(v*D<=0n){good=false;break}}if(good)T.push(a)}
 let b=T.map(a=>a.reduce((b,_,i)=>b+Number(F.has(key(a.filter((_,j)=>j!==i)))),0));
 return {F,T,b};
}
function anchorCheck(X,v){let missed=0,opposite=0,ears=0,count=0;X.T.forEach((a,i)=>{let b=X.b[i];if(b>=2){ears++;count+=b*(b-1)/2;if(!a.includes(v)){if(b!==2)throw Error('bad missed');missed++}}if(a.includes(v)&&X.F.has(key(a.filter(x=>x!==v))))opposite++});if(missed!==1||opposite!==0)throw Error('anchor invalid');return {ears,count,missed,opposite}}
function lift(P,v,s){let n=P.length,Q=P.map((p,i)=>[...p.map(x=>x*s),i===v?1n:0n]);Q.push([...P[v].map(x=>x*s),-1n]);return Q}
let P=P0,v=0,out=[],X=direct(P);
out.push({d:3,n:P.length,hull:X.F.size,cells:X.T.length,b:X.b.reduce((o,x)=>(o[x]=(o[x]||0)+1,o),{}),...anchorCheck(X,v)});
for(let d=4;d<=8;d++){let old=X,m=P.length,n=0;for(let s of [10n,100n,1000n,10000n]){let Q=lift(P,v,s),Y=direct(Q);let expectedF=new Set(),expectedT=new Set();
 for(let f of old.F){let a=f.split(',').map(Number);if(a.includes(v))expectedF.add(key([...a,m]));else{expectedF.add(key([...a,v]));expectedF.add(key([...a,m]))}}
 for(let a of old.T){if(a.includes(v))expectedT.add(key([...a,m]));else{expectedT.add(key([...a,v]));expectedT.add(key([...a,m]))}}
 let ys=new Set(Y.T.map(key));if(Y.F.size!==expectedF.size||[...expectedF].some(f=>!Y.F.has(f))||ys.size!==expectedT.size||[...expectedT].some(a=>!ys.has(a)))continue;
 P=Q;X=Y;n=Number(s);break}
 if(!n)throw Error('no scale');
 out.push({d,n:P.length,scale:n,hull:X.F.size,cells:X.T.length,b:X.b.reduce((o,x)=>(o[x]=(o[x]||0)+1,o),{}),...anchorCheck(X,v)});
}
console.log(JSON.stringify({out,sphereChecks,hullChecks,dependent}));