//
//  TextClassifierView.swift
//  TextClasifier_CoreML
//
//  Created by Sanjeev Pant on 17/12/26.
//
import SwiftUI

struct TextClassifierView: View {
    @State var viewModel: TextClassifierViewModel = TextClassifierViewModel()
    @State var message: String = "I bought this for daily commuting, and after three weeks the battery life and fit are still the standout parts—easy to use and no complaints."
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 16) {
                TextField("Type a message...", text: $message, axis: .vertical)
                    .lineLimit(1...7)
                    .textFieldStyle(.roundedBorder)
                    .padding(.horizontal)
                
                VStack {
                    if !viewModel.sentimentImageName.isEmpty {
                        Image(systemName: viewModel.sentimentImageName)
                            .resizable()
                            .scaledToFit()
                            .frame(height: 50)
                            .foregroundStyle(.indigo)
                            .transition(.scale.combined(with: .opacity))
                    }
                }
                
                HStack(spacing: 20) {
                    Button("Clear") {
                        message = ""
                        self.viewModel.sentimentImageName = ""
                    }
                    .buttonBorderShape(.capsule)
                    .controlSize(.large)
                    .foregroundStyle(.white)
                    .tint(.indigo)
                    .cornerRadius(10)
                    
                    Button("Classify") {
                        self.viewModel.classify(forText: message)
                    }
                    .buttonBorderShape(.capsule)
                    .controlSize(.large)
                    .foregroundStyle(.white)
                    .tint(.indigo)
                    .cornerRadius(10)
                }
                
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
            .animation(.easeInOut(duration: 0.2), value: viewModel.sentimentImageName)
            .padding()
            .navigationTitle("TextClassifier")
        }
    }
}

#Preview() {
    TextClassifierView()
}



