import UIKit

final class LogInViewController: UIViewController {

    // MARK: - UI

    private let scrollView = UIScrollView()
    private let contentView = UIView()

    private let logoImageView: UIImageView = {
        let iv = UIImageView()
        iv.contentMode = .scaleAspectFit
        iv.clipsToBounds = true
        iv.translatesAutoresizingMaskIntoConstraints = false
        iv.image = UIImage(named: "logo")
        return iv
    }()
    
    private let formContainerView: UIView = {
        let v = UIView()
        v.translatesAutoresizingMaskIntoConstraints = false
        return v
    }()
    
    private let fieldsContainer: UIView = {
        let v = UIView()
        v.backgroundColor = .white
        v.layer.cornerRadius = 12
        v.layer.masksToBounds = false
        v.translatesAutoresizingMaskIntoConstraints = false
        return v
    }()

    private let loginTextField: UITextField = {
        let tf = UITextField()
        tf.placeholder = "Email or phone"
        tf.backgroundColor = .systemGray6
        tf.textColor = .black
        tf.font = .systemFont(ofSize: 16, weight: .regular)
        tf.tintColor = .systemBlue
        
        tf.layer.borderWidth = 0.5
        tf.layer.borderColor = UIColor.lightGray.cgColor
        tf.layer.cornerRadius = 10
        tf.layer.maskedCorners = [.layerMinXMinYCorner, .layerMaxXMinYCorner]
        tf.clipsToBounds = true

        tf.leftView = UIView(frame: CGRect(x: 0, y: 0, width: 12, height: 0))
        tf.leftViewMode = .always
        tf.autocapitalizationType = .none
        tf.autocorrectionType = .no
        tf.returnKeyType = .next
        tf.translatesAutoresizingMaskIntoConstraints = false
        return tf
    }()

    private let passwordTextField: UITextField = {
        let tf = UITextField()
        tf.placeholder = "Password"
        tf.isSecureTextEntry = true
        tf.backgroundColor = .systemGray6
        tf.textColor = .black
        tf.font = .systemFont(ofSize: 16, weight: .regular)
        
        tf.layer.borderWidth = 0.5
        tf.layer.borderColor = UIColor.lightGray.cgColor
        tf.layer.cornerRadius = 10
        tf.layer.maskedCorners = [.layerMinXMaxYCorner, .layerMaxXMaxYCorner]
        tf.clipsToBounds = true

        tf.leftView = UIView(frame: CGRect(x: 0, y: 0, width: 12, height: 0))
        tf.leftViewMode = .always
        tf.autocapitalizationType = .none
        tf.autocorrectionType = .no
        tf.returnKeyType = .done
        tf.translatesAutoresizingMaskIntoConstraints = false
        return tf
    }()
    
    private final class HighlightAlphaButton: UIButton {
        override var isHighlighted: Bool {
            didSet {
                self.alpha = self.isHighlighted ? 0.8 : (self.isEnabled ? 1.0 : 0.8)
            }
        }
        override var isEnabled: Bool {
            didSet {
                self.alpha = self.isEnabled ? 1.0 : 0.8
            }
        }
    }

    private let loginButton: UIButton = {
        let btn = HighlightAlphaButton(type: .system)
        btn.setTitle("Log In", for: .normal)
        btn.setTitleColor(.white, for: .normal)
        btn.backgroundColor = .systemBlue
        btn.layer.cornerRadius = 10
        btn.titleLabel?.font = UIFont.systemFont(ofSize: 17, weight: .semibold)
        btn.translatesAutoresizingMaskIntoConstraints = false

        btn.addTarget(nil, action: #selector(LogInViewController.loginTapped), for: .touchUpInside)
        return btn
    }()
    
    private let fieldHeight: CGFloat = 50
    private let sideInset: CGFloat = 16
    private let topLogoInset: CGFloat = 120
    private let betweenLogoAndForm: CGFloat = 120
    private let betweenFields: CGFloat = 0
    private let betweenFieldsAndButton: CGFloat = 20

    // MARK: - Lifecycle

    override func viewDidLoad() {
        super.viewDidLoad()
        scrollView.backgroundColor = .white
        
        setupHierarchy()
        setupConstraints()
        setupKeyboardHandling()
        updateButtonState()
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.navigationBar.isHidden = true
    }

    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        navigationController?.navigationBar.isHidden = false
    }

    // MARK: - Setup

    private func setupHierarchy() {
        view.addSubview(scrollView)
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        scrollView.addSubview(contentView)
        contentView.translatesAutoresizingMaskIntoConstraints = false

        contentView.addSubview(logoImageView)
        contentView.addSubview(formContainerView)
        
        formContainerView.addSubview(fieldsContainer)
        fieldsContainer.addSubview(loginTextField)
        fieldsContainer.addSubview(passwordTextField)
        
        formContainerView.addSubview(loginButton)

        loginTextField.delegate = self
        passwordTextField.delegate = self
    }

    private func setupConstraints() {
        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: view.topAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
           
            contentView.topAnchor.constraint(equalTo: scrollView.contentLayoutGuide.topAnchor),
            contentView.leadingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.leadingAnchor),
            contentView.trailingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.trailingAnchor),
            contentView.bottomAnchor.constraint(equalTo: scrollView.contentLayoutGuide.bottomAnchor),
            contentView.widthAnchor.constraint(equalTo: scrollView.frameLayoutGuide.widthAnchor),
            
            logoImageView.topAnchor.constraint(equalTo: contentView.safeAreaLayoutGuide.topAnchor, constant: topLogoInset),
            logoImageView.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
            logoImageView.widthAnchor.constraint(equalToConstant: 100),
            logoImageView.heightAnchor.constraint(equalToConstant: 100),
            
            formContainerView.topAnchor.constraint(equalTo: logoImageView.bottomAnchor, constant: betweenLogoAndForm),
            formContainerView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            formContainerView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            formContainerView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor),
        ])
        
        NSLayoutConstraint.activate([
            fieldsContainer.topAnchor.constraint(equalTo: formContainerView.topAnchor, constant: sideInset),
            fieldsContainer.leadingAnchor.constraint(equalTo: formContainerView.leadingAnchor, constant: sideInset),
            fieldsContainer.trailingAnchor.constraint(equalTo: formContainerView.trailingAnchor, constant: -sideInset),
        ])
        
        NSLayoutConstraint.activate([
            loginTextField.topAnchor.constraint(equalTo: fieldsContainer.topAnchor),
            loginTextField.leadingAnchor.constraint(equalTo: fieldsContainer.leadingAnchor),
            loginTextField.trailingAnchor.constraint(equalTo: fieldsContainer.trailingAnchor),
            loginTextField.heightAnchor.constraint(equalToConstant: fieldHeight),

            passwordTextField.topAnchor.constraint(equalTo: loginTextField.bottomAnchor, constant: betweenFields),
            passwordTextField.leadingAnchor.constraint(equalTo: fieldsContainer.leadingAnchor),
            passwordTextField.trailingAnchor.constraint(equalTo: fieldsContainer.trailingAnchor),
            passwordTextField.heightAnchor.constraint(equalToConstant: fieldHeight),
            
            passwordTextField.bottomAnchor.constraint(equalTo: fieldsContainer.bottomAnchor)
        ])
        
        NSLayoutConstraint.activate([
            loginButton.topAnchor.constraint(equalTo: fieldsContainer.bottomAnchor, constant: betweenFieldsAndButton),
            loginButton.leadingAnchor.constraint(equalTo: fieldsContainer.leadingAnchor),
            loginButton.trailingAnchor.constraint(equalTo: fieldsContainer.trailingAnchor),
            loginButton.heightAnchor.constraint(equalToConstant: fieldHeight),
            
            loginButton.bottomAnchor.constraint(lessThanOrEqualTo: formContainerView.safeAreaLayoutGuide.bottomAnchor, constant: -sideInset)
        ])
    }

    private func setupKeyboardHandling() {
        let tap = UITapGestureRecognizer(target: self, action: #selector(dismissKeyboard))
        tap.cancelsTouchesInView = false
        view.addGestureRecognizer(tap)

        NotificationCenter.default.addObserver(self, selector: #selector(keyboardWillChangeFrame(_:)), name: UIResponder.keyboardWillChangeFrameNotification, object: nil)
        NotificationCenter.default.addObserver(self, selector: #selector(keyboardWillHide(_:)), name: UIResponder.keyboardWillHideNotification, object: nil)
    }

    // MARK: - Actions

    @objc private func loginTapped() {
        view.endEditing(true)
        let vc = UIViewController()
        vc.view.backgroundColor = .systemBackground
        navigationController?.pushViewController(vc, animated: true)
    }

    @objc private func dismissKeyboard() {
        view.endEditing(true)
    }

    @objc private func keyboardWillChangeFrame(_ notification: Notification) {
        guard
            let userInfo = notification.userInfo,
            let endFrame = (userInfo[UIResponder.keyboardFrameEndUserInfoKey] as? NSValue)?.cgRectValue,
            let duration = userInfo[UIResponder.keyboardAnimationDurationUserInfoKey] as? TimeInterval
        else { return }

        let keyboardInView = view.convert(endFrame, from: nil)
        let bottomInset = max(0, view.bounds.maxY - keyboardInView.origin.y)

        UIView.animate(withDuration: duration) {
            self.scrollView.contentInset.bottom = bottomInset
            self.scrollView.verticalScrollIndicatorInsets.bottom = bottomInset
        }
    }

    @objc private func keyboardWillHide(_ notification: Notification) {
        guard let duration = notification.userInfo?[UIResponder.keyboardAnimationDurationUserInfoKey] as? TimeInterval else { return }
        UIView.animate(withDuration: duration) {
            self.scrollView.contentInset.bottom = 0
            self.scrollView.verticalScrollIndicatorInsets.bottom = 0
        }
    }

    private func updateButtonState() {
        let enabled = !(loginTextField.text?.isEmpty ?? true) && !(passwordTextField.text?.isEmpty ?? true)
        loginButton.isEnabled = enabled
        loginButton.alpha = enabled ? 1.0 : 0.8
    }
}

// MARK: - UITextFieldDelegate

extension LogInViewController: UITextFieldDelegate {
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        if textField === loginTextField {
            passwordTextField.becomeFirstResponder()
        } else {
            textField.resignFirstResponder()
            loginTapped()
        }
        return true
    }

    func textFieldDidChangeSelection(_ textField: UITextField) {
        updateButtonState()
    }

    func textFieldDidBeginEditing(_ textField: UITextField) {
        if textField === loginTextField || textField === passwordTextField {
            textField.alpha = 0.95
        }
    }

    func textFieldDidEndEditing(_ textField: UITextField) {
        textField.alpha = 1.0
    }
}
