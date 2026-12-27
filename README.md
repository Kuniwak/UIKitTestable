UIKitTestable
=============

![Swift 6.0 compatible](https://img.shields.io/badge/Swift%20version-6.0-green.svg)
![Swift Package Manager](https://img.shields.io/badge/SPM-compatible-green.svg)
[![MIT license](https://img.shields.io/badge/lisence-MIT-yellow.svg)](https://github.com/Kuniwak/UIKitTestable/blob/master/LICENSE)
[![Build Status](https://app.bitrise.io/app/cf31463e6b553102/status.svg?token=61qotT9hVzPoG4N-9TWU7A&branch=master)](https://app.bitrise.io/app/cf31463e6b553102)

UIKit becomes testable.



Usage
-----

### Testing with `UINavigationController.pushViewController(_:animated:)`

```swift
// BEFORE
import UIKit

class MyViewController: UIViewController {
    @IBAction func doSomething(_ sender: Any) {
        // Checking the whether pushViewController was called or not is hard.
        self.navigationController?.pushViewController(self)
    }
}
```

```swift
// AFTER
import UIKit
import UIKitTestable

class MyViewController: UIViewController {
    private let navigator: NavigatorProtocol

    @IBAction func doSomething(_ sender: Any) {
        // Easily inject a NavigatorStub or NavigatorSpy because they conform NavigatorProtocol.
        self.navigator.push(viewController: self)
    }
}
```

```swift
// MyViewControllerTests.swift
import XCTest
import UIKitTestable

class MyViewControllerTests: XCTestCase {
    func testDoSomething() {
        let navigatorSpy = NavigatorSpy()

        // Inject the spy to verify how many time the .push was called.
        let myViewController = MyViewController(navigatorSpy)

        myViewController.doSomething(nil)

        XCTAssertEqual(navigatorSpy.calledArgs.count, 1)
    }
}
```

See [other usages](https://kuniwak.github.io/UIKitTestable/UIKitTestableAppTests/Classes/NavigatorUsages.html).



### Testing with `UIViewController.present(_:animated:completion:)`

```swift
// BEFORE
import UIKit

class MyViewController: UIViewController {
    @IBAction func doSomething(_ sender: Any) {
        // Checking the whether present was called or not is hard.
        self.present(anotherViewController)
    }
}
```

```swift
// AFTER
import UIKit
import UIKitTestable

class MyViewController: UIViewController {
    private let modalPresenter: ModalPresenterProtocol

    @IBAction func doSomething(_ sender: Any) {
        // Easily inject a ModalPresenterStub or ModalPresenterSpy because they conform ModalPresenterProtocol.
        self.modalPresnter.present(viewController: anotherViewController)
    }
}
```

```swift
// MyViewControllerTests.swift
import XCTest
import UIKitTestable

class MyViewControllerTests: XCTestCase {
    func testDoSomething() {
        let modalPresenterSpy = ModalPresenterSpy()

        // Inject the spy to verify how many time the .present was called.
        let myViewController = MyViewController(modalPresenterSpy)

        myViewController.doSomething(nil)

        XCTAssertEqual(modalPresenterSpy.calledArgs.count, 1)
    }
}
```

See [other usages](https://kuniwak.github.io/UIKitTestable/UIKitTestable/Classes/ModalPresenter.html).



Documentations
--------------

- [Full documentations for `master`](https://kuniwak.github.io/UIKitTestable/UIKitTestable/index.html)



Installation
------------
### Swift Package Manager

Add the package to the `dependencies` in your `Package.swift`:

```swift
.package(url: "https://github.com/Kuniwak/UIKitTestable.git", from: "1.1.0"),
```

Or in Xcode, select **File > Add Package Dependencies...** and enter the repository URL.

The package provides two libraries: `UIKitTestable`, and `UIKitAssertions`, which contains helpers for tests.



License
-------

MIT.
