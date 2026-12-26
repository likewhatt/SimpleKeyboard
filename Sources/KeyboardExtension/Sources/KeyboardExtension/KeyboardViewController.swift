
import UIKit

final class KeyboardViewController: UIInputViewController {

    private let mainStack = UIStackView()
    private let menuPanel = UIStackView()
    private var autoAlpha = true
    private var menuVisible = false

    override func viewDidLoad() {
        super.viewDidLoad()
        buildKeyboard()
    }

    private func buildKeyboard() {
        view.backgroundColor = UIColor(
            red: 0.82, green: 0.84, blue: 0.88, alpha: 1
        )

        mainStack.axis = .vertical
        mainStack.spacing = 7
        mainStack.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(mainStack)

        NSLayoutConstraint.activate([
            mainStack.leadingAnchor.constraint(
                equalTo: view.leadingAnchor, constant: 4
            ),
            mainStack.trailingAnchor.constraint(
                equalTo: view.trailingAnchor, constant: -4
            ),
            mainStack.topAnchor.constraint(
                equalTo: view.topAnchor, constant: 6
            ),
            mainStack.bottomAnchor.constraint(
                equalTo: view.bottomAnchor, constant: -6
            ),
            view.heightAnchor.constraint(equalToConstant: 270)
        ])

        buildTopBar()
        buildMenu()
        addLetterRow("QWERTYUIOP")
        addLetterRow("ASDFGHJKL")
        addSpecialRow()
        buildBottomBar()
    }

    private func buildTopBar() {
        let row = UIStackView()
        row.axis = .horizontal
        row.distribution = .equalSpacing

        let title = UILabel()
        title.text = "English (US)"
        title.font = .systemFont(ofSize: 12)
        title.textColor = .darkGray

        let dots = makeButton("•••", .systemGray3, .darkText,
                              #selector(toggleMenu))
        dots.widthAnchor.constraint(equalToConstant: 48).isActive = true

        row.addArrangedSubview(title)
        row.addArrangedSubview(dots)
        mainStack.addArrangedSubview(row)
    }

    private func buildMenu() {
        menuPanel.axis = .vertical
        menuPanel.spacing = 5
        menuPanel.isHidden = true
        menuPanel.backgroundColor = .darkGray
        menuPanel.layer.cornerRadius = 9
        menuPanel.layoutMargins = UIEdgeInsets(
            top: 7, left: 10, bottom: 7, right: 10
        )
        menuPanel.isLayoutMarginsRelativeArrangement = true

        let heading = UILabel()
        heading.text = "Keyboard Options"
        heading.textColor = .white
        heading.font = .systemFont(ofSize: 13, weight: .semibold)

        let toggle = UIButton(type: .system)
        toggle.setTitle("Auto Alpha: ON", for: .normal)
        toggle.setTitleColor(.white, for: .normal)
        toggle.contentHorizontalAlignment = .left
        toggle.addTarget(
            self, action: #selector(toggleAutoAlpha),
            for: .touchUpInside
        )

        menuPanel.addArrangedSubview(heading)
        menuPanel.addArrangedSubview(toggle)
        mainStack.addArrangedSubview(menuPanel)
    }

    private func addLetterRow(_ letters: String) {
        let row = UIStackView()
        row.axis = .horizontal
        row.spacing = 3
        row.distribution = .fillEqually

        for character in letters {
            let button = makeButton(
                String(character), .white, .darkText,
                #selector(letterTapped(_:))
            )
            row.addArrangedSubview(button)
        }

        mainStack.addArrangedSubview(row)
    }

    private func addSpecialRow() {
        let row = UIStackView()
        row.axis = .horizontal
        row.spacing = 3
        row.distribution = .fillEqually

        row.addArrangedSubview(
            makeButton("⇧", .systemGray3, .darkText,
                       #selector(shiftKey))
        )

        for character in "ZXCVBNM" {
            row.addArrangedSubview(
                makeButton(
                    String(character), .white, .darkText,
                    #selector(letterTapped(_:))
                )
            )
        }

        row.addArrangedSubview(
            makeButton("⌫", .systemGray3, .darkText,
                       #selector(deleteKey))
        )

        mainStack.addArrangedSubview(row)
    }

    private func buildBottomBar() {
        let row = UIStackView()
        row.axis = .horizontal
        row.spacing = 5

        let number = makeButton(
            "123", .systemGray3, .darkText,
            #selector(numberKey)
        )

        let space = makeButton(
            "space", .white, .darkText,
            #selector(spaceKey)
        )

        let send = makeButton(
            "SEND", .systemBlue, .white,
            #selector(sendKey)
        )

        number.widthAnchor.constraint(equalToConstant: 55).isActive = true
        send.widthAnchor.constraint(equalToConstant: 105).isActive = true
        send.heightAnchor.constraint(equalToConstant: 45).isActive = true

        row.addArrangedSubview(number)
        row.addArrangedSubview(space)
        row.addArrangedSubview(send)

        mainStack.addArrangedSubview(row)
    }

    private func makeButton(
        _ title: String,
        _ background: UIColor,
        _ foreground: UIColor,
        _ action: Selector
    ) -> UIButton {
        let button = UIButton(type: .system)
        button.setTitle(title, for: .normal)
        button.backgroundColor = background
        button.setTitleColor(foreground, for: .normal)
        button.titleLabel?.font = .systemFont(
            ofSize: 15, weight: .medium
        )
        button.layer.cornerRadius = 5
        button.heightAnchor.constraint(
            equalToConstant: 34
        ).isActive = true
        button.addTarget(
            self, action: action, for: .touchUpInside
        )
        return button
    }

    @objc private func letterTapped(_ sender: UIButton) {
        guard let value = sender.title(for: .normal) else {
            return
        }

        let character = autoAlpha
            ? value.lowercased()
            : value.uppercased()

        textDocumentProxy.insertText(character)
    }

    @objc private func toggleMenu() {
        menuVisible.toggle()
        menuPanel.isHidden = !menuVisible
    }

    @objc private func toggleAutoAlpha() {
        autoAlpha.toggle()

        guard let button = menuPanel.arrangedSubviews.last
            as? UIButton else { return }

        button.setTitle(
            "Auto Alpha: " + (autoAlpha ? "ON" : "OFF"),
            for: .normal
        )
    }

    @objc private func spaceKey() {
        textDocumentProxy.insertText(" ")
    }

    @objc private func deleteKey() {
        textDocumentProxy.deleteBackward()
    }

    @objc private func shiftKey() {
        // Auto Alpha controls letter case.
    }

    @objc private func numberKey() {
        // Numeric layout can be added in a future version.
    }

    @objc private func sendKey() {
        // Inserts a newline. The host app decides
        // whether this submits a message or adds a line.
        textDocumentProxy.insertText("\n")
    }
}
