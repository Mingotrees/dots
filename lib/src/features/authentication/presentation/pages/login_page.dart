import 'package:dots/src/features/authentication/presentation/bloc/auth_bloc.dart';
import 'package:dots/src/features/authentication/presentation/bloc/auth_event.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/datasources/firebase_auth_datasource.dart';
import '../../data/repositories/auth_repository_impl.dart';
import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import 'package:dots/src/common_widgets/app_background.dart';
import 'package:dots/src/features/authentication/presentation/widgets/email_field.dart';
import 'package:dots/src/features/authentication/presentation/widgets/password_field.dart';
import 'package:dots/src/features/authentication/presentation/widgets/login_button.dart';
import 'package:dots/src/common_widgets/common_widgets.dart';
import 'package:dots/src/features/authentication/presentation/widgets/widgets.dart';


class LoginPage extends StatefulWidget {
 
  const LoginPage({super.key});
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose(){
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _signIn(){
    context.read<AuthBloc>().add(
      AuthSignInRequested(
        email: _emailController.text.trim(), 
        password: _passwordController.text.trim(),
        ),
    );
  }

  //todo make like this for auth errors
    // child: BlocListener<AuthBloc, AuthState>(
    //             listener: (context, state) {
    //               if (state is AuthError) {
    //                 ScaffoldMessenger.of(context).showSnackBar(
    //                   SnackBar(content: Text(state.message)),
    //                 );
    //               }
    //             }
    //           ),
  @override
  Widget build(BuildContext context){
    return Scaffold(
      body: AppGradientBackground(
        child: SafeArea(
          child: Container(
              padding: EdgeInsets.fromLTRB(30,0,30,0),
              child: Column(
                spacing: 20,
                children: [
                  EmailField(controller: _emailController,),
                  PasswordField(controller: _passwordController,),
                  InkWell(
                    onTap: () {
                      // Action to perform when the text is clicked
                      print('Text Clicked!');
                    },
                    child: RichText(
                      text: TextSpan(
                        style: TextStyle(
                          decoration: TextDecoration.underline,
                          decorationColor: Colors.white,
                          fontSize: 12,
                          color: Colors.white
                        ),
                        children: [
                          TextSpan(text: "Forget "),
                          TextSpan(
                            style: TextStyle(fontWeight: FontWeight.bold),
                            text: "Username "),
                          TextSpan(text: "or "),
                          TextSpan(
                            style: TextStyle(fontWeight: FontWeight.bold),
                            text: "Password "
                            ),
                        ]
                      ),
                    ),
                  ),
                  LoginButton(onPressed: _signIn),
                ]
            ),
          ),
        ),
      ),
    );
  }
}