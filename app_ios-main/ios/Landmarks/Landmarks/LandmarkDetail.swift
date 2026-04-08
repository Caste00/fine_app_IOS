import SwiftUI

struct LandmarkDetail: View {
    @EnvironmentObject var userData: UserData
    var landmark: Landmark

    var landmarkIndex: Int {
        userData.landmarks.firstIndex(where: { $0.id == landmark.id })!
    }

    var body: some View {
        ScrollView {
            VStack {
                MapView(coordinate: landmark.locationCoordinate)
                    .frame(height: 300)

                CircleImage(image: landmark.image)
                    .offset(x: 0, y: -130)
                    .padding(.bottom, -130)

                VStack(alignment: .leading, spacing: 8) {

                    HStack {
                        Text(landmark.name)
                            .font(.title)
                        Spacer()
                        Button(action: {
                            self.userData.landmarks[self.landmarkIndex].isFavorite.toggle()
                        }) {
                            Image(systemName: userData.landmarks[landmarkIndex].isFavorite ? "star.fill" : "star")
                                .foregroundColor(userData.landmarks[landmarkIndex].isFavorite ? .yellow : .gray)
                        }
                    }

                    HStack {
                        Text("Stato:")
                            .font(.subheadline)
                            .fontWeight(.bold)
                        Text(landmark.state)
                            .font(.subheadline)
                    }

                    HStack(alignment: .top) {
                        Text("Pagamento:")
                            .font(.subheadline)
                            .fontWeight(.bold)
                        Text(landmark.payment.map { $0.rawValue }.joined(separator: ", "))
                            .font(.subheadline)
                    }

                    Divider()
                    Text(landmark.description)
                        .font(.body)
                }
                .padding()
            }
        }
        .edgesIgnoringSafeArea(.top)
        .navigationBarTitle(Text(landmark.name), displayMode: .inline)
    }
}

struct LandmarkDetail_Previews: PreviewProvider {
    static var previews: some View {
        let userData = UserData()
        return LandmarkDetail(landmark: userData.landmarks[0])
            .environmentObject(userData)
    }
}
