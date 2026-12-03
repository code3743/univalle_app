abstract final class AuthStrings {
  static const title = 'Inicia sesión';
  static const subtitle = 'Usa tu usuario y contraseña de SIRA para continuar.';
  static const usernameLabel = 'Usuario';
  static const usernameHint = 'Código-programa';
  static const usernameRequired = 'Ingresa tu usuario.';
  static const usernameInvalid =
      'Usa el formato código-programa (ej. 2012345-3D01).';
  static const passwordLabel = 'Contraseña';
  static const passwordRequired = 'Ingresa tu contraseña.';
  static const loggingIn = 'Iniciando sesión...';
  static const submit = 'Ingresar';
  static const missingCredentials = 'Usuario y contraseña son requeridos.';
  static const invalidCredentials = 'Usuario o contraseña incorrectos.';
  static const missingUsername = 'El usuario es requerido.';
  static const resetServiceUnavailable =
      'El servicio de recuperación no está disponible.';
  static const serverNotResponding = 'El servidor no responde.';
  static const forgotPassword = '¿Olvidaste tu contraseña?';
  static const resetPasswordTitle = 'Recuperar contraseña';
  static const resetPasswordSubtitle =
      'Ingresa tu usuario y te enviaremos instrucciones para restablecer tu contraseña.';
  static const resetPasswordSubmit = 'Recuperar contraseña';
  static String resetPasswordRetryIn(int seconds) =>
      'Reintentar en ${seconds}s';
  static const backToLogin = 'Volver al inicio de sesión';
  static const accept = 'Aceptar';
  static const resetPasswordSuccessTitle = 'Correo enviado';
  static const resetPasswordSuccessCopy =
      'Te enviamos un correo con las instrucciones para restablecer tu contraseña a:';
}
