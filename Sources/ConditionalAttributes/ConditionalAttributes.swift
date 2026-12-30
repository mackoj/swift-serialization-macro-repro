import Serialization

#if SERIALIZATION
@CommonSerializable
@CommonDeserializable
#endif
struct Point {
    var x: Int
    var y: Int
}
