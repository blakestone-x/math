function graph(n,h){
 let C=new Set(),H=new Set();const key=(i,j)=>i<j?i*n+j:j*n+i;const add=(i,j)=>{if(i===j)throw Error("loop");C.add(key(i,j))};
 if(n<=5){for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)add(i,j);let missing=n*(n-1)/2-(3*n+h)/2;for(let i=0;i<missing;i++)C.delete(key(2*i,2*i+1));}
 else if(n===6){for(let i=0;i<3;i++)for(let j=3;j<6;j++)add(i,j);if(h>=2)add(0,1);if(h>=4)add(3,4);}
 else {
 for(let i=0;i<n;i++)add(i,(i+1)%n);
 if(!(n%2)){let l=n/2,t=h/2;for(let i=0;i<l;i++)add(i,i+l);for(let i=0;i+1<t;i+=2){add(i,i+1+l);add(i+1,i+l);}
 if(t%2){let i=t-1;C.delete(key(i+1,i+1+l));add(i,i+1+l);add(i+1,i+l);}
 }else{let l=(n-1)/2,ord=Array.from({length:n},(_,i)=>(i*l)%n);for(let i=0;i<n;i++)add(ord[i],ord[(i+1)%n]);for(let i=h;i<n;i+=2)C.delete(key(ord[i],ord[i+1]));}}
 let E=[...C].map(e=>[Math.floor(e/n),e%n]);let adj=Array.from({length:n},()=>[]),A=new Int32Array(n);E.forEach(([i,j],e)=>{adj[i].push(e);adj[j].push(e);A[i]|=1<<j;A[j]|=1<<i});for(let i=0;i<n;i++)if(adj[i].length===4)H.add(i);else if(adj[i].length!==3)throw Error("bad degree");
 if(H.size!==h)throw Error("high count");
 let X=E.filter(([i,j])=>H.has(i)!==H.has(j)).length;if(X>6)throw Error("cross count");
 let P=[];for(let v=0;v<n;v++)for(let i=0;i<adj[v].length;i++)for(let j=i+1;j<adj[v].length;j++)P.push([adj[v][i],adj[v][j]]);
 const full=(1<<n)-1;
 function disconnected(es){let B=A.slice();for(let e of es){let [i,j]=E[e];B[i]&=~(1<<j);B[j]&=~(1<<i);}let seen=1,front=1;while(front){let next=0;while(front){let b=front&(-front);front^=b;let i=31-Math.clz32(b);next|=B[i]}front=next&~seen;seen|=front;}return seen!==full;}
 return {P,X,disconnected};
}
let targets=0,single=0,double=0,fatal=0,examples=[];
for(let n=4;n<=28;n++)for(let h=n%2;h<n;h+=2){if((3*n+h)/2>n*(n-1)/2)continue;
 let {P,X,disconnected}=graph(n,h);targets++;let f=0;
 for(let i=0;i<P.length;i++){single++;if(disconnected(P[i]))throw Error("fatal single "+[n,h]);for(let j=i+1;j<P.length;j++){double++;if(disconnected([...P[i],...P[j]]))f++;}}
 let want=(21*(n-h)+6*h+X)/2;if(f!==want)throw Error("fatal count "+[n,h,f,want]);fatal+=f;examples.push([n,h,X,f]);
}
console.log({targets,single,double,fatal,examples});