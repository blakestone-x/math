// Exact finite service-word invariant and feedback-label checks.
function flip(w){let st=[];for(let j=0;j<w.length;j++){if(w[j])st.push(j);else if(st.length)st.pop()}let v=w.slice();for(const j of st)v[j]=0;return v;}
function cap(w,s,t){let x=0,d=0;for(let i=s;i<t;i++){if(w[i])x++;else if(x){x--;d++}}return d}
function sim(w,a,marks=null){let q1=[],q2=[],D=[],next=0,k=0;for(let j=0;j<w.length;j++){if(a[j])q1.push(next++);if(w[j]){if(q1.length)q2.push(q1.shift())}else if(q2.length){let c=q2.shift();if(!marks||marks[k++])D.push([j,c]);else q1.push(c)}}return JSON.stringify(D)}
let intervals=0,words=0,paths=0,feedback=0;
for(let n=1;n<=12;n++){for(let m=0;m<2**n;m++){let w=Array.from({length:n},(_,i)=>(m>>i)&1),v=flip(w);words++;for(let s=0;s<n;s++)for(let t=s+1;t<=n;t++){intervals++;if(cap(w,s,t)!==cap(v,s,t))throw Error("capacity")};if(n<=8)for(let a=0;a<2**n;a++){let x=Array.from({length:n},(_,i)=>(a>>i)&1);paths++;if(sim(w,x)!==sim(v,x))throw Error("paths");if(n<=6)for(let b=0;b<2**n;b++){let z=Array.from({length:n},(_,i)=>(b>>i)&1);feedback++;if(sim(w,x,z)!==sim(v,x,z))throw Error("feedback")}}}}
console.log(JSON.stringify({words,intervals,paths,feedback,verdict:"PASS"}));

