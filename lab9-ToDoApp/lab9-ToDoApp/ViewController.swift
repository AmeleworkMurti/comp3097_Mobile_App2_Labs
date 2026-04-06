//
//  ViewController.swift
//  lab9-ToDoApp
//
//  Created by Amelework Murti on 2026-04-05.
//
import UIKit
import CoreData

class ViewController: UIViewController {

    @IBOutlet weak var taskTextField: UITextField!
    
    
    @IBAction func addTaskTapped(_ sender: UIButton) {
        
        guard let text = taskTextField.text, !text.isEmpty else {
            return
        }

        let context = (UIApplication.shared.delegate as!   AppDelegate).persistentContainer.viewContext

        let entity = NSEntityDescription.entity(forEntityName: "TodoTask", in: context)!
        let newTask = NSManagedObject(entity: entity, insertInto: context)
        newTask.setValue(text, forKey: "title")
        

        do {
            try context.save()
            print("Task saved!")
            taskTextField.text = ""
        } catch {
            print("Error saving task")
        }
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }


}

