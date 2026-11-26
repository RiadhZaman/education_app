import 'package:education_app/core/common/views/loading_view_screen.dart';
import 'package:education_app/core/common/widgets/gradient_background.dart';
import 'package:education_app/core/res/colours.dart';
import 'package:education_app/core/res/media_resources.dart';
import 'package:education_app/src/on_boarding/domain/entities/page_content.dart';
import 'package:education_app/src/on_boarding/presentation/cubit/on_boarding_cubit.dart';
import 'package:education_app/src/on_boarding/presentation/widgets/on_boarding_page_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class OnBoardingScreen extends StatefulWidget {
  const OnBoardingScreen({super.key});

  static const routeName = '/';

  @override
  State<OnBoardingScreen> createState() => _OnBoardingScreenState();
}

class _OnBoardingScreenState extends State<OnBoardingScreen> {

  final PageController pageController = PageController();

  @override
  void initState() {
    super.initState();
    context.read<OnBoardingCubit>().checkIfUserIsFirstTimer();
  }

  @override
  Widget build(BuildContext context) {
    // context.read<OnBoardingCubit>();
      /* This line of code for connecting "OnBoardingCubit"
         with context and pass it's state on listener. This line actually already
         having behind "BlocListener". */
    // return BlocListener<OnBoardingCubit, OnBoardingState>(
    //     listener: (context, state) {
    //
    //       if( state is OnBoardingStatus ) {
    //         Navigator.pushReplacementNamed(context, routeName);
    //       }
    //     }
    // );
    return Scaffold(
      backgroundColor: Colors.white,
      body: GradientBackgroundRz(
        image: MediaResources.commonBackground,
        child: BlocConsumer<OnBoardingCubit, OnBoardingState> (
          listener: (context, state) async {
            if (state is OnBoardingStatus && !state.isFirstTimer) {
              await Navigator.pushReplacementNamed(context, '/');
            } else if (state is UserCached) {
              //TODO [User Cached Handler]: Push to the appropriate screen.
              await Navigator.pushReplacementNamed(context, '/');
            }

          },
        
          builder: (context, state) {
            if ( state is CheckingIfUserIsFirstTimer || state is CachingFirstTimer ) {
              return const LoadingViewScreen();
            }
            return Stack(
              children: [
                PageView(
                  controller: pageController,
                  children: const [
                    OnBoardingPageBody(pageContent: PageContent.first()),
                    OnBoardingPageBody(pageContent: PageContent.second()),
                    OnBoardingPageBody(pageContent: PageContent.third()),
                  ],
                ),

                Align(
                  alignment: const Alignment(0, 0.04),
                  child: SmoothPageIndicator(
                    controller: pageController,
                    count: 3,
                    effect: const WormEffect(
                      dotHeight: 10,
                      dotWidth: 10,
                      spacing: 40,
                      activeDotColor: Colours.primaryColor,
                      dotColor: Colors.white,
                    ),
                    onDotClicked: (index) async {
                      await pageController.animateToPage(
                        index,
                        duration: const Duration(milliseconds: 500),
                        curve: Curves.easeInOut,
                      );
                    },
                  ),
                ),
              ],
            );
          }
        ),
      ),
    );
  }
}
