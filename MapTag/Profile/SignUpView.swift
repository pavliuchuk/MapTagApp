import SwiftUI

struct SignUpView: View {
    @Binding var username: String
    @Binding var displayName: String
    @Binding var email: String
    let onCreateAccount: () -> Void
    
    var body: some View {
        ZStack {
            LinearGradient(colors: [.purple.opacity(0.6), .blue], startPoint: .topLeading, endPoint: .bottomTrailing)
                .ignoresSafeArea()
            
            VStack(spacing: 25) {
                Spacer()
                
                Text("Join MapTag")
                    .font(.system(size: 34, weight: .bold, design: .rounded))
                    .foregroundStyle(.white)
                    .shadow(radius: 2)
                    .padding(.bottom, 20)
                
                VStack(spacing: 15) {
                    CustomTextField(placeholder: "Username", text: $username, isSecure: false)
                    CustomTextField(placeholder: "Display Name", text: $displayName, isSecure: false)
                    CustomTextField(placeholder: "Email Address", text: $email, isSecure: false, keyboardType: .emailAddress)
                }
                .padding(.horizontal, 25)
                
                Spacer()
                createAccountButton
            }
        }
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .principal) {
                Text("Sign Up").font(.headline).foregroundStyle(.white)
            }
        }
        .tint(.white)
    }
    //that can be keeped, but you need preview for that
    private var createAccountButton: some View {
        Button(action: onCreateAccount) {
            Label("Create Account", systemImage: "arrow.right.circle.fill")
                .font(.headline.weight(.semibold))
                .frame(maxWidth: .infinity)
        }
        .buttonStyle(.bordered)
        .buttonBorderShape(.capsule)
        .controlSize(.large)
        .tint(.white)
        .padding(.horizontal, 40)
        .padding(.bottom, 50)
    }
    //that can be keeped, but you need preview for that
    struct CustomTextField: View {
        var placeholder: String
        @Binding var text: String
        var isSecure: Bool
        var keyboardType: UIKeyboardType = .default
        
        var body: some View {
            Group {
                if isSecure {
                    SecureField(placeholder, text: $text)
                } else {
                    TextField(placeholder, text: $text)
                        .keyboardType(keyboardType)
                        .autocapitalization(.none)
                        .autocorrectionDisabled()
                }
            }
            .padding()
            .background(Color.white.opacity(0.2))
            .cornerRadius(10)
            .foregroundStyle(.white)
        }
    }
}
