import 'package:sizer/sizer.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:rahhal/controllers/quiz_controller.dart';
import 'package:rahhal/core/routes/app_routes.dart';
import 'package:rahhal/core/theme/app_colors.dart';
import 'package:rahhal/core/theme/app_theme.dart';
import 'package:rahhal/models/quiz.dart';
import 'package:rahhal/widgets/circle_icon_button.dart';
import 'package:rahhal/widgets/progress_line.dart';

/// The quiz starts from the first question: whoever opens this page calls
/// `QuizController.restart()` first (Toolkit and "Retake").
class QuizView extends StatelessWidget {
  const QuizView({super.key});

  void _choose(BuildContext context, QuizOption option) {
    final quiz = context.read<QuizController>();
    quiz.choose(option);
    if (quiz.isDone) {
      Get.offNamed(AppRoutes.quizResult, id: AppRoutes.navId);
    }
  }

  @override
  Widget build(BuildContext context) {
    final quiz = context.watch<QuizController>();
    final question = quiz.current;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsetsDirectional.fromSTEB(6.2.w, 3.w, 6.2.w, 6.1.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleIconButton(
                    icon: quiz.step == 0 ? Icons.close_rounded : Icons.arrow_back_rounded,
                    tooltip: quiz.step == 0 ? 'Close' : 'Previous question',
                    onTap: () {
                      if (quiz.step == 0) {
                        Get.back(id: AppRoutes.navId);
                      } else {
                        quiz.back();
                      }
                    },
                  ),
                  SizedBox(width: 4.1.w),
                  Expanded(
                    child: ProgressLine(value: (quiz.step + 1) / quiz.total, color: AppColors.terracotta),
                  ),
                  SizedBox(width: 4.1.w),
                  Text('${(quiz.step + 1).clamp(1, quiz.total).toInt()}/${quiz.total}', style: context.caption),
                ],
              ),
              SizedBox(height: 9.3.w),
              if (question != null) ...[
                Text(question.text, style: context.h1),
                SizedBox(height: 7.1.w),
                Expanded(
                  child: ListView(
                    physics: const BouncingScrollPhysics(),
                    children: [
                      for (final o in question.options)
                        GestureDetector(
                          onTap: () => _choose(context, o),
                          child: Container(
                            margin: EdgeInsetsDirectional.only(bottom: 3.w),
                            padding: EdgeInsets.all(4.6.w),
                            decoration: BoxDecoration(
                              color: context.cardSurface,
                              borderRadius: BorderRadius.circular(5.6.w),
                              border: Border.all(color: context.hairline),
                            ),
                            child: Row(
                              children: [
                                Container(
                                  width: 11.3.w,
                                  height: 11.3.w,
                                  decoration: BoxDecoration(
                                    color: AppColors.terracotta.withValues(alpha: 0.14),
                                    borderRadius: BorderRadius.circular(3.6.w),
                                  ),
                                  child: Icon(o.icon, color: AppColors.terracotta),
                                ),
                                SizedBox(width: 4.1.w),
                                Expanded(child: Text(o.label, style: context.title)),
                                Icon(Icons.chevron_right_rounded, color: context.textMuted),
                              ],
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
