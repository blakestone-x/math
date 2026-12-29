
const gcd=(a,b)=>{if(a<0n)a=-a;if(b<0n)b=-b;while(b)[a,b]=[b,a%b];return a};
function rank(M){M=M.map(r=>r.slice());let k=0;for(let j=0;j<M[0].length&&k<M.length;j++){let i=k;while(i<M.length&&!M[i][j])i++;if(i===M.length)continue;[M[i],M[k]]=[M[k],M[i]];for(i=k+1;i<M.length;i++)if(M[i][j]){let a=M[k][j],b=M[i][j],g=gcd(a,b);for(let s=j;s<M[i].length;s++)M[i][s]=(a/g)*M[i][s]-(b/g)*M[k][s];g=0n;for(let s=j+1;s<M[i].length;s++)g=gcd(g,M[i][s]);if(g>1n)for(let s=j+1;s<M[i].length;s++)M[i][s]/=g;}k++;}return k}
function edges(n){let e=[];for(let i=0;i<n;i++)e.push([i,(i+1)%n],[i,n],[i,n+1]);return e}
function stress(V,e){let d=V[0].length,M=e.map(([i,j])=>{let a=Array(V.length*d).fill(0n);for(let k=0;k<d;k++)a[d*i+k]=V[j][k],a[d*j+k]=-V[i][k];return a});return e.length-rank(M)}
const det=(a,b,c)=>a[0]*(b[1]*c[3]-b[3]*c[1])-a[1]*(b[0]*c[3]-b[3]*c[0])+a[3]*(b[0]*c[1]-b[1]*c[0]);
let counts={polytopes:0,H4:0,H3:0,axis:0,equator:0,onePole:0,twoPole:0,regular:0};for(let m=2;m<=8;m++)for(let t=0;t<4;t++){let n=2*m,P=[];for(let s of [1n,-1n])for(let i=0n;i<BigInt(m);i++){let b=BigInt(m)-i;P.push([s*(b*b-i*i),s*2n*i*b,0n,b*b+i*i])}if(t===1)P=P.map(([x,y,z,w])=>[10n*x,10n*y,0n,10n*w+x]);if(t===2){let [x,y,z,w]=P[0];P[0]=[10001n*x,10001n*y,0n,10000n*w]}if(t===3){let [x,y,z,w]=P[0];P[0]=[10000n*x,10000n*y+1n*w,0n,10000n*w]}
for(let i=0;i<n;i++){if(det(P[i],P[(i+1)%n],P[(i+2)%n])<=0n||det(P[i],P[(i+1)%n],[0n,0n,0n,1n])<=0n)throw Error("convexity")}
P.push([0n,0n,4n,1n],[0n,0n,-3n,1n]);let e=edges(n),delta=Number(m===2&&t!==3);if(stress(P,e)!==delta)throw Error("H4");counts.H4++;counts.polytopes++;
for(let x=-3n;x<=3n;x++)for(let y=-3n;y<=3n;y++)for(let z=-1n;z<=1n;z++){let V=P.map(([a,b,c,w])=>[20n*a-x*w,20n*b-y*w,20n*c-z*w]),got=stress(V,e),exp;
if(x===0n&&y===0n){counts.axis++;exp=n-(z===0n?2:3)+delta}
else {let l=P.slice(0,n).map(p=>y*p[0]-x*p[1]),zeros=l.filter(a=>a===0n).length;if(z===0n){counts.equator++;exp=Math.max(1,zeros)}
else if(zeros){counts[zeros===1?"onePole":"twoPole"]++;exp=zeros-1}
else{counts.regular++;let prod=l.reduce((a,b)=>a*b,1n),F=0n;let ycoord=P.slice(0,n).map(p=>x*p[0]+y*p[1]);for(let i=0;i<n;i++){let j=(i+1)%n;F+=(P[i][3]*ycoord[j]-P[j][3]*ycoord[i])*(prod/(l[i]*l[j]))}exp=Number(F===0n)}}
if(got!==exp)throw Error(JSON.stringify({m,t,x:String(x),y:String(y),z:String(z),got,exp}));counts.H3++
}}console.log(counts)

