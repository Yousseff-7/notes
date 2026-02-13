import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:notes_app/core/colors.dart';
import 'package:notes_app/data/created_data.dart';
import 'package:notes_app/logic/create-note/cubit.dart';
import 'package:notes_app/logic/create-note/states.dart';
import 'package:notes_app/presentation/screens/home_screen.dart';
import 'package:notes_app/presentation/widgets/button.dart';
import 'package:notes_app/presentation/widgets/txt_field.dart';

// ignore: must_be_immutable
class CreateNote extends StatelessWidget {
  TextEditingController addr = TextEditingController();
  TextEditingController desc = TextEditingController();

  CreateNote({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: BlocProvider(
        create: (context) => CreateNoteCubit(),
        child: BlocConsumer<CreateNoteCubit, CreateNoteStates>(
          listener: (context, state) {
            // TODO: implement listener
            if (state is CreateNotesSuccessState) {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => HomeScreen()),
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
                    Text(
                      'Create New Note',
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 24,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(height: 40),
                    Text(
                      'Head line',
                      style: TextStyle(
                        fontWeight: FontWeight.w400,
                        fontSize: 14,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(height: 16),
                    TxtField(controller: addr, hnt: 'Enter note address'),
                    SizedBox(height: 16),
                    Text(
                      'Description',
                      style: TextStyle(
                        fontWeight: FontWeight.w400,
                        fontSize: 14,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(height: 16),
                    TxtField(controller: desc, hnt: 'Enter your Description'),
                    Spacer(),
                    Button(txt: 'Select Media'),
                    SizedBox(height: 8),
                    InkWell(
                      child: Button(txt: 'Create'),
                      onTap: () {
                        context.read<CreateNoteCubit>().createNote(
                          NoteModel(
                            headline: addr.text,
                            description: desc.text,
                            createdAt: DateTime.now(),
                          ),
                        );
                      },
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
