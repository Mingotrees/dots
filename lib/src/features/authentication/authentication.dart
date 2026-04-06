//Controllers
export 'presentation/controllers/signup_controller.dart';

//Bloc, Event, State
export 'presentation/bloc/auth_bloc.dart';
export 'presentation/bloc/auth_event.dart';
export 'presentation/bloc/auth_state.dart';

//widgets
export 'presentation/widgets/auth_error_text.dart';
export 'presentation/widgets/auth_button.dart';
export 'presentation/widgets/password_field.dart';
export 'presentation/widgets/forget_password_link.dart';
export 'presentation/widgets/input_field.dart';
export 'presentation/widgets/custom_signin_button.dart';

//pages
export 'presentation/pages/login_page.dart';
export 'presentation/pages/signup_page.dart';

//exceptions
export 'package:dots/src/exceptions/login_exception.dart';
export 'package:dots/src/exceptions/signup_exception.dart';
export 'package:dots/src/exceptions/signout_exception.dart';

//usecases
export 'domain/usecases/watch_auth_state.dart';
export 'domain/usecases/sign_in_with_email_and_password.dart';
export 'domain/usecases/sign_up_with_email_and_password.dart';
export 'domain/usecases/sign_in_with_google.dart';
export 'domain/usecases/sign_in_with_facebook.dart';
export 'domain/usecases/sign_out.dart';
export 'domain/usecases/read_user_profile.dart';