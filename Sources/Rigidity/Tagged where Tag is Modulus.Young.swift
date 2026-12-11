public import Quantity

extension Tagged::Tagged where Tag == Modulus.Young, Underlying: Numeric {
    @inlinable
    public static func * (lhs: Self, rhs: Moment.Area.Value<Underlying>) -> Rigidity.Flexural.Value<Underlying> {
        Rigidity.Flexural.amount(lhs.underlying * rhs.underlying)
    }
}
