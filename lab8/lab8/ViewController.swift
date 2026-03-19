//
//  ViewController.swift
//  lab8
//
//  Created by Amelework Murti on 2026-03-19.
//

import UIKit

final class ViewController: UIViewController {

    @IBOutlet weak var logoImageView: UIImageView!
    @IBOutlet weak var outputTitleLabel: UILabel!
    @IBOutlet weak var outputValueLabel: UILabel!
    @IBOutlet weak var minusButton: UIButton!
    @IBOutlet weak var plusButton: UIButton!
    @IBOutlet weak var stepButton: UIButton!
    @IBOutlet weak var resetButton: UIButton!

    private var value: Int = 0
    private var step: Int = 2

    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        updateUI()
    }

    private func setupUI() {
        view.backgroundColor = .systemBackground

        outputTitleLabel.text = "Output"
        outputTitleLabel.font = UIFont.preferredFont(forTextStyle: .headline)

        outputValueLabel.textAlignment = .center
        outputValueLabel.font = UIFont.systemFont(ofSize: 32, weight: .semibold)
        outputValueLabel.layer.borderWidth = 1
        outputValueLabel.layer.borderColor = UIColor.systemGray4.cgColor
        outputValueLabel.layer.cornerRadius = 12
        outputValueLabel.clipsToBounds = true

        logoImageView.contentMode = .scaleAspectFit
        logoImageView.image = UIImage(named: "GBCLogo")

        configurePrimaryButton(minusButton, title: "-")
        configurePrimaryButton(plusButton, title: "+")
        configureSecondaryButton(stepButton)
        configureSecondaryButton(resetButton)

        resetButton.setTitle("Reset", for: .normal)
    }

    private func configurePrimaryButton(_ button: UIButton, title: String) {
        button.setTitle(title, for: .normal)
        button.titleLabel?.font = UIFont.systemFont(ofSize: 28, weight: .bold)
        button.backgroundColor = .systemBlue
        button.setTitleColor(.white, for: .normal)
        button.layer.cornerRadius = 10
        button.clipsToBounds = true
    }

    private func configureSecondaryButton(_ button: UIButton) {
        button.titleLabel?.font = UIFont.systemFont(ofSize: 18, weight: .semibold)
        button.backgroundColor = .systemGray6
        button.setTitleColor(.systemBlue, for: .normal)
        button.layer.cornerRadius = 10
        button.layer.borderWidth = 1
        button.layer.borderColor = UIColor.systemGray4.cgColor
        button.clipsToBounds = true
    }

    private func updateUI() {
        outputValueLabel.text = "\(value)"
        stepButton.setTitle("Step = \(step)", for: .normal)
    }

    @IBAction func minusTapped(_ sender: UIButton) {
        value -= step
        updateUI()
    }

    @IBAction func plusTapped(_ sender: UIButton) {
        value += step
        updateUI()
    }

    @IBAction func stepTapped(_ sender: UIButton) {
        step = (step == 1) ? 2 : 1
        updateUI()
    }

    @IBAction func resetTapped(_ sender: UIButton) {
        value = 0
        updateUI()
    }
}
