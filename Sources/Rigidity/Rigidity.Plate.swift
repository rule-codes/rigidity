extension Rigidity {
    /// The flexural rigidity of a plate, stored in newton metres.
    public enum Plate {}
}

extension Rigidity.Plate: Quantity.Kind {
    public static var dimension: Quantity.Dimension { Quantity.Dimension(length: 2, mass: 1, time: -2) }
}

extension Rigidity.Plate {
    /// An amount of this kind, its scalar in newton metres.
    public typealias Value<Scalar> = Tagged<Rigidity.Plate, Scalar>
}
