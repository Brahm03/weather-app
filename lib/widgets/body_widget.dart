import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class BodyWidget extends StatelessWidget {
  const BodyWidget({super.key, required this.data});
  final Map data;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: double.infinity,
      width: double.infinity,
      decoration: BoxDecoration(
          image: DecorationImage(
              fit: BoxFit.cover,
              image: NetworkImage(
                  'https://images.unsplash.com/photo-1775119223367-03c12e0cbf27?q=80&w=1287&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D'))),
      child: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(data['city']['name'] ?? 'No Location'),
            ClipRRect(
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
                child: AnimatedContainer(
                  duration: Duration(seconds: 1),
                  padding: EdgeInsets.all(10),
                  decoration: BoxDecoration(
                      color: Colors.grey.shade300.withAlpha(50),
                      borderRadius: BorderRadius.circular(20)),
                  child: ListView.builder(
                      physics: NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      itemCount: data['list'].length,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Row(
                            children: [
                              // EEEE, d MMM
                              Text((data['list'][index]['main']['temp'] - 273.15)
                                  .round()
                                  .toString()),
                              SizedBox(width: 20),
                              Text(DateFormat('EEEE, d MMM').format(
                                  DateTime.parse(data['list'][index]['dt_txt'])))
                            ],
                          ),
                        );
                      }),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
