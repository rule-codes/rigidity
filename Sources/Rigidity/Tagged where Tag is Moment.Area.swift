public import Quantity

extension Tagged::Tagged where Tag == Moment.Area, Underlying: Numeric {
    /// The flexural rigidity of a beam of this section and material `rhs`.
    @inlinable
    public static func * (lhs: Self, rhs: Modulus.Young.Value<Underlying>) -> Rigidity.Flexural.Value<Underlying> {
        Rigidity.Flexural.amount(lhs.underlying * rhs.underlying)
    }
}
