import blend2d

/// Base class for internal Swift-wrapped Blend2D errors.
public struct SwiftBlend2DError: Error, CustomStringConvertible {
    public let description: String

    @usableFromInline
    var result: BLResultCode

    @inlinable
    init(description: String, resultCode: BLResultCode) {
        self.description = description
        self.result = resultCode
    }

    @inlinable
    public init(filePath: String) {
        self.init(
            description: "No such file or directory \(filePath)",
            resultCode: .errorNoEntry
        )
    }

    @inlinable
    public init(fileNotOpenAtPath filePath: String?) {
        if let filePath = filePath {
            self.init(
                description: "File is no longer open at path \(filePath)",
                resultCode: .errorInvalidHandle
            )
        } else {
            self.init(
                description: "No file open",
                resultCode: .errorInvalidHandle
            )
        }
    }
}

@inlinable
func mapError(_ operation: @escaping () -> BLResult) -> SwiftBlend2DErrorMapper {
    SwiftBlend2DErrorMapper(operation: operation)
}

@usableFromInline
@discardableResult
func resultToError(_ operation: @autoclosure () -> BLResult) throws -> BLResult {
    let value = operation()
    let statusCode = BLResultCode(BLResultCode.RawValue(value))

    if statusCode != .success {
        throw statusCode
    }

    return value
}
