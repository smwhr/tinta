// Equal-valued items from the same list: the seeded pick must not depend on hash order.
LIST Fruit = apple = 1, banana = 1, cherry = 2, date = 2
~ SEED_RANDOM(7)
{LIST_RANDOM(LIST_ALL(Fruit))}
{LIST_RANDOM(LIST_ALL(Fruit))}
{LIST_RANDOM(LIST_ALL(Fruit))}
{LIST_RANDOM(LIST_ALL(Fruit))}
-> END
