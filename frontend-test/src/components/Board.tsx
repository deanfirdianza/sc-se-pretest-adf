import { SquareComponent } from './Square'

interface ChessBoard {
    numRow: number;
    numCol: number;
}

export function BoardComponent({ numRow, numCol }: ChessBoard) {
    const squares = [];
    for (let r = 0; r < numRow; r++) {
        for (let c = 0; c < numCol; c++) {
            squares.push(<SquareComponent key={`r${r}c${c}`} row={r} col={c} />)
        }
    }
    return (
        <div
            style={{
                display: 'grid',
                gridTemplateColumns: `repeat(${numCol}, 60px)`,
                justifyContent: 'center',
                margin: '1rem 0',
            }}
        >
            {squares}
        </div>
    );
}