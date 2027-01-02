const d=113n*13n, D=3628800n*d**10n;
for (const [j,b] of [[1n,8854n],[2n,5680n],[3n,1205n]]) {
  const a=710n*j;
  const P=D-1814400n*a*a*d**8n+151200n*a**4n*d**6n
          -5040n*a**6n*d**4n+90n*a**8n*d*d-a**10n;
  if (!(10000n*P>b*D)) throw Error("cosine lower bound");
}
const R=100878n, Q=10000n;
if (!(4n*(1156n*Q*Q+8n*R*R)>3n*2626n*Q*Q))
  throw Error("rank-three clique-four margin");
if (!(15n*15n*5n>31n*31n)) throw Error("rank-three clique-three margin");
console.log("PASS: all five strict rational margins.");
