import 'package:flutter/material.dart';
import 'package:flutter_getx/data/response/status.dart';
import 'package:flutter_getx/view_models/controllers/home/home_controller.dart';
import 'package:get/get.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    homeController.userListApi();
  }

  final homeController = Get.put(HomeController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(() {
        switch (homeController.rxRequestStatus.value) {
          case Status.LOADING:
            return Center(child: CircularProgressIndicator());
          case Status.SUCCESS:
            return ListView.builder(
              itemCount: homeController.userList.value.data?.length,
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text(
                    homeController.userList.value.data![index].firstName ?? "",
                  ),
                  subtitle: Text(
                    homeController.userList.value.data![index].email ?? "",
                  ),
                  leading: CircleAvatar(
                    backgroundImage: NetworkImage(
                      homeController.userList.value.data![index].avatar ?? "",
                    ),
                  ),
                );
              },
            );
          case Status.ERROR:
            return Center(child: Text("Something went wrong"));
        }
      }),
    );
  }
}
