import { BoardComponent } from "@/components/Board";

export default function App() {
  return (
    <div style={{ padding: '2rem', fontFamily: 'sans-serif', textAlign: 'center' }}>
      <h1>Chess Lonely Knight</h1>
      <div
        style={{
          display: "flex",
          flexDirection: "column",
          alignItems: "center",
          // justifyContent: "center",
          gap: "1rem",
          // maxWidth: '100%',
        }}
      >
        <div style={
          {
            display: "flex",
            flexDirection: "column",
            maxWidth: '150px',
            justifyContent: "left",
            textAlign: "left",
            alignItems: "left",
            gap: "0.5rem",
          }
        }>
          <span>Row</span>
          <input type="number" min={0} defaultValue={8} />
          <span>Column</span>
          <input type="number" min={0} defaultValue={8} />
        </div>
        <button style={{ whiteSpace: "pre-line" }}>{"Generate\nBoard"}</button>
      </div>
      <BoardComponent numRow={8} numCol={8} />
    </div>
  );
}
