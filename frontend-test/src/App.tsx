import { BoardComponent } from "@/components/Board";
import { useState } from "react";

export default function App() {
  const [rowInput, setNumRow] = useState<number>(8);
  const [colInput, setNumCol] = useState<number>(8);

  const [gridSize, setGridSize] = useState({ numRow: 8, numCol: 8 })

  const handleGenerateBoard = () => {
    setGridSize({
      numRow: rowInput,
      numCol: colInput
    })
  }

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
          <input type="number" min={0} defaultValue={8} value={rowInput} onChange={(e) => setNumRow(parseInt(e.target.value))} />
          <span>Column</span>
          <input type="number" min={0} defaultValue={8} value={colInput} onChange={(e) => setNumCol(parseInt(e.target.value))} />
        </div>
        <button onClick={handleGenerateBoard} style={{ whiteSpace: "pre-line" }}>{"Generate\nBoard"}</button>
      </div>
      <BoardComponent numRow={gridSize.numRow} numCol={gridSize.numCol} />
    </div>
  );
}
