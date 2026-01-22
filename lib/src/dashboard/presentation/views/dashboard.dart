import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:learnify_project03/core/common/app/providers/user_provider.dart';
import 'package:learnify_project03/core/res/colours.dart';
import 'package:learnify_project03/src/auth/data/models/user_model.dart';
import 'package:learnify_project03/src/dashboard/presentation/providers/dashboard_controller.dart';
import 'package:learnify_project03/src/dashboard/presentation/utils/dashboard_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:iconly/iconly.dart';
import 'package:provider/provider.dart';

class Dashboard extends StatefulWidget {
  const Dashboard({super.key});
  static const routeName = '/dashboard';

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  final GlobalKey<CurvedNavigationBarState> _navKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<LocalUserModel>(
      stream: DashboardUtils.userDataStream,
      builder: (_, snapshot) {
        if (snapshot.hasData && snapshot.data is LocalUserModel) {
          context.read<UserProvider>().user = snapshot.data;
        }
        return Consumer<DashboardController>(
          builder: (_, controller, __) {
            return Scaffold(
              extendBody: true, // Makes nav bar float above bottom
              body: IndexedStack(
                index: controller.currentIndex,
                children: controller.screens,
              ),
              bottomNavigationBar: CurvedNavigationBar(
                key: _navKey,
                index: controller.currentIndex,
                height: 60.0,
                backgroundColor: Colors.transparent,
                color: Color(0XFF1B3C66),
                buttonBackgroundColor: Colours.primaryColour,
                animationCurve: Curves.easeInOut,
                animationDuration: const Duration(milliseconds: 300),
                onTap: (index) {
                  controller.changeIndex(index);
                },
                items: <Widget>[
                  Icon(
                    controller.currentIndex == 0
                        ? IconlyBold.home
                        : IconlyLight.home,
                    color:
                        controller.currentIndex == 0
                            ? Colors.white
                            : Colours.primaryColour,
                  ),
                  Icon(
                    controller.currentIndex == 1
                        ? IconlyBold.document
                        : IconlyLight.document,
                    color:
                        controller.currentIndex == 1
                            ? Colors.white
                            : Colours.primaryColour,
                  ),
                  Icon(
                    controller.currentIndex == 2
                        ? IconlyBold.chart
                        : IconlyLight.chart,
                    color:
                        controller.currentIndex == 2
                            ? Colors.white
                            : Colours.primaryColour,
                  ),
                  Icon(
                    controller.currentIndex == 3
                        ? IconlyBold.chat
                        : IconlyLight.chat,
                    color:
                        controller.currentIndex == 3
                            ? Colors.white
                            : Colours.primaryColour,
                  ),
                  Icon(
                    controller.currentIndex == 4
                        ? IconlyBold.profile
                        : IconlyLight.profile,
                    color:
                        controller.currentIndex == 4
                            ? Colors.white
                            : Colours.primaryColour,
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}
