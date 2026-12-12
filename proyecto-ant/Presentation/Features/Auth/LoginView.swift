import SwiftUI

struct LoginView: View {
    @State private var viewModel: LoginViewModel
    @State private var mostrarFormulario = false

    init(viewModel: LoginViewModel) {
        _viewModel = State(initialValue: viewModel)
    }

    var body: some View {
        ZStack {
            AppColor.background.ignoresSafeArea()

            VStack(spacing: 0) {
                Spacer()

                header
                    .padding(.bottom, mostrarFormulario ? 48 : 0)

                if mostrarFormulario {
                    formCard
                        .transition(.move(edge: .bottom).combined(with: .opacity))

                    if let mensaje = viewModel.mensajeError {
                        Text(mensaje)
                            .font(AppTypography.caption)
                            .foregroundColor(.red)
                            .multilineTextAlignment(.center)
                            .padding(.horizontal, AppLayout.screenPadding + 8)
                            .padding(.top, 16)
                    }

                    PrimaryButton(title: viewModel.cargando ? "Ingresando..." : "Iniciar sesión") {
                        Task { await viewModel.iniciarSesion() }
                    }
                    .disabled(viewModel.cargando)
                    .padding(.horizontal, AppLayout.screenPadding + 8)
                    .padding(.top, 32)
                    .transition(.opacity)

                    Button {
                        Task { await viewModel.crearCuenta() }
                    } label: {
                        Text("Crear cuenta")
                            .font(AppTypography.body)
                            .foregroundColor(AppColor.orangeDark)
                    }
                    .disabled(viewModel.cargando)
                    .padding(.top, 16)
                    .transition(.opacity)
                }

                Spacer()
                Spacer()

                if mostrarFormulario {
                    Text("Tus gastos, siempre bajo tu control.")
                        .font(AppTypography.caption)
                        .foregroundColor(AppColor.textSecondary)
                        .padding(.bottom, 24)
                        .transition(.opacity)
                }
            }
        }
        .onAppear {
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.8) {
                withAnimation(.spring(response: 0.6, dampingFraction: 0.8)) {
                    mostrarFormulario = true
                }
            }
        }
    }

    private var header: some View {
        VStack(spacing: 8) {
            HStack(spacing: 2) {
                Text("Ant")
                    .font(.system(size: 50, weight: .bold))
                    .foregroundColor(AppColor.textPrimary)
                Circle()
                    .fill(AppColor.orangePrimary)
                    .frame(width: 10, height: 10)
                    .offset(y: 4)
                    .padding(.leading, 5)
            }
            .padding(.bottom)

            Text("Registra tus gastos pequeños en 2 toques")
                .font(AppTypography.body)
                .foregroundColor(AppColor.textSecondary)
                .multilineTextAlignment(.center)
        }
    }

    private var formCard: some View {
        VStack(spacing: 24) {
            AppTextField(
                label: "EMAIL",
                text: $viewModel.email,
                keyboardType: .emailAddress,
                autocapitalization: .never,
                autocorrectionDisabled: true
            )
            AppTextField(
                label: "CONTRASEÑA",
                text: $viewModel.password,
                isSecure: true
            )
        }
        .padding(.horizontal, AppLayout.screenPadding + 8)
    }
}

#Preview {
    LoginView(viewModel: AppContainer().makeLoginViewModel())
}
