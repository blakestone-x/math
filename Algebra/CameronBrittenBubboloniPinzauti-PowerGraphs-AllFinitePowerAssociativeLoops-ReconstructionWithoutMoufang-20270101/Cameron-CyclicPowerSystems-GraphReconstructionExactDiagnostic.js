// Exact diagnostic of common-identity cyclic power-system reconstruction.
// In the cyclic branch comparison aligns labels globally by order; in other branches only true twins may be permuted.
const gcd=(a,b)=>b?gcd(b,a%b):a,phi=n=>Array.from({length:n},(_,i)=>i+1).filter(i=>gcd(i,n)===1).length;
function pp(n){for(let p=2;p<=n;p++)if(n%p===0){let a=0,t=n;while(t%p===0){t/=p;a++}return t===1?[p,a]:null}return null}
function add(C,m,y){let d=C[y].length,v=Array(m),n=C.length;for(let j=0;j<d;j++)v[j*m/d]=C[y][j];for(let j=0;j<m;j++)if(v[j]===undefined)v[j]=n++;for(let j=0;j<m;j++){let arr=[],t=0;do{arr.push(v[t]);t=(t+j)%m}while(t);if(C[v[j]]){if(JSON.stringify(C[v[j]])!==JSON.stringify(arr))throw Error("glue")}else C[v[j]]=arr}}
function reconstruct(C,debug=false){
 let n=C.length,V=Array.from({length:n},(_,i)=>i),N=V.map(x=>V.filter(y=>C[x].includes(y)||C[y].includes(x))),adj=(x,y)=>N[x].includes(y),D=V.map(()=>Array(n).fill(0)),cl=[],ix=[];
 for(let x of V){let j=cl.findIndex(A=>JSON.stringify(N[A[0]])===JSON.stringify(N[x]));if(j<0){j=cl.length;cl.push([])}cl[j].push(x);ix[x]=j}
 let S=V.filter(x=>N[x].length===n),components=A=>{let unseen=new Set(A),out=[];while(unseen.size){let x=unseen.values().next().value,B=[x];unseen.delete(x);for(let i=0;i<B.length;i++)for(let y of [...unseen])if(adj(B[i],y)){B.push(y);unseen.delete(y)}out.push(B)}return out};
 let split=(A,sizes)=>{let B=[],i=0;for(let k of sizes){B.push(A.slice(i,i+k));i+=k}if(i!==A.length)throw Error("split");return B};
 let orient=(X,Y)=>{for(let x of X)for(let y of Y)if(x!==y)D[x][y]=1},chain=B=>{for(let i=0;i<B.length;i++)for(let j=0;j<=i;j++)orient(B[i],B[j])};
 let iscyclic=false;let cyclic=()=>{iscyclic=true;for(let i=0;i<n;i++)for(let j=0;j<n;j++)if(i!==j&&j%gcd(i,n)===0)D[i][j]=1};
 if(S.length===n)cyclic();
 else if(S.length>1){
  let R=components(V.filter(x=>!S.includes(x))),p4=false;
  for(let b of V)for(let c of V)if(b!==c&&adj(b,c))for(let a of V)if(a!==b&&a!==c&&adj(a,b)&&!adj(a,c))for(let d of V)if(d!==a&&d!==b&&d!==c&&adj(c,d)&&!adj(a,d)&&!adj(b,d))p4=true;
  if(p4||R.some(B=>B.length%S.length)){if(debug)console.log({S,R,p4,case:"cyclic"});cyclic()}
  else {let [p,a]=pp(S.length);let root=split(S,Array.from({length:a+1},(_,i)=>phi(p**i)));chain(root);if(debug)console.log({S,R,p4,p,a});
   function tree(A,a){let U=A.filter(x=>A.every(y=>adj(x,y))),t=pp(U.length+p**a);if(!t||t[0]!==p||t[1]<=a)throw Error("tree depth");let b=t[1];
    chain(split(U,Array.from({length:b-a},(_,i)=>phi(p**(a+1+i)))));let B=A.filter(x=>!U.includes(x));orient(B,U);for(let R of components(B))tree(R,b)}
   let B=V.filter(x=>!S.includes(x));orient(B,S);for(let R of components(B))tree(R,a);
  }
 }else{
  let G=[];for(let A of cl){if(A[0]===S[0]){G.push(A);continue}
   let y=A[0],H=V.filter(x=>N[y].every(z=>adj(x,z))),t=pp(H.length),s=null;
   if(t&&t[1]>=2){let [p,r]=t;for(let j=0;j<=r-2;j++)if(A.length===p**r-p**j)s=j}
   if(s!==null && !(s===0&&V.some(u=>!H.includes(u)&&adj(u,y)&&cl[ix[u]].length<=A.length))){
    let [p,r]=t;G.push(...split(A,Array.from({length:r-s},(_,j)=>phi(p**(s+1+j)))))
   }else G.push(A)
  }
 if(debug)console.log({S,cl,G,orders:cl.map(A=>A.map(x=>C[x].length))});
  for(let X of G)orient(X,X);
  let invol=G.filter(X=>X.length===1&&X[0]!==S[0]);
  for(let i=0;i<G.length;i++)for(let j=i+1;j<G.length;j++){
   let X=G[i],Y=G[j];if(!adj(X[0],Y[0]))continue;
   if(X.length>Y.length)orient(X,Y);else if(X.length<Y.length)orient(Y,X);else if(X.length===1){if(X[0]===S[0])orient(Y,X);else if(Y[0]===S[0])orient(X,Y);else throw Error("two involutions")}
   else{let x=invol.some(Z=>adj(X[0],Z[0])),y=invol.some(Z=>adj(Y[0],Z[0]));if(x===y)throw Error("tie");if(x)orient(X,Y);else orient(Y,X)}
  }
 }
 let map=[];for(let A of (iscyclic?[V]:cl)){let X=A.slice().sort((x,y)=>D[x].reduce((a,b)=>a+b,0)-D[y].reduce((a,b)=>a+b,0)),Y=A.slice().sort((x,y)=>C[x].length-C[y].length);for(let i=0;i<X.length;i++)map[X[i]]=Y[i]}
 for(let x of V)for(let y of V)if(x!==y&&Boolean(D[x][y])!==C[map[x]].includes(map[y])){if(debug)console.log({x,y,mapx:map[x],mapy:map[y],Dx:D[x],Cy:C[map[x]],orderx:C[x].length,ordery:C[y].length});return false}
 return true
}
let seed=1234567;function rand(n){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n}
let checked=0,vertices=0;
function test(C){if(!reconstruct(C))throw Error("mismatch n="+C.length);vertices+=C.length;checked++}
test([[0]]);
for(let m=2;m<=60;m++){let C=[[0]];add(C,m,0);test(C)}
let C=[[0]];add(C,15,0);add(C,9,0);add(C,2,0);test(C);
C=[[0]];add(C,8,0);add(C,16,2);add(C,32,4);add(C,8,4);test(C);
C=[[0]];add(C,27,0);add(C,81,3);add(C,27,3);test(C);
C=[[0]];add(C,12,0);add(C,24,2);add(C,20,6);test(C);
for(let t=0;t<240;t++){let C=[[0]],p=[2,3,5][rand(3)];for(let j=0;j<5;j++){let y=rand(C.length),d=C[y].length,m=d*(t%2===0?p:2+rand(4));if(m<=100)add(C,m,y)}test(C)}
console.log("PASS "+checked+" exact cyclic power systems, "+vertices+" total vertices");