import Serialization

// Synthesized `Decodable` accepts this type. The generated deserializer calls `StateRef(components:)`.
@CommonSerializable
@CommonDeserializable
struct StateRef {
    var components: [String]

    init(_ components: [String]) {
        self.components = components
    }
}
