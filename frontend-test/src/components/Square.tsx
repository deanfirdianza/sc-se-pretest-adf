import { useState } from 'react';

interface SquareTiles {
    row: number;
    col: number;
    hasKnight?: boolean;
    isValidTile?: boolean;
    onClick?: () => void;
}

export function isValidKnightMove(from: { row: number, col: number }, to: { row: number, col: number }): boolean {
    const diffRow = Math.abs(from.row - to.row);
    const diffCol = Math.abs(from.col - to.col);
    return (diffRow === 1 && diffCol === 2) || (diffRow === 2 && diffCol === 1);
}

export function SquareComponent({ row, col, hasKnight, isValidTile, onClick }: SquareTiles) {
    const [isHovered, setIsHovered] = useState(false);
    const isEvenSquare = (row + col) % 2 == 0;
    // const []
    let backgroundColor = isEvenSquare ? '#000000ff' : '#ffffffff';
    const textColor = '#c21818ff';

    if (isHovered && !isValidTile && !hasKnight) {
        backgroundColor = '#c21818ff';
    }
    return (
        <div
            style={{
                width: '60px',
                height: '60px',
                border: '1px solid #334155',
                backgroundColor,
                fontSize: '24px',
                fontWeight: 'bold',
                color: textColor,
                userSelect: 'none',
                justifyContent: 'center',
                alignItems: 'center',
                display: 'flex',
                cursor: 'pointer'
            }}
            onClick={() => onClick()}
            onMouseEnter={() => setIsHovered(true)}
            onMouseLeave={() => setIsHovered(false)}
        >
            {hasKnight ? 'K' : null}
        </div>
    )
}