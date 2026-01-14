//
//  ViewController.swift
//  ICM_IOS
//
//  Created by Tardes on 13/1/26.
//

import UIKit

class ControlRefactor: UIViewController {

    @IBOutlet weak var Labelweight: UILabel!
    
    @IBOutlet weak var Labelheight: UILabel!
    
    
    
    
    @IBOutlet weak var Sliderweight: UISlider!
    
    @IBOutlet weak var heightSteppers: UIStepper!
    
    
    @IBOutlet weak var ResultLabel: UILabel!
    
    
    
    @IBOutlet weak var MoreInformation: UILabel!
    
    var weight: Float = 50
    var height: Float = 170.0
  //  @IBOutlet weak var CalcularIMC: UIButton!

    override func viewDidLoad() {
        
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        
      //  Labelweight.text = "HOLAAA"
        
       // Labelweight.text = "\(Int(Sliderweight.value))"
       // Labelheight.text = "\(Int(heightSteppers.value))"
        
    }
    
    
    
    


    @IBAction func WeightChenged(_ sender: Any) {
       // print(  "Peso cambio")
         weight = Sliderweight.value
        Labelweight.text = "\(Int(weight)) Kg"
    }
    
    @IBAction func HeightChenged(_ sender: Any) {
        //print("Altura cambio")
         height = Float(heightSteppers.value)
        Labelheight.text = "\(Int(height)) cm"
        
    }
    
    
    
    @IBAction func CalculetorICM(_ sender: Any) {
    print("He presionado el boton")

        let heightInMeters: Float = height / 100.0
        let bmi = weight / powf(heightInMeters, 2)
        
        print( "el IMC es \(bmi)" )
        
        ResultLabel.text = String(format: "%.2f", bmi)
        
        var resultClear: String = ""
        var resultColor: UIColor = .black
        
        switch bmi {
        case 0 ..< 18.5:
            /*
            // bajo peso
            MoreInformation.text = "Bajo peso"
            ResultLabel.textColor = UIColor.underweightICM
            MoreInformation.textColor = UIColor.underweightICM
             
             */
            resultClear = "Bajo peso"
            resultColor = UIColor.underweightICM
            
        case 18.5 ..< 25:
            /*
            MoreInformation.text = "Peso saludable"
            ResultLabel.textColor = UIColor.normalweightIMC
            MoreInformation.textColor = UIColor.normalweightIMC
            
             */
            resultClear = "Peso saludable"
            resultColor = UIColor.normalweightIMC

        case 25 ..< 30:
            /*
            MoreInformation.text = "Sobrepeso"
            ResultLabel.textColor = UIColor.overweigthICM
            MoreInformation.textColor = UIColor.overweigthICM
            */
            resultClear =  "Sobrepeso"
            resultColor = UIColor.overweigthICM
            
        case 30 ..< 40:
            /*
            MoreInformation.text = "Obesidad"
            ResultLabel.textColor = UIColor.obesityICM
            MoreInformation.textColor = UIColor.obesityICM
            */
            resultClear = "Obesidad"
            resultColor = UIColor.obesityICM
        default :
            /*
            MoreInformation.text = "Obesidad extrema"
            ResultLabel.textColor = UIColor.extremeObesityICM
            MoreInformation.textColor = UIColor.extremeObesityICM
            
             */
            resultClear = "Obesidad extrema"
            resultColor = UIColor.extremeObesityICM
        
        }
        
        
        MoreInformation.text = resultClear
        MoreInformation.textColor = resultColor
        ResultLabel.textColor = resultColor
        
    }
    
    
 
    
    
    
    
    /////wsdaadsdsa
}

