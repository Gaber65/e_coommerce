import 'package:e_coommerce/features/auth/presentation/screens/login_ui/login_screen.dart';
import 'package:e_coommerce/shared/services/local_storage.dart';
import 'package:e_coommerce/shared/widgets/toast.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hugeicons/hugeicons.dart';

import '../../../../../core/di/injection_container.dart';
import '../../controller/Register/register_cubit.dart';
import '../forget_password/forget_pass_screen.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<RegisterCubit>(),
      child: BlocConsumer<RegisterCubit, RegisterState>(
        listener: (context, state) {
          if (state is RegisterError) {
            errorToast(context, state.msg);
          } else if (state is VerifyTokenError) {
            errorToast(context, state.msg);
            print(state.msg);

          } else if (state is RegisterSuccess) {
            print(state.userData.token);


            if (RegisterCubit.get(context).isRemember) {
              CacheHelper.saveData('token', state.userData.token);
              CacheHelper.saveData(
                'username',
                state.userData.userInfo.userName,
              );
              CacheHelper.saveData('email', state.userData.userInfo.email);
              print(state.userData.token);
            }

            successToast(context, state.userData.token);
          }
        },
        builder: (context, state) {
          var cubit = RegisterCubit.get(context);
          return Scaffold(
            body: SingleChildScrollView(
              physics: BouncingScrollPhysics(),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Form(
                  key: cubit.formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 60),
                      Text(
                        "Create your \nAccount",
                        style: Theme.of(context).textTheme.headlineLarge,
                      ),
                      SizedBox(height: 70),
                      TextFormField(
                        controller: cubit.nameController,
                        keyboardType: TextInputType.emailAddress,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "full name cannot be empty";
                          }

                          return null;
                        },
                        decoration: const InputDecoration(
                          prefixIcon: Icon(
                            HugeIcons.strokeRoundedUser,
                          ),
                          labelText: "Full name",
                        ),
                      ),
                      SizedBox(height: 15),

                      TextFormField(
                        controller: cubit.emailController,
                        keyboardType: TextInputType.emailAddress,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Email cannot be empty";
                          }
                          // regex بسيط لفحص صيغة الإيميل
                          final emailRegex = RegExp(r'^[^@]+@[^@]+\.[^@]+');
                          if (!emailRegex.hasMatch(value)) {
                            return "Enter a valid email";
                          }
                          return null;
                        },
                        decoration: const InputDecoration(
                          prefixIcon: Icon(
                            HugeIcons.strokeRoundedMailAccount02,
                          ),
                          labelText: "Email",
                        ),
                      ),
                      SizedBox(height: 15),

                      TextFormField(
                        controller: cubit.phoneController,
                        keyboardType: TextInputType.emailAddress,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "phone cannot be empty";
                          }

                          return null;
                        },
                        decoration: const InputDecoration(
                          prefixIcon: Icon(
                            HugeIcons.strokeRoundedCall,
                          ),
                          labelText: "Phone",
                        ),
                      ),
                      SizedBox(height: 15),



                      TextFormField(
                        controller: cubit.passwordController,
                        obscureText: cubit.isShow,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Password cannot be empty";
                          }
                          if (value.length < 6) {
                            return "Password must be at least 6 characters";
                          }
                          return null;
                        },

                        decoration: InputDecoration(
                          prefixIcon: Icon(
                            HugeIcons.strokeRoundedSquareLockPassword,
                          ),
                          suffixIcon: IconButton(
                            onPressed: () => cubit.toggleIcon(),
                            icon: Icon(
                              cubit.isShow
                                  ? HugeIcons.strokeRoundedViewOff
                                  : HugeIcons.strokeRoundedView,
                              color: Colors.grey,
                            ),
                          ),

                          labelText: "Password",
                        ),
                      ),
                      SizedBox(height: 15),

                      TextFormField(
                        controller: cubit.rePasswordController,
                        obscureText: cubit.isShow,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Re Password cannot be empty";
                          }
                          if (value.length < 6) {
                            return "Password must be at least 6 characters";
                          }
                          if (value != cubit.passwordController.text) {
                            return "Passwords do not match";
                          }
                          return null;
                        },

                        decoration: InputDecoration(
                          prefixIcon: Icon(
                            HugeIcons.strokeRoundedSquareLockPassword,
                          ),
                          suffixIcon: IconButton(
                            onPressed: () => cubit.toggleIcon(),
                            icon: Icon(
                              cubit.isShow
                                  ? HugeIcons.strokeRoundedViewOff
                                  : HugeIcons.strokeRoundedView,
                              color: Colors.grey,
                            ),
                          ),

                          labelText: "Re Password",
                        ),
                      ),

                      SizedBox(height: 15),
                      Row(
                        children: [
                          Checkbox(
                            value: cubit.isRemember,
                            onChanged: (value) => cubit.rememberMe(),
                            shape: CircleBorder(),
                          ),
                          SizedBox(width: 5),
                          Text(
                            "Remember me",
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                        ],
                      ),
                      SizedBox(height: 15),

                      SizedBox(
                        width: MediaQuery.sizeOf(context).width,
                        height: 44,
                        child: ElevatedButton(
                          onPressed: cubit.isLoading ? null : () {
                            if (cubit.formKey.currentState!.validate()) {
                              cubit.register();
                            }
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.black,
                          ),
                          child:  cubit.isLoading ? CircularProgressIndicator() :Text('Register'),
                        ),
                      ),

                      SizedBox(height: 15),

                      Row(
                        children: [
                          Expanded(
                            child: Container(height: 1, color: Colors.grey),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Text(
                              "OR",
                              style: Theme.of(context).textTheme.bodyLarge,
                            ),
                          ),
                          Expanded(
                            child: Container(height: 1, color: Colors.grey),
                          ),
                        ],
                      ),
                      SizedBox(height: 20),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Already have an account ? ",
                            style: TextStyle(color: Colors.grey),
                          ),
                          TextButton(
                            style: TextButton.styleFrom(
                              padding: EdgeInsets.all(0),
                            ),
                            onPressed: () {
                              Navigator.push(
                                context,
                                PageRouteBuilder(
                                  pageBuilder: (context, animation, secondaryAnimation) {
                                    return const LoginScreen();
                                  },
                                  transitionsBuilder: (context, animation, secondaryAnimation, child) {
                                    const begin = Offset(1.0, 0.0);
                                    const end = Offset.zero;
                                    const curve = Curves.ease;

                                    var tween = Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
                                    var offsetAnimation = animation.drive(tween);

                                    return SlideTransition(
                                      position: offsetAnimation,
                                      child: child,
                                    );
                                  },
                                  transitionDuration: const Duration(milliseconds: 400),
                                ),
                              );

                            },
                            child: Text(
                              "Sign in",
                              style: TextStyle(color: Colors.black),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
