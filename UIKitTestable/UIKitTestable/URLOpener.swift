import UIKit



/// A type for wrapper classes that encapsulate an implementation of `UIApplication#open`.
/// - SeeAlso: `URLOpenerUsages`
@MainActor
public protocol URLOpenerProtocol {
    /// Attempts to open the resource at the specified URL.
    /// This method behave like `UIApplication#openURL`.
    func open(url: URL)


    /// Attempts to open the resource at the specified URL.
    /// This method behave like `UIApplication#open`.
    func open(url: URL, completion: @escaping @MainActor @Sendable (Bool) -> Void)


    /// Attempts to open the resource at the specified URL.
    /// This method behave like `UIApplication#open`.
    func open(url: URL, options: [UIApplication.OpenExternalURLOptionsKey: Any], completion: @escaping @MainActor @Sendable (Bool) -> Void)
}



/// Returns a stub that can call a last completion manually.
@MainActor
public func manualStub() -> URLOpenerManualStub {
    return URLOpenerManualStub()
}


/// Returns a stub that call the given completion immediately.
@MainActor
public func syncStub(willCallWith firstCallbackArgument: Bool = true) -> URLOpenerSyncStub {
    return URLOpenerSyncStub(willCallWith: firstCallbackArgument)
}


/// Returns a stub that call the given completion asynchronously.
@MainActor
public func asyncStub(willCallWith firstCallbackArgument: Bool = true) -> URLOpenerAsyncStub {
    return URLOpenerAsyncStub(willCallWith: firstCallbackArgument)
}


/// Returns a stub that will never call the given completion.
@MainActor
public func neverStub() -> URLOpenerNeverStub {
    return URLOpenerNeverStub()
}


/// Returns a spy that record how methods were called.
/// - Parameters:
///     - inherited: A dynamic base class control how call a completion.
@MainActor
public func spy(inheriting inherited: URLOpenerProtocol = URLOpenerNeverStub()) -> URLOpenerSpy {
    return URLOpenerSpy(inheriting: inherited)
}



/// A wrapper class to encapsulate a implementation of `UIApplication#open`.
/// You can replace the class to the stub or spy for testing.
/// - SeeAlso: `URLOpenerUsages`
@MainActor
public final class ApplicationURLOpener: URLOpenerProtocol {
    public func open(url: URL) {
        UIApplication.shared.open(url, options: [:], completionHandler: nil)
    }


    public func open(url: URL, completion: @escaping @MainActor @Sendable (Bool) -> Void) {
        UIApplication.shared.open(url, options: [:], completionHandler: completion)
    }


    public func open(url: URL, options: [UIApplication.OpenExternalURLOptionsKey: Any], completion: @escaping @MainActor @Sendable (Bool) -> Void) {
        UIApplication.shared.open(url, options: options, completionHandler: completion)
    }
}
