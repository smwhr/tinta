Sum: {add(2, 3)}
Fact 5: {fact(5)}
Concat: {"a" + "b"}
Int division: {7 / 2}
Modulo: {7 % 3}
Float: {7.5 / 2}
-> END

=== function add(a, b) ===
~ return a + b

=== function fact(n) ===
{ n <= 1:
    ~ return 1
}
~ return n * fact(n - 1)
