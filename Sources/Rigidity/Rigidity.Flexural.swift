extension Rigidity {
    public enum Flexural {}
}

extension Rigidity.Flexural: Quantity.Kind {
    public static var dimension: Quantity.Dimension { Quantity.Dimension(length: 3, mass: 1, time: -2) }
}

extension Rigidity.Flexural {
    public typealias Value<Scalar> = Tagged<Rigidity.Flexural, Scalar>
}
