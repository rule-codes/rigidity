import Rigidity
import Testing

enum `Rigidity Tests` {}

extension `Rigidity Tests` {
    @Suite struct `Rigidity holds kinds of quantity` {
        @Test func `Flexural is in newton square metres, of dimension length: 3, mass: 1, time: -2`() {
            #expect(Rigidity.Flexural.dimension == Quantity.Dimension(length: 3, mass: 1, time: -2))
            #expect(Rigidity.Flexural.amount(2.5).underlying == 2.5)
        }

        @Test func `Plate is in newton metres, of dimension length: 2, mass: 1, time: -2`() {
            #expect(Rigidity.Plate.dimension == Quantity.Dimension(length: 2, mass: 1, time: -2))
            #expect(Rigidity.Plate.amount(2.5).underlying == 2.5)
        }
    }

    @Suite struct `A flexural rigidity is a modulus times a moment of area` {
        @Test func `Its dimension balances`() throws {
            #expect(try Rigidity.Flexural.dimension == Modulus.Young.dimension * Moment.Area.dimension)
        }

        @Test func `E I, in both orders`() {
            #expect(Modulus.Young.pascals(2.0) * Moment.Area.amount(3.0) == Rigidity.Flexural.amount(6.0))
            #expect(Moment.Area.amount(3.0) * Modulus.Young.pascals(2.0) == Rigidity.Flexural.amount(6.0))
        }
    }
}
