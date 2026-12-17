//
//  c.swift
//  MyApp
//
//  Created by Sanjeev Pant on 17/12/26.
//

import Foundation
import CreateML
import Playgrounds

func testingData() {
    guard let trainingDataFileURL = Bundle.main.url(forResource: "amazon-reviews", withExtension: "json"),
          let testingDataFileURL = Bundle.main.url(forResource: "testing-reviews", withExtension: "json") else {
        fatalError("Not able to find the resources")
    }
    
    do {
        let trainingDataTable = try MLDataTable(contentsOf: trainingDataFileURL)
        let testingDataTable = try MLDataTable(contentsOf: testingDataFileURL)
        
        let stats = """
        ==================================================
        Entries used for training: \(trainingDataTable.size)
        Entries used for testing: \(testingDataTable.size)
        """
        
        debugPrint("MLTableSize:: \(stats)")
        
        let sentimentClassifier = try MLTextClassifier(trainingData: trainingDataTable, textColumn: "text", labelColumn: "label")
        
//        let evaluationMetrics = sentimentClassifier.evaluation(on: testingDataTable)
        
        let trainingAccuracy = (1.0 - sentimentClassifier.trainingMetrics.classificationError) * 100
        let validationAccuracy = (1.0 - sentimentClassifier.validationMetrics.classificationError) * 100
//        let evaluationAccuracy = (1.0 - evaluationMetrics.classificationError) * 100


        let message = """
        ==================================================
        Training accuracy: \(trainingAccuracy)
        Validation accuracy: \(validationAccuracy)
        """
        
        debugPrint("\(message)")
        
        
        let modelFileURL = URL(fileURLWithPath: "/Users/sanjeevpant/Desktop/ReviewClassifier.mlmodel")
        
        let metaData = MLModelMetadata(author: "Sanjeev Pant", shortDescription: "A model to classify the reviews sentiment", version: "1.0")
        
        try sentimentClassifier.write(to: modelFileURL, metadata: metaData)
        
    } catch {
        debugPrint("Error found \(error.localizedDescription)")
    }
}

#Playground {
    testingData()
}

