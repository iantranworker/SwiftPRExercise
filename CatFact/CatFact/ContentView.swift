import SwiftUI

struct CatRow {
    var fact: String
    var length: Int
}

struct ContentView: View {
    @State private var currentFact: String = "Tap the button to load a cat fact!"
    @State private var catImage: UIImage? = nil
    @State private var isPremiumUser: Bool = false
    @State private var factsList: [CatRow] = []
    
    var body: some View {
        VStack(spacing: 20) {
            Text("😺 Cat Fact Central 😺")
                .font(.title)
                .bold()
            
            if let image = catImage {
                Image(uiImage: image)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 200, height: 200)
                    .cornerRadius(10)
            } else {
                ProgressView()
                    .frame(width: 200, height: 200)
            }
            
            ScrollView {
                Text(currentFact)
                    .font(.body)
                    .padding()
                    .multilineTextAlignment(.center)
            }
            .frame(height: 100)
            
            List {
                ForEach(factsList, id: \.fact) { row in
                    VStack(alignment: .leading) {
                        Text(row.fact)
                            .font(.body)
                        Text("Length: \(row.length)")
                            .font(.caption)
                            .foregroundColor(.gray)
                    }
                }
            }
            .frame(height: 150)
            
            HStack(spacing: 20) {
                Button(action: {
                    let fact = fetchNewCatFact()
                    let image = fetchCatImage(id: "current")
                    
                    self.currentFact = fact
                    self.catImage = image
                    
                    logMessage("Fact updated successfully")
                }) {
                    Text("Get Single Fact")
                        .bold()
                        .padding()
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(8)
                }
                
                Button(action: {
                    let facts = fetchCatFactsList()
                    self.factsList = facts
                    
                    logMessage("List updated with \(facts.count) items")
                }) {
                    Text("Fetch List")
                        .bold()
                        .padding()
                        .background(Color.green)
                        .foregroundColor(.white)
                        .cornerRadius(8)
                }
            }
            
            Toggle("Enable Premium Facts", isOn: $isPremiumUser)
                .padding()
        }
        .padding()
        .onAppear {
            setupInitialViewData()
        }
    }
    
    func setupInitialViewData() {
        let initialImage = fetchCatImage(id: "init")
        self.catImage = initialImage
    }
}

#Preview {
    ContentView()
}
