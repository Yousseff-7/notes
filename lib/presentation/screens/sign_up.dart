import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:notes_app/core/colors.dart';
import 'package:notes_app/logic/sign-up/cubit.dart';
import 'package:notes_app/logic/sign-up/states.dart';
import 'package:notes_app/presentation/screens/create_note.dart';
import 'package:notes_app/presentation/widgets/button.dart';
import 'package:notes_app/presentation/widgets/txt_field.dart';

// ignore: must_be_immutable
class SignUp extends StatelessWidget {
  TextEditingController email = TextEditingController();
  TextEditingController pass = TextEditingController();

  SignUp({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: BlocProvider(
        create: (context) => SignUpCubit(),
        child: BlocConsumer<SignUpCubit, SignUpStates>(
          listener: (context, state) {
            if (state is SignUpSuccessState) {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => CreateNote()),
              );
            }
          },
          builder: (context, state) {
            return Scaffold(
              backgroundColor: ColorsMan.primary,
              body: Padding(
                padding: const EdgeInsets.all(30),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 30),
                    Center(
                      child: Text(
                        'Create New Account',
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
                        context.read<SignUpCubit>().signUp(email.text, pass.text);
                      },
                      child: Button(txt: 'Sign Up'),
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
