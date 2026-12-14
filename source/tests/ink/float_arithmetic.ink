// Float arithmetic whose result is a whole number must stay a Float, as in ink's C#
// runtime (NativeFunctionCall returns FloatValue for float results). The inkjs runtime
// infers Int for whole results and disagrees on some of these lines, so it is not
// used as the reference here. Use parentheses: the compiler groups a * b / c as a * (b / c).
{(0.5 * 4) / 3}
{(0.5 * 4) + 1}
{(7 / 2) * 0.5}
{(2.5 * 2) / 4}
{0.5 * 20000000}
{(0.5 * 4) / 4}
-> END
