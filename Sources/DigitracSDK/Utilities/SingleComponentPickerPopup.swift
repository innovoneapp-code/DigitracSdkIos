//
//  SingleComponentPickerPopup.swift
//  DigitracSDK
//
//  Created by Harsh Kumawat on 09/02/26.
//

import UIKit

final class SingleComponentPickerPopup: UIView {

    // MARK: - UI
    let pickerView = UIPickerView()
    let cancelButton = UIButton(type: .system)
    private let doneButton = UIButton(type: .system)
    private let toolbar = UIToolbar()

    // MARK: - Data
    private var items: [String] = []
    private var doneHandler: (() -> Void)?

    // MARK: - Init
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupUI()
    }

    // MARK: - Setup
    private func setupUI() {
        backgroundColor = UIColor.black.withAlphaComponent(0.4)
        frame = UIScreen.main.bounds

        let container = UIView()
        container.backgroundColor = .white
        container.translatesAutoresizingMaskIntoConstraints = false
        addSubview(container)

        toolbar.translatesAutoresizingMaskIntoConstraints = false
        pickerView.translatesAutoresizingMaskIntoConstraints = false

        cancelButton.setTitle("Cancel", for: .normal)
        doneButton.setTitle("Done", for: .normal)

        if #available(iOS 14.0, *) {
            toolbar.items = [
                UIBarButtonItem(customView: cancelButton),
                UIBarButtonItem.flexibleSpace(),
                UIBarButtonItem(customView: doneButton)
            ]
        } else {
            // Fallback on earlier versions
        }

        container.addSubview(toolbar)
        container.addSubview(pickerView)

        NSLayoutConstraint.activate([
            container.leadingAnchor.constraint(equalTo: leadingAnchor),
            container.trailingAnchor.constraint(equalTo: trailingAnchor),
            container.bottomAnchor.constraint(equalTo: bottomAnchor),

            toolbar.topAnchor.constraint(equalTo: container.topAnchor),
            toolbar.leadingAnchor.constraint(equalTo: container.leadingAnchor),
            toolbar.trailingAnchor.constraint(equalTo: container.trailingAnchor),
            toolbar.heightAnchor.constraint(equalToConstant: 44),

            pickerView.topAnchor.constraint(equalTo: toolbar.bottomAnchor),
            pickerView.leadingAnchor.constraint(equalTo: container.leadingAnchor),
            pickerView.trailingAnchor.constraint(equalTo: container.trailingAnchor),
            pickerView.bottomAnchor.constraint(equalTo: container.bottomAnchor),
            pickerView.heightAnchor.constraint(equalToConstant: 216)
        ])

        pickerView.dataSource = self
        pickerView.delegate = self

        doneButton.addTarget(self, action: #selector(doneTapped), for: .touchUpInside)
        cancelButton.addTarget(self, action: #selector(dismiss), for: .touchUpInside)
    }

    // MARK: - Public API (matches AYPopupPickerView)
    func display(itemTitles: [String], doneHandler: @escaping () -> Void) {
        self.items = itemTitles
        self.doneHandler = doneHandler
        pickerView.reloadAllComponents()

        if let window = UIApplication.shared.windows.first {
            window.addSubview(self)
        }
    }

    // MARK: - Actions
    @objc private func doneTapped() {
        doneHandler?()
        dismiss()
    }

    @objc private func dismiss() {
        removeFromSuperview()
    }
}

// MARK: - UIPickerView
extension SingleComponentPickerPopup: UIPickerViewDataSource, UIPickerViewDelegate {

    func numberOfComponents(in pickerView: UIPickerView) -> Int {
        1
    }

    func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int {
        items.count
    }

    func pickerView(_ pickerView: UIPickerView, titleForRow row: Int, forComponent component: Int) -> String? {
        items[row]
    }
}
