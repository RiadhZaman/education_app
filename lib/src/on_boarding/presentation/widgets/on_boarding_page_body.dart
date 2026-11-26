import 'package:education_app/core/extensions/context_extension.dart';
import 'package:education_app/core/res/colours.dart';
import 'package:education_app/core/res/fonts.dart';
import 'package:education_app/src/on_boarding/domain/entities/page_content.dart';
import 'package:education_app/src/on_boarding/presentation/cubit/on_boarding_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class OnBoardingPageBody extends StatelessWidget {
  const OnBoardingPageBody({required this.pageContent, super.key});

  final PageContent pageContent;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Image.asset(pageContent.image, height: context.heightRz * 0.4,),
        SizedBox(height: context.heightRz * 0.03,),
        Padding(
          padding: const EdgeInsets.all(20).copyWith(bottom: 0),
          child: Column(
            children: [
              Text(pageContent.title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontFamily: Fonts.workSans,
                  fontSize: 40,
                  fontWeight: FontWeight.w700
                ),
              ),

              SizedBox(height: context.heightRz * 0.02,),

              Text(pageContent.description,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.normal
                ),
              ),

              SizedBox(height: context.heightRz * 0.05,),

              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 17),
                  backgroundColor: Colours.primaryColor,
                  foregroundColor: Colors.white,
                ),
                onPressed: () async {
                  //Cash User
                  await context.read<OnBoardingCubit>().cacheFirstTimer();
                },
                child: const Text('Get Started',
                  style: TextStyle(
                    fontFamily: Fonts.workSans,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
