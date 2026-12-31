import XCTest

#if !DOCUMENTATION
import Rafinad
#endif

extension TestingElement where Accessibility: TextAccessibility {

    /// Текст компонента.
    ///
    /// Равен `nil` в случае, если компонент не найден или имеет некорректный тип.
    public var text: String? {
        element.contentText
    }

    /// Проверяет, что текст компонента равен указанному.
    ///
    /// - Parameters:
    ///   - text: Текст компонента.
    ///   - file: Файл, в котором должен произойти сбой.
    ///           По умолчанию используется имя файла, в котором был вызван этот метод.
    ///   - line: Номер строки, на которой должен произойти сбой.
    ///           По умолчанию используется номер строки, на которой был вызван этот метод.
    /// - Returns: Экземпляр тестируемого компонента.
    @discardableResult
    public func assert(
        text: String,
        file: StaticString = #filePath,
        line: UInt = #line
    ) -> Self {
        XCTAssertEqual(
            self.text,
            text,
            file: file,
            line: line
        )

        return self
    }

    /// Ждет указанное время, пока текст компонента не станет равен указанному.
    ///
    /// - Parameters:
    ///   - text: Текст компонента.
    ///   - timeout: Время ожидания текста компонента в секундах.
    ///              По умолчанию используется ``TestingOptions/waitDefaultTimeout``.
    ///   - failing: Флаг, определяющий необходимость сбоя после безуспешного ожидания.
    ///              По умолчанию флаг включен.
    ///   - file: Файл, в котором должен произойти сбой.
    ///           По умолчанию используется имя файла, в котором был вызван этот метод.
    ///   - line: Номер строки, на которой должен произойти сбой.
    ///           По умолчанию используется номер строки, на которой был вызван этот метод.
    /// - Returns: Экземпляр тестируемого компонента.
    @discardableResult
    public func waitForText(
        _ text: String,
        timeout: TimeInterval = TestingOptions.current.waitDefaultTimeout,
        failing: Bool = true,
        file: StaticString = #filePath,
        line: UInt = #line
    ) -> Self {
        wait(
            for: self.text == text,
            timeout: timeout,
            failing: failing,
            message: "Text of element \(element) was not equal to \(text) within \(timeout) seconds",
            file: file,
            line: line
        )
    }
}

extension XCUIElement {

    private var contentSnapshot: XCUIElementSnapshot? {
        guard exists, let snapshot = try? self.snapshot() else {
            return nil
        }

        if snapshot.elementType == .staticText {
            return snapshot
        }

        return snapshot
            .children
            .first { $0.elementType == .staticText }
    }

    fileprivate var contentText: String? {
        contentSnapshot?.label
    }
}
