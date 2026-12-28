import Foundation

public final class Go4Architecture {
  public init() {}

  public func helloworld(_ print: String) -> String {
    guard let ptr = print.withCString({ go4_helloworld($0) }) else { return print }
    return String(cString: ptr)
  }
}
