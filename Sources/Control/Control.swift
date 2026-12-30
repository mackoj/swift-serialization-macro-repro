import Serialization

// Both macros as plain attributes: compiles.
@CommonSerializable
@CommonDeserializable
struct Point {
    var x: Int
    var y: Int
}

// A custom initializer in an extension keeps the memberwise one: compiles.
@CommonSerializable
@CommonDeserializable
struct StateRef {
    var components: [String]
}

extension StateRef {
    init(_ components: [String]) {
        self.components = components
    }
}

// The whole declaration inside `#if`, rather than the attributes alone: compiles.
#if SERIALIZATION
@CommonSerializable
@CommonDeserializable
struct Wrapped {
    var x: Int
}
#endif
