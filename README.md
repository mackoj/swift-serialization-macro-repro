# swift-serialization macro reproducers

Two compile failures with `@CommonSerializable` / `@CommonDeserializable`, found while adding opt-in support to existing libraries.

Tested with swift-serialization 0.1.2, Apple Swift 6.4.4 (swiftlang-6.4.4.3.6), macOS 27.3, arm64.

| Target | Result |
|---|---|
| `Control` | builds |
| `ConditionalAttributes` | fails |
| `CustomInitializer` | fails |

```sh
swift build --target Control
swift build --target ConditionalAttributes
swift build --target CustomInitializer
```

## 1. Attributes inside `#if` generate duplicate helpers

```swift
#if SERIALIZATION
@CommonSerializable
@CommonDeserializable
#endif
struct Point {
    var x: Int
    var y: Int
}
```

```
error: invalid redeclaration of 'CommonFields'
error: 'CommonFields' is ambiguous for type lookup in this context
```

Without the `#if` this builds. It appears that [`detectPeerMacros`](https://github.com/swiftlang/swift-serialization/blob/0.1.2/Sources/SerializationMacros/SharedMacroInfrastructure.swift#L199-L204) only reads the elements of `declaration.attributes` that are an `AttributeSyntax`. An `#if` block is a different node, so each macro does not see the other and both emit `CommonFields`.

Workaround: put the whole declaration inside `#if` (see `Control`). For an optional dependency this means writing the type twice, once per branch.

## 2. A custom initializer breaks the generated deserializer

```swift
@CommonSerializable
@CommonDeserializable
struct StateRef {
    var components: [String]

    init(_ components: [String]) {
        self.components = components
    }
}
```

```
error: extraneous argument label 'components:' in call
```

The generated code calls the memberwise initializer, which no longer exists once the type declares its own. Synthesized `Decodable` accepts the same type.

Workaround: move the initializer to an extension (see `Control`).
