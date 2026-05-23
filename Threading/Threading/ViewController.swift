//
//  ViewController.swift
//  Threading
//
//  Created by Talha Pakdil on 23.05.2026.
//

import UIKit

class ViewController: UIViewController,UITableViewDelegate,UITableViewDataSource {
  
   let urlStrings = ["https://static.vecteezy.com/system/resources/thumbnails/053/857/616/small/large-elephant-standing-in-a-field-of-tall-grass-the-elephant-is-the-main-focus-of-the-image-and-it-is-looking-directly-at-the-camera-concept-of-awe-and-wonder-as-the-elephant-s-size-free-photo.jpg","https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRVlBSK25lzFNjAhTWR3y_0PLNqne6zBUl8uw&s"]
    var tracker = 0
    var data = Data()
    
    @IBOutlet weak var tableView: UITableView!
    
    @IBOutlet weak var imageView: UIImageView!
    override func viewDidLoad() {
        super.viewDidLoad()
        
        tableView.delegate = self
        tableView.dataSource = self
        
        
        DispatchQueue.global().async {
            self.data = try! Data(contentsOf: URL(string: self.urlStrings[self.tracker])!)
            DispatchQueue.main.async {
                self.imageView.image = UIImage(data: self.data)

            }
            
        }
        
      
        
        
        self.navigationController?.navigationBar.topItem?.rightBarButtonItem = UIBarButtonItem(barButtonSystemItem: .compose, target: self, action: #selector(changeImage))
    }
    
    @objc func changeImage(){
        if tracker == 0 {
            tracker+=1
        }else {
            tracker-=1
        }
        
        
        DispatchQueue.global().async {
            self.data = try! Data(contentsOf: URL(string: self.urlStrings[self.tracker])!)
            DispatchQueue.main.async {
                self.imageView.image = UIImage(data: self.data)

            }
            
        }
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return 25
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        
        let cell = UITableViewCell()
        cell.textLabel?.text = "threading test"
        return cell
    }
    


}

