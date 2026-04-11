import 'package:animoo_app/core/resources/color_manager.dart';
import 'package:animoo_app/core/resources/const_value.dart';
import 'package:animoo_app/core/resources/font_size.dart';
import 'package:animoo_app/core/resources/spacing_value.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class CustomListRoles {
 static List customListRole() {
    return List.generate(ConstValue.roles.length, (index) {
      return Align(
        alignment: Alignment.topLeft,
        child: RichText(
          text: TextSpan(
            style: TextStyle(
              color: ColorManager.kgreen2,
              //decoration: TextDecoration.lineThrough,
            ),
            children: [
              WidgetSpan(
                child: Icon(
                  Icons.circle,
                  size: SpacingValue.h6,
                  color: index == 1 ? ColorManager.kred : ColorManager.kgreen2,
                ),
              ),

              TextSpan(
                text: ConstValue.roles[index],
                style: TextStyle(
                  color: index == 1 ? ColorManager.kred : ColorManager.kgreen2,

                  fontSize: FontSize.f9,
                  fontWeight: FontWeight.bold,
                  decoration: index == 1
                      ? TextDecoration.none
                      : TextDecoration.lineThrough,
                ),
              ),

              WidgetSpan(child: Gap(SpacingValue.h15)),
            ],
          ),
        ),
      );
    });
  }
}
