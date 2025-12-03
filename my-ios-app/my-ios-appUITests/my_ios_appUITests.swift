import XCTest

class MyIosAppUITests: XCTestCase {

    override func setUpWithError() throws {
        continueAfterFailure = false
    }

    func testLoginScreenElementsExist() throws {
        let app = XCUIApplication()
        app.launch()

        XCTAssertTrue(app.textFields["usernameTextField"].exists)
        XCTAssertTrue(app.secureTextFields["passwordTextField"].exists)
        XCTAssertTrue(app.buttons["loginButton"].exists)
    }

    func testLoginSuccess() throws {
        let app = XCUIApplication()
        app.launch()

        let usernameTextField = app.textFields["usernameTextField"]
        let passwordTextField = app.secureTextFields["passwordTextField"]
        let loginButton = app.buttons["loginButton"]

        usernameTextField.tap()
        usernameTextField.typeText("testUser")

        passwordTextField.tap()
        passwordTextField.typeText("testPassword")

        loginButton.tap()

        // Assuming successful login leads to a welcome label
        XCTAssertTrue(app.staticTexts["welcomeLabel"].exists)
    }

    func testLoginFailure() throws {
        let app = XCUIApplication()
        app.launch()

        let usernameTextField = app.textFields["usernameTextField"]
        let passwordTextField = app.secureTextFields["passwordTextField"]
        let loginButton = app.buttons["loginButton"]

        usernameTextField.tap()
        usernameTextField.typeText("wrongUser")

        passwordTextField.tap()
        passwordTextField.typeText("wrongPassword")

        loginButton.tap()

        // Assuming failure shows an error message
        XCTAssertTrue(app.alerts["Login Failed"].exists)
    }
}