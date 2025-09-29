
import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter/Material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:venture_edu_pro/app_manager/utils/constant.dart';

import '../core/value/dimension.dart';
import 'common/my_text_theme.dart';




class ProgressDialogue{


  show( {
    String ?loadingText,
  }) async{

    showProgressDialogue(loadingText);
  }



  hide() async{
    Get.back();
  }


}

showProgressDialogue(loadingText,) async{
  return   Get.dialog(PopScope(
      canPop: true,

      child:  Container(
        color: Colors.black45,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Padding(
              padding: AppPaddings.all(8),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  // Card(
                  //   shape: const CircleBorder(),
                  //   elevation: 10,
                  //   color: Colors.white,
                  //   child: SizedBox(
                  //     width: 40.h,
                  //     height: 40.h,
                  //   ),
                  // ),
                  Lottie.asset(
                    Constant.loading,
                    height:  60.h,
                  ),
                  // CircularProgressIndicator()
                ],
              ),
            ),


            DefaultTextStyle(
              style:  MyTextTheme.largeWCB,
              child: AnimatedTextKit(
                  isRepeatingAnimation: true,

                  animatedTexts: [
                    WavyAnimatedText('Loading...'),
                  ]
              ),
            ),


          ],
        ),
      )
  ));
}


