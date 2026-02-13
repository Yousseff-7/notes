import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:notes_app/core/colors.dart';
import 'package:notes_app/logic/get-note/cubit.dart';
import 'package:notes_app/logic/get-note/states.dart';
import 'package:notes_app/presentation/screens/create_note.dart';
import 'package:notes_app/presentation/screens/log_in.dart';
import 'package:notes_app/presentation/widgets/button.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => GetNoteCubit()..getNotes(),
      child: Scaffold(
        backgroundColor: ColorsMan.primary,
        body: Center(
          child: Column(
            children: [
              SizedBox(height: 80),
              InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => CreateNote()),
                  );
                },
                child: Button(txt: "Add Note"),
              ),
              SizedBox(height: 16),
              BlocBuilder<GetNoteCubit, GetNotesStates>(
                builder: (context, state) {
                  if (state is GetNotesLoadingState) {
                    return CircularProgressIndicator();
                  } else if (state is GetNotesSuccessState) {
                    return SizedBox(
                      height: 450,
                      child: ListView.builder(
                        itemCount: state.data.length,
                        itemBuilder: (context, index) {
                          return Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Container(
                              width: 300,
                              height: 80,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8),
                                color: Color.fromRGBO(242, 214, 241, 0.14),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(17),
                                child: Row(
                                  children: [
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          state.data[index].headline,
                                          style: TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.w500,
                                            color: Colors.white,
                                          ),
                                        ),
                                        SizedBox(height: 6),
                                        Text(
                                          state.data[index].description,
                                          style: TextStyle(
                                            fontSize: 12,
                                            fontWeight: FontWeight.w400,
                                            color: Color.fromRGBO(
                                              217,
                                              217,
                                              217,
                                              1,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    Spacer(),
                                    Text(
                                      'hi',
                                      style: TextStyle(
                                        fontSize: 10,
                                        fontWeight: FontWeight.w400,
                                        color: Color.fromRGBO(217, 217, 217, 1),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    );
                  } else {
                    return SizedBox();
                  }
                },
              ),
              Spacer(),
              InkWell(
                onTap: () async {
                  final x = await SharedPreferences.getInstance();
                  x.setBool('isLogged', false);
                  Navigator.pushReplacement(
                    // ignore: use_build_context_synchronously
                    context,
                    MaterialPageRoute(builder: (context) => LogIn()),
                  );
                },
                child: Button(txt: "Log out"),
              ),
              SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}