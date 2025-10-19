//
//  ViewController.swift
//  SimpsonBook
//
//  Created by Enes Talha Karagoz on 2.04.2025.
//

import UIKit

class ViewController: UIViewController, UITableViewDelegate, UITableViewDataSource {
    
    @IBOutlet weak var tableView: UITableView!
    
    var mySimpsons = [Simpson]()
    var chosenSimpson : Simpson?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        tableView.dataSource = self
        tableView.delegate = self
        
        let homer = Simpson(name: "Homer Simpson", job: "Nuclear Safety", image: UIImage(named: "Homer")!)
        let marge = Simpson(name: "Margeret Simpson", job: "Home queen", image: UIImage(named: "Marge")!)
        let bart  = Simpson(name: "Bart Simpson", job: "Student", image: UIImage(named: "Bart")!)
        let lisa = Simpson(name: "Lisa Simpson", job: "Student", image: UIImage(named: "Lisa")!)
        let maggie = Simpson(name: "Maggie Simpson", job: "Baby", image: UIImage(named: "Maggie")!)
        
        mySimpsons.append(contentsOf: [homer, marge, bart, lisa, maggie])
        
    }
    
  
        func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
            return mySimpsons.count
        }
        
        func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
            let cell = UITableViewCell()
            cell.textLabel?.text = mySimpsons[indexPath.row].name
            return cell
        }
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        chosenSimpson = mySimpsons[indexPath.row]
        self.performSegue(withIdentifier: "toVC2", sender: nil)
        
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "toVC2" {
            let destinationVC = segue.destination as! DetailsVC
            destinationVC.selectedSimpson = chosenSimpson
        }
    }
    
}
