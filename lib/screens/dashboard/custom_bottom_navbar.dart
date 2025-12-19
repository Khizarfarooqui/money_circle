import 'package:financial_familia/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../generated/assets.dart';
import '../../utils/constants.dart';

class BottomCustomNavBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> selectedIndex;

  const BottomCustomNavBar({Key? key, required this.currentIndex, required this.selectedIndex,}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      elevation: 0,
      iconSize: 20,
      landscapeLayout: BottomNavigationBarLandscapeLayout.spread,
      type: BottomNavigationBarType.fixed,
      onTap: (index) {
        if (index != 2) {
          selectedIndex(index);
        }
      },
      selectedItemColor: AppColors.primary,
      unselectedItemColor: AppColors.lightSurfaceGray,
      selectedLabelStyle: TextStyle(
        color:AppColors.primary,
        fontFamily: fontFamily,
        fontSize: 11.sp,
        fontWeight: FontWeight.w400,
      ),
      unselectedLabelStyle: TextStyle(
        color: AppColors.lightSurfaceBlue,
        fontFamily: fontFamily,
        fontSize: 11.sp,
        fontWeight: FontWeight.w400,
      ),
      backgroundColor: AppColors.lightSurfaceBlue,
      currentIndex: currentIndex,
      showSelectedLabels: true,
      showUnselectedLabels: true,
      items:  [
        BottomNavigationBarItem(
          label: 'Settings',
          icon: Padding(
            padding: const EdgeInsets.symmetric(vertical: 4.0),
            child: SvgPicture.asset(currentIndex == 0 ? Assets.svgSettings : Assets.svgSettings,
              width: 25.0, height: 25.0,
              color: currentIndex == 0 ? AppColors.primary : Colors.grey ,
            ),
          ),
        ),
        BottomNavigationBarItem(
          label: 'Home',
          icon: Padding(
            padding: const EdgeInsets.symmetric(vertical: 4.0),
            child: SvgPicture.asset(currentIndex == 1 ? Assets.svgHome : Assets.svgHome,
              width: 25.0, height: 25.0,
              color: currentIndex == 1 ? AppColors.primary : Colors.grey ,
            ),
          ),
        ),
        BottomNavigationBarItem(
          label: 'Create circle',
          icon: Padding(
            padding: const EdgeInsets.symmetric(vertical: 4.0),
            child: SvgPicture.asset(currentIndex == 2 ? Assets.svgIconPlus : Assets.svgIconPlus, width: 25.0, height: 25.0,
            ),
          ),
        ),
        BottomNavigationBarItem(
          label: 'Messages',
          icon: Padding(
            padding: const EdgeInsets.symmetric(vertical: 4.0),
            child: SvgPicture.asset(currentIndex == 3 ? Assets.svgMsg : Assets.svgMsg,
              width: 25.0, height: 25.0,
              color: currentIndex == 3 ? AppColors.primary : Colors.grey ,
            ),
          ),
        ),
        BottomNavigationBarItem(
          // activeIcon: SvgPicture.asset(AssetsAnnotations.kProfileNavIcon, width: 25.0, height: 25.0,),
          label: 'Profile',
          icon: Padding(
            padding: const EdgeInsets.symmetric(vertical: 4.0),
            child: SvgPicture.asset(currentIndex == 4 ? Assets.svgUser : Assets.svgUser,
              width: 25.0, height: 25.0,
              color: currentIndex == 4 ? AppColors.primary : Colors.grey ,
            ),
          ),
        ),

      ],
    );
  }
}
