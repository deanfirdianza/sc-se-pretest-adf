import { useState } from 'react';
import { isValidKnightMove, SquareComponent } from './Square'

interface ChessBoard {
    numRow: number;
    numCol: number;
}

export function BoardComponent({ numRow, numCol }: ChessBoard) {
    const squares = [];
    const [knightPos, setKnightPos] = useState({ row: 0, col: 0 });

    for (let r = 0; r < numRow; r++) {
        for (let c = 0; c < numCol; c++) {
            const isKnightPos = r === knightPos.row && c === knightPos.col;

            const isMoveValid = isValidKnightMove(knightPos, { row: r, col: c })
            squares.push(<SquareComponent key={`r${r}c${c}`} row={r} col={c} hasKnight={isKnightPos} isValidTile={isMoveValid}
                onClick={() => {
                    if (isMoveValid) {
                        setKnightPos({ row: r, col: c })
                    }
                }}
            />)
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