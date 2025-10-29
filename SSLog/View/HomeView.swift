import SwiftUI

struct HomeView: View {
    @ObservedObject var viewModel: AuthViewModel
    
    var body: some View {
        HStack {
            Image(systemName: "person.circle")
                .resizable()
                .frame(width: 32, height: 32)
                .foregroundColor(.blue)
            VStack(alignment: .leading) {
                Text("John Doe")
                    .font(.headline)
                Text("johndoe@example.com")
                    .font(.caption)
            }
            Spacer()
            Button {
                Task {
                    do {
                        try viewModel.signOut()
                        print("로그아웃 성공")
                    } catch {
                        print("로그아웃 실패")
                    }
                }
            } label: {
                Image(systemName: "power")
                    .foregroundStyle(.red)
            }
        }
        .padding()
        ScrollView {
            Text("home view")
        }
        .padding()
    }
}
