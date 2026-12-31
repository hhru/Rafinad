import XCTest

#if !DOCUMENTATION
import Rafinad
#endif

extension TestingElement where Accessibility: ImageAccessibility {

    /// Метка изображения.
    ///
    /// Равна `nil` в случае, если компонент не найден или имеет некорректный тип.
    public var label: String? {
        element.contentLabel
    }

    /// Проверяет, что метка изображения равна указанной.
    ///
    /// - Parameters:
    ///   - label: Метка изображения.
    ///   - file: Файл, в котором должен произойти сбой.
    ///           По умолчанию используется имя файла, в котором был вызван этот метод.
    ///   - line: Номер строки, на которой должен произойти сбой.
    ///           По умолчанию используется номер строки, на которой был вызван этот метод.
    /// - Returns: Экземпляр тестируемого компонента.
    @discardableResult
    public func assert(
        label: String,
        file: StaticString = #filePath,
        line: UInt = #line
    ) -> Self {
        XCTAssertEqual(
            self.label,
            label,
            file: file,
            line: line
        )

        return self
    }

    /// Ждет указанное время, пока метка изображения не станет равна указанной.
    ///
    /// - Parameters:
    ///   - label: Метка изображения.
    ///   - timeout: Время ожидания метки изображения в секундах.
    ///              По умолчанию используется ``TestingOptions/waitDefaultTimeout``.
    ///   - failing: Флаг, определяющий необходимость сбоя после безуспешного ожидания.
    ///              По умолчанию флаг включен.
    ///   - file: Файл, в котором должен произойти сбой.
    ///           По умолчанию используется имя файла, в котором был вызван этот метод.
    ///   - line: Номер строки, на которой должен произойти сбой.
    ///           По умолчанию используется номер строки, на которой был вызван этот метод.
    /// - Returns: Экземпляр тестируемого компонента.
    @discardableResult
    public func waitForLabel(
        _ label: String,
        timeout: TimeInterval = TestingOptions.current.waitDefaultTimeout,
        failing: Bool = true,
        file: StaticString = #filePath,
        line: UInt = #line
    ) -> Self {
        wait(
            for: self.label == label,
            timeout: timeout,
            failing: failing,
            message: "Label of element \(element) was not equal to \(label) within \(timeout) seconds",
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

        if snapshot.elementType == .image {
            return snapshot
        }

        return snapshot
            .children
            .first { $0.elementType == .image }
    }

    fileprivate var contentLabel: String? {
        contentSnapshot?.label
    }
}
