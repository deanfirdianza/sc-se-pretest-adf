import { SquareComponent } from './Square'

interface ChessBoard {
    numRow: number;
    numCol: number;
    knightPosition?: { row: number; col: number };
}

export function BoardComponent({ numRow, numCol, knightPosition = { row: 0, col: 0 } }: ChessBoard) {
    const squares = [];
    for (let r = 0; r < numRow; r++) {
        for (let c = 0; c < numCol; c++) {
            const isKnightPos = r === knightPosition.row && c === knightPosition.col;
            squares.push(<SquareComponent key={`r${r}c${c}`} row={r} col={c} hasKnight={isKnightPos} />)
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