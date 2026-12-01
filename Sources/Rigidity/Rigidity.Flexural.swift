extension Rigidity {
    /// The flexural rigidity of a beam: Young's modulus times the second moment of area, stored in newton square metres.
    public enum Flexural {}
}

extension Rigidity.Flexural: Quantity.Kind {
    public static var dimension: Quantity.Dimension { Quantity.Dimension(length: 3, mass: 1, time: -2) }
}

extension Rigidity.Flexural {
    /// An amount of this kind, its scalar in newton square metres.
    public typealias Value<Scalar> = Tagged<Rigidity.Flexural, Scalar>
}
