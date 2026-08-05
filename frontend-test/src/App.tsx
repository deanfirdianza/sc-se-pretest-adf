import { BoardComponent } from "@/components/Board";

export default function App() {
  return (
    <div style={{ padding: '2rem', fontFamily: 'sans-serif', textAlign: 'center' }}>
      <h1>Chess Lonely Knight</h1>
      <BoardComponent numRow={8} numCol={8} />
    </div>
  );
}
