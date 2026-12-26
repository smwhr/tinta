// Whole-valued Float results at or above 1E+07 print in E notation, as .NET's
// float.ToString() does. Int values keep plain digits: ink integers are 32-bit, so
// INT() of a large float is out of ink's integer range but still prints plainly here.
{1234561.25 * 100000000.0}
{(0.5 * 2000000.5 * 100000.5) + 0}
{FLOAT(1234561.25 * 100000000.0)}
{1000000.5 * 1000.5}
{INT(1234561.25 * 100000000.0)}
-> END
