interface SquareTiles {
    row: number;
    col: number;
    hasKnight?: boolean;
}

export function SquareComponent({ row, col, hasKnight }: SquareTiles) {
    const isEvenSquare = (row + col) % 2 == 0;
    const backgroundColor = isEvenSquare ? '#000000ff' : '#ffffffff';
    const textColor = '#c21818ff';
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
            }}
        >
            {hasKnight ? 'K' : null}
        </div>
    )
}