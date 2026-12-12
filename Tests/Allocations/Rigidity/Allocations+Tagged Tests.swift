#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Rigidity
    import Testing

    extension Allocations {
        @Test
        func `Tagged product of modulus and area`() {
            let modulus = Modulus.Young.pascals(2.0)
            let area = Moment.Area.amount(3.0)
            Self.record("Tagged::Tagged.*(_:_:)", expected: 0) {
                Benchmark.consume(modulus * area)
                Benchmark.consume(area * modulus)
            }
        }
    }
#endif
