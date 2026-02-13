class SignUpStates {}

class SignUpIntialState extends SignUpStates {}

class SignUpLoadingState extends SignUpStates {}

class SignUpSuccessState extends SignUpStates {}

class SignUpErrorState extends SignUpStates {
  String em;
  SignUpErrorState(this.em);
}
