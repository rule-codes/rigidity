# rigidity

Use this package when a value is one of the kinds of rigidity. `Rigidity` is a namespace; each kind nested in it is a kind of quantity of swift-quantity, and an amount of it is a `Tagged<Rigidity.Kind, Scalar>`. `Rigidity.Plate` is defined as D = E h^3 / 12 (1 - nu^2), with E Young's modulus, h the thickness and nu Poisson's ratio; make it with `amount(_:)`, it owns no operator.

## Laws

- `Rigidity.Flexural` is the flexural rigidity of a beam: Young's modulus times the second moment of area, stored in newton square metres, of dimension length: 3, mass: 1, time: -2; make an amount with `Rigidity.Flexural.amount(_:)`.
- `Rigidity.Plate` is the flexural rigidity of a plate, stored in newton metres, of dimension length: 2, mass: 1, time: -2; make an amount with `Rigidity.Plate.amount(_:)`.
- Amounts of one kind add, scale and compare as swift-quantity gives every kind; they never mix with another kind, even one of the same dimension.
- Young's modulus times a second moment of area is a flexural rigidity (E I), in either order.
