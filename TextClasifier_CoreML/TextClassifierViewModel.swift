//
//  TextClassifierViewModel.swift
//  TextClasifier_CoreML
//
//  Created by Sanjeev Pant on 17/12/26.
//


import NaturalLanguage
import Observation

@Observable
class TextClassifierViewModel {
    
    var sentimentImageName: String = ""
    
    @ObservationIgnored
    lazy var sentimentClassifier: NLModel? = {
        let model = try? NLModel(mlModel: ReviewClassifier().model)
        return model
    }()
    
    func classify(forText text: String) {
        if text.isEmpty {
           return
        }
        
        if let label = sentimentClassifier?.predictedLabel(for: text){
            debugPrint("Label is\(label)")
            switch label {
            case "positive":
                sentimentImageName = "hand.thumbsup.fill"
            case "negative":
                sentimentImageName = "hand.thumbsdown.fill"
            default:
                sentimentImageName = "equal.circle.fill"
            }
            
        }
    }
}
