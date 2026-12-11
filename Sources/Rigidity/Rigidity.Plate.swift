extension Rigidity {
    public enum Plate {}
}

extension Rigidity.Plate: Quantity.Kind {
    public static var dimension: Quantity.Dimension { Quantity.Dimension(length: 2, mass: 1, time: -2) }
}

extension Rigidity.Plate {
    public typealias Value<Scalar> = Tagged<Rigidity.Plate, Scalar>
}
