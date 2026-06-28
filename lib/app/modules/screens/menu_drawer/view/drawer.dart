import '../../../../../exports.dart';
import '../../../../values/list_values.dart';

class MyDrawer extends StatelessWidget {
  const MyDrawer({
    Key? key,
  }) : super(key: key);

  // Function to fetch user data from Firestore
  Future<Map<String, dynamic>?> getUserData(String userId) async {
    try {
      // Fetch user document from Firestore using userId
      DocumentSnapshot userDoc = await FirebaseFirestore.instance
          .collection('users')
          .doc(userId)
          .get();

      if (userDoc.exists) {
        return userDoc.data() as Map<String, dynamic>;
      } else {
        return null;
      }
    } catch (e) {
      print('Error fetching user data: $e');
      return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    var controller = Get.put(HomeController());
    return Drawer(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 35),
        child: FutureBuilder<Map<String, dynamic>?>(
          future: getUserData(controller.user!.uid),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }

            if (snapshot.hasError) {
              return const Center(child: Text('Error fetching data'));
            }

            if (!snapshot.hasData || snapshot.data == null) {
              return Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Center(child: Text('User data not found')),
                  gap(height: 50),
                  ElevatedButton(
                      onPressed: () async {
                        try {
                          await FirebaseAuth.instance.signOut();
                          // Navigate back to login or welcome screen after sign out
                          Get.offAllNamed(AppRoutes.loginScreen);
                          LocalStorage().deleteAllData();
                        } catch (e) {
                          print('Error signing out: $e');
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Sign out failed')),
                          );
                        }
                      },
                      child: const Text("log out "))
                ],
              );
            }

            // Extract user data from the snapshot
            Map<String, dynamic> userData = snapshot.data!;
            String userName = userData['name'] ?? 'Unknown User';
            String email = userData['email'] ?? 'Email Pending';

            return Column(
              children: [
                Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(100),
                      child: Container(
                        height: 50,
                        width: 50,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(100),
                            color: AppColors.fadeColor,
                            image: const DecorationImage(
                                image:
                                    AssetImage(personBg))),
                        child: controller.imageLoading == true
                            ? const CircularProgressIndicator()
                            : userData["profile_url"] != null
                                ? NetworkImageWidget(
                                    imageUrl: userData["profile_url"] ?? "")
                                : Center(
                                    child: Text(
                                      "Add +",
                                      style: w_400.copyWith(fontSize: 20),
                                    ),
                                  ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          userName,
                          style: const TextStyle(
                              color: Colors.blue,
                              fontSize: 16,
                              fontWeight: FontWeight.bold),
                        ),
                        SizedBox(
                            width: MediaQuery.of(context).size.width * .4,
                            child: Text(
                              email,
                              style: const TextStyle(),
                              overflow: TextOverflow.ellipsis,
                            )), // You can add more fields like email
                      ],
                    ),
                  ],
                ),
                const Divider(
                  height: 25,
                  color: Colors.black,
                  thickness: .5,
                ),
                ListView.separated(
                    physics: const NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemBuilder: (context, index) {

                      return GestureDetector(
                        onTap: () {
                          Get.toNamed(AppRoutes.blockLeadPage);
                        },
                        child: Container(
                          alignment: Alignment.centerLeft,
                          height: 38,
                          color: Colors.transparent,
                          child: Text(
                            "${drawerList[index]}",
                            style: const TextStyle(fontSize: 16),
                          ),
                        ),
                      );
                    },
                    separatorBuilder: (context, index) {
                      return const Divider(
                        height: 0,
                      );
                    },
                    itemCount: 7),
                const SizedBox(
                  height: 30,
                ),
                ElevatedButton(
                    onPressed: () async {
                      try {
                        await FirebaseAuth.instance.signOut();
                        // Navigate back to login or welcome screen after sign out
                        Get.offAllNamed(AppRoutes.loginScreen);
                        LocalStorage().deleteAllData();
                      } catch (e) {
                        print('Error signing out: $e');
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Sign out failed')),
                        );
                      }
                    },
                    child: const Text("log out "))
              ],
            );
          },
        ),
      ),
    );
  }
}
