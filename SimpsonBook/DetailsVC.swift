//
//  DetailsVC.swift
//  SimpsonBook
//
//  Created by Enes Talha Karagoz on 2.04.2025.
//

import UIKit

class DetailsVC: UIViewController {
    @IBOutlet weak var imageView: UIImageView!
    @IBOutlet weak var jobLabel: UILabel!
    @IBOutlet weak var nameLabel: UILabel!
    
    var selectedSimpson: Simpson?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
            nameLabel.text = selectedSimpson?.name
            jobLabel.text = selectedSimpson?.job
            imageView.image = selectedSimpson?.image    

        // Do any additional setup after loading the view.
    }
    

}
