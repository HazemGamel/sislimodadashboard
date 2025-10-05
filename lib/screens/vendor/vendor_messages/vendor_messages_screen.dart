import 'dart:math';

import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sislimoda_admin_dashboard/components/app_bar.dart';
import 'package:sislimoda_admin_dashboard/components/chat_item.dart';
import 'package:sislimoda_admin_dashboard/components/custom_network_image.dart';
import 'package:sislimoda_admin_dashboard/components/generic_bind.dart';
import 'package:sislimoda_admin_dashboard/components/screen.dart';
import 'package:sislimoda_admin_dashboard/cubits/chat_cubit/chat_cubit.dart';
import 'package:sislimoda_admin_dashboard/cubits/user_cubit/user_cubit.dart';
import 'package:sislimoda_admin_dashboard/models/chat/chat_model.dart';
import 'package:sislimoda_admin_dashboard/screens/chat/widgets/message_item.dart';
import 'package:sislimoda_admin_dashboard/screens/vendor/vendor_messages/vendor_chat_data.dart';
import 'package:sislimoda_admin_dashboard/services/app_services.dart';
import 'package:sislimoda_admin_dashboard/utility/app_colors.dart';
import 'package:sislimoda_admin_dashboard/utility/app_fonts.dart';
import 'package:sislimoda_admin_dashboard/utility/app_setting.dart';

@RoutePage()
class VendorMessagesScreen extends StatefulWidget {
  const VendorMessagesScreen({super.key});

  @override
  State<VendorMessagesScreen> createState() => _VendorMessagesScreenState();
}

class _VendorMessagesScreenState extends State<VendorMessagesScreen>
    with VendorChatData {
  @override
  void initState() {
    // TODO: implement initState
    getMessages();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarCustom(
        ctx: context,
      ),
      body: Container(
        padding: EdgeInsets.only(left: 34, right: 34),
        width: double.infinity,
        height: 1.sh,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 16.h,
            ),
            Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      isArabic
                          ? 'إدارة الدعم الفني'
                          : "Customer support management",
                      style: AppFonts.apptextStyle.copyWith(
                          color: AppColors.black,
                          fontWeight: FontWeight.w700,
                          fontSize: 22),
                    ),
                    SizedBox(
                      height: 8.h,
                    ),
                    SizedBox(
                      width: .4.sw,
                      child: Text(
                        isArabic
                            ? 'يمكنك إدارة الدعم الفني'
                            : "You can manage all chats",
                        style: AppFonts.apptextStyle.copyWith(
                            color: AppColors.black,
                            fontWeight: FontWeight.w400,
                            fontSize: 16),
                      ),
                    )
                  ],
                ),
                Spacer(),
              ],
            ),
            SizedBox(
              height: 25.h,
            ),
            Expanded(
                child: Screen(
              loadingCubit: loading,
              child: Container(
                decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15)),
                child: Row(
                  children: [
                    Expanded(
                        flex: 2,
                        child: GenericBuilder(
                            genericCubit: messagesCubit,
                            builder: (chat) {
                              return Container(
                                padding: EdgeInsets.all(20),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Container(
                                          clipBehavior: Clip.antiAlias,
                                          decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(250)),
                                          child: CustomNetworkImage(
                                              link: '', height: 60, width: 60),
                                        ),
                                        SizedBox(
                                          width: 20,
                                        ),
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              'Admin Sislimoda',
                                              style: AppFonts.apptextStyle
                                                  .copyWith(
                                                      color: Colors.black,
                                                      fontSize: 17,
                                                      fontWeight:
                                                          FontWeight.w700),
                                            ),
                                            SizedBox(
                                              height: 10,
                                            ),
                                          ],
                                        )
                                      ],
                                    ),
                                    SizedBox(height: 10),
                                    Divider(
                                      thickness: 1,
                                    ),
                                    Expanded(
                                      child: ListView.builder(
                                        itemCount: chat.length,
                                        reverse: true,
                                        itemBuilder: (context, index) {
                                          return MessageItem(
                                              message: chat[index] ??
                                                  ChatModelUserMessages());
                                        },
                                      ),
                                    ),
                                    Row(
                                      children: [
                                        SizedBox(
                                          width: 10,
                                        ),
                                        InkWell(
                                          onTap: () async {
                                            sendMessage();
                                          },
                                          child: CircleAvatar(
                                            radius: 27,
                                            child: Center(
                                                child: Transform.rotate(
                                              angle: pi,
                                              child: Icon(
                                                Icons.send,
                                                color: Colors.red,
                                              ),
                                            )),
                                            backgroundColor: Colors.white,
                                          ),
                                        ),
                                        SizedBox(
                                          width: 0,
                                        ),
                                        Expanded(
                                          child: SizedBox(
                                            height: 40,
                                            child: TextFormField(
                                              controller: messageController,
                                              onFieldSubmitted:
                                                  (message) async {
                                                sendMessage();
                                              },
                                              style: TextStyle(
                                                  color: Colors.black,
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.w600),
                                              decoration: InputDecoration(
                                                  contentPadding:
                                                      EdgeInsets.only(
                                                          left: 10, right: 10),
                                                  fillColor: Colors.white,
                                                  filled: true,
                                                  border: OutlineInputBorder(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              15))),
                                            ),
                                          ),
                                        ),

                                        // SizedBox(
                                        //   width: 30,
                                        // ),
                                      ],
                                    ),
                                  ],
                                ),
                              );
                            })),

                    // Expanded(child: child),
                  ],
                ),
              ),
            )),
          ],
        ),
      ),
    );
  }
}
