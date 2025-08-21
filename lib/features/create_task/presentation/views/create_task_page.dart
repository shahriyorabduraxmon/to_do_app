import 'package:flutter/material.dart';
import 'package:to_do_app/core/extension/size_extension.dart';
import 'package:to_do_app/features/common/widgets/custom_app_bar.dart';
import 'package:to_do_app/features/common/widgets/custom_button.dart';
import 'package:to_do_app/features/common/widgets/custom_text_field.dart';
import 'package:to_do_app/features/create_task/presentation/controller/create_task_controller.dart';

class CreateTaskPage extends StatelessWidget {
  CreateTaskPage({super.key});

  final CreateTaskController controller = CreateTaskController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: "Task yaratish",
      ),
      body: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          children: [
            CustomTextField(
              onChanged: (value){
                controller.buttonCheck();
              },
              controller: controller.titleCtr,
              label: "Nomi",
              hint: "Task nomini kiriting",
            ),
            16.verticalSpace,
            CustomTextField(
              onChanged: (value){
                controller.buttonCheck();
              },
              controller: controller.descriptionCtr,
              label: "Izoh",
              hint: "Task izohi",
              maxLines: 6,
              height: 96.h,
            ),
            Spacer()
          ],
        ),
      ),
      bottomNavigationBar: ValueListenableBuilder(
        valueListenable: controller.buttonCtr,
        builder: (context, button, _) {
          return CustomButton(
            onTap: (){
              controller.onSave(context);
            },
            isDisabled: button == -1,
            isLoading: button == 0,
            text: "Saqlash",
            margin: EdgeInsets.all(16.w),
          );
        }
      ),
    );
  }
}
