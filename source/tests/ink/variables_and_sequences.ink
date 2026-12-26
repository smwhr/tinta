VAR count = 0
VAR name = "world"

Hello {name}!
~ count = count + 3
Count is {count}.
{count > 2: big | small}
{&once|twice|thrice}
{&once|twice|thrice}
{&once|twice|thrice}
-> knot

=== knot ===
Visited {knot} times. Turns since: {TURNS_SINCE(-> knot)}.
* [Again] -> knot
* [Finish] -> finish

=== finish ===
Done with {count}.
-> END
