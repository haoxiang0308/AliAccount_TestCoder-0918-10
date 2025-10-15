import UIKit

class MyViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        self.view.backgroundColor = UIColor.systemBackground
    }

    override func loadView() {
        super.loadView()
        setupViews()
    }

    private func setupViews() {
        // Add and configure subviews here
    }
}