//
//  ViewController.swift
//  Dice roller
//
//  Created by user on 09/09/25.
//

import UIKit


class ViewController: UIViewController {
    
    
    let BackgroundImageView = UIImageView();
    @IBOutlet weak var DiceoneLeft: UIImageView!
    @IBOutlet weak var DiceoneRight: UIImageView!
    @IBOutlet weak var DiceSum: UILabel!
    @IBOutlet weak var target: UILabel!
    @IBOutlet weak var Restart: UIButton!
    @IBOutlet weak var Roll: UIButton!
    
    var tar = 0;
    let DiceFaces = [
        UIImage(named: "Diceone"),
        UIImage(named: "DiceTwo"),
        UIImage(named: "DiceThree"),
        UIImage(named: "DiceFour"),
        UIImage(named: "DiceFive"),
        UIImage(named: "DiceSix")
    ]
    
    var sum = 0
    
    override func viewDidLoad() {
        super.viewDidLoad();
        setTarget();
//        setBackground();
    }
    

    func setTarget(){
        tar = Int.random(in: 2...12);
        target.text = "Target = \(tar)";
        Restart.isHidden = true;
    }
    
//    func setBackground(){
//        view.addSubview(BackgroundImageView);
//        BackgroundImageView.translatesAutoresizingMaskIntoConstraints = false
//        BackgroundImageView.topAnchor.constraint(equalTo: view.topAnchor).isActive = true
//        BackgroundImageView.bottomAnchor.constraint(equalTo: view.bottomAnchor).isActive = true
//        BackgroundImageView.leadingAnchor.constraint(equalTo: view.leadingAnchor).isActive = true
//        BackgroundImageView.trailingAnchor.constraint(equalTo: view.trailingAnchor).isActive = true
//        
//        BackgroundImageView.image = UIImage(named: "blueBG")
//        BackgroundImageView.contentMode = .scaleAspectFit
//    }
//    
    
    
    @IBAction func RollButton(_ sender: UIButton) {
        
        let randomRight = Int.random(in: 0..<6);
        let randomLeft = Int.random(in: 0..<6);
        sum = (randomLeft+1) + (randomRight+1);
        
        if sum == tar {
            Roll.isHidden = true;
            Restart.isHidden = false;
            DiceSum.text = "Win"
            DiceSum.textColor = UIColor.white
        }else{
            DiceSum.textColor = UIColor.red
            Restart.isHidden = true;
        }
        
        DiceoneLeft.image = DiceFaces[randomLeft];
        DiceoneRight.image = DiceFaces[randomRight];
        DiceSum.text = "\(sum)";
        print("\n\n\n\n\n\n ",self)
        
    }
    
    //restart or retry
    @IBAction func Restart(_ sender: Any) {
        Roll.isHidden = false;
        Restart.isHidden = true;
        setTarget();
        DiceSum.text = "--";
        print("\n\n\n\n\n\n ",self)
    }
    
}

