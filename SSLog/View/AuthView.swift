import SwiftUI

struct AuthView: View {
    @StateObject var viewModel = AuthViewModel()
    
    @State private var isLoggedIn: Bool = false
    @State var isSignUp: Bool = false
    
    var body: some View {
        VStack {
            HStack {
                Text(isSignUp ? "회원가입" : "로그인")
                Spacer()
                Toggle("isSignUp", isOn: $isSignUp)
            }
            
            TextField("이메일", text: $viewModel.email)
                .padding()
                .keyboardType(.emailAddress)
            SecureField("패스워드", text: $viewModel.password)
                .padding()
            Spacer()
            
            Button {
                if isSignUp {
                    viewModel.signUp()
                } else {
                    print("로그인")
                }
            } label: {
                Text(isSignUp ? "회원가입" : "로그인")
            }
            .buttonStyle(CustomButton())
        }
        .padding()
        .fullScreenCover(isPresented: $isLoggedIn) {
            HomeView(viewModel: viewModel)
        }
        .onAppear {
            let authUser = try? FirebaseRepository.shared.fetchUser()
            isLoggedIn = authUser == nil ? true : false
        }
    }
}

struct CustomButton: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.headline)
            .foregroundColor(.white)
            .frame(maxWidth: .infinity)
            .padding(10)
            .background(Color.blue)
            .cornerRadius(10)
    }
}
