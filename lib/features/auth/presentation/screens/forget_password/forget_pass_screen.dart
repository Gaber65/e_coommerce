import 'package:e_coommerce/features/auth/presentation/controller/forgetPass/forget_pass_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hugeicons/hugeicons.dart';

import '../../../../../core/di/injection_container.dart';
import '../../../../../shared/widgets/toast.dart';
import '../login_ui/login_screen.dart';

class ForgetPassScreen extends StatelessWidget {
  const ForgetPassScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<ForgetPassCubit>(),
      child: BlocConsumer<ForgetPassCubit, ForgetPassState>(
        listener: (context, state) {
          if (state is ForgetPassError) {
            errorToast(context, state.msg);
          } else if (state is VerifyError) {
            errorToast(context, state.msg);
          } else if (state is ResetPasswordError) {
            errorToast(context, state.msg);
          } else if (state is ForgetPassSuccess) {
            successToast(context, 'Check your email for reset password link');
          } else if (state is ResetPasswordSuccess) {
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (context) => LoginScreen()),
              (route) => false,
            );
          }
        },

        builder: (context, state) {
          var cubit = ForgetPassCubit.get(context);
          return Scaffold(
            appBar: AppBar(title: const Text('Forget Password')),
            body: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Form(
                key: cubit.formKey,
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    children: [
                      SvgPicture.asset(
                        'assets/images/forget_image.svg',
                        height: 400,
                      ),

                      Text(
                        cubit.isCodeSent
                            ? "Enter the code sent to your email and new password"
                            : 'Enter your email address and we will send you a link to reset your password.',
                      ),
                      SizedBox(height: 20),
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
                      if (cubit.isCodeSent) ...[
                        SizedBox(height: 10),
                        TextFormField(
                          controller: cubit.codeController,
                          keyboardType: TextInputType.emailAddress,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Code cannot be empty';
                            }
                            return null;
                          },
                          decoration: const InputDecoration(
                            prefixIcon: Icon(HugeIcons.strokeRoundedSmsCode),
                            labelText: "Code",
                          ),
                        ),
                        SizedBox(height: 10),
                        TextFormField(
                          controller: cubit.newPasswordController,
                          keyboardType: TextInputType.emailAddress,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return "new password cannot be empty";
                            }

                            return null;
                          },
                          decoration: const InputDecoration(
                            prefixIcon: Icon(
                              HugeIcons.strokeRoundedPasswordValidation,
                            ),
                            labelText: "New Password",
                          ),
                        ),
                      ],
                      SizedBox(height: 15),
                      SizedBox(
                        width: MediaQuery.sizeOf(context).width,
                        height: 44,
                        child: ElevatedButton(
                          onPressed:
                              cubit.isLoading
                                  ? null
                                  : () {
                                    if (cubit.formKey.currentState!
                                        .validate()) {
                                      cubit.isCodeSent
                                          ? cubit.verifyResetCode()
                                          : cubit.forgetPass();
                                    }
                                  },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.black,
                          ),
                          child:
                              cubit.isLoading
                                  ? const CircularProgressIndicator()
                                  : Text(
                                    cubit.isCodeSent
                                        ? 'Reset Password'
                                        : 'Send',
                                  ),
                        ),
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
