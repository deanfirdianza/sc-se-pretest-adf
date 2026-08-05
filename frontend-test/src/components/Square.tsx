interface SquareTiles {
    row: number;
    col: number;
}

export function SquareComponent({ row, col }: SquareTiles) {
    const isEvenSquare = (row + col) % 2 == 0;
    const backgroundColor = isEvenSquare ? '#e2e8f0' : '#475569';
    return (
        <div
            style={{
                width: '60px',
                height: '60px',
                border: '1px solid #334155',
                backgroundColor,
            }}
        />
    )
}