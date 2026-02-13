import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:notes_app/core/colors.dart';
import 'package:notes_app/logic/log-in/cubit.dart';
import 'package:notes_app/logic/log-in/states.dart';
import 'package:notes_app/presentation/screens/create_note.dart';
import 'package:notes_app/presentation/screens/sign_up.dart';
import 'package:notes_app/presentation/widgets/button.dart';
import 'package:notes_app/presentation/widgets/txt_field.dart';
import 'package:shared_preferences/shared_preferences.dart';

// ignore: must_be_immutable
class LogIn extends StatelessWidget {
  TextEditingController email = TextEditingController();
  TextEditingController pass = TextEditingController();
  void logged() async {
    final x = await SharedPreferences.getInstance();
    x.setBool('isLogged', true);
  }

  LogIn({super.key});
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: BlocProvider(
        create: (context) => LogInCubit(),
        child: BlocConsumer<LogInCubit, LoginStates>(
          listener: (context, state) {
            if (state is LoginSuccessState) {
              logged();
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => CreateNote()),
              );
            } else if (state is LoginErrorState) {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text(state.em)));
            }
          },
          builder: (context, state) {
            return Scaffold(
              backgroundColor: ColorsMan.primary,
              body: Padding(
                padding: const EdgeInsets.all(30),
                child: ListView(
                  children: [
                    SizedBox(height: 30),
                    Center(
                      child: Text(
                        'Hi, Welcome Back',
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 24,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    SizedBox(height: 40),
                    Text(
                      'Email',
                      style: TextStyle(
                        fontWeight: FontWeight.w400,
                        fontSize: 14,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(height: 16),
                    TxtField(hnt: 'example@gmail.com', controller: email),
                    SizedBox(height: 16),
                    Text(
                      'Password',
                      style: TextStyle(
                        fontWeight: FontWeight.w400,
                        fontSize: 14,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(height: 16),
                    TxtField(hnt: 'Enter your password', controller: pass),
                    SizedBox(height: 65),
                    InkWell(
                      onTap: () {
                        context.read<LogInCubit>().logIn(email.text, pass.text);
                      },
                      child: Button(txt: 'Login'),
                    ),
                    SizedBox(height: 10),
                    Button(txt: 'Continue With Google'),
                    Spacer(),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Don't have an account?",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                        TextButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => SignUp()),
                            );
                          },
                          child: Text(
                            "Sign Up",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
