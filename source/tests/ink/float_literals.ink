// Whole-number float literals. The compiled JSON was hand-edited to write
// 1.0 and 2.0 as "1.0f" and "2.0f", since the compiler writes them as plain
// numbers, which read back as ints. Expected values match the inkjs runtime.
{1.0 / 2}
{2.0 / 4}
{0.5 + 1}
-> END
