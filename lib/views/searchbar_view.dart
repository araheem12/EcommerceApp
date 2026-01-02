import 'package:flutter/material.dart';

class SearchBarMenuView extends StatefulWidget {
  const SearchBarMenuView({super.key});

  @override
  State<SearchBarMenuView> createState() => _SearchBarMenuViewState();
}

class _SearchBarMenuViewState extends State<SearchBarMenuView> {
  TextEditingController textController = TextEditingController();
  bool isMicOn = false;

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        //borderRadius: BorderRadius.circular(12.0),
        boxShadow: [
          BoxShadow(
            offset: Offset(0, 2),
            blurRadius: 9.0,
            spreadRadius: 0.0,     
            color: Colors.black.withValues(alpha: 0.04  ),
            ),
        ]
      ),
      child: TextFormField(
        controller: textController,
        textAlignVertical: TextAlignVertical.center,
        decoration: InputDecoration(
          isCollapsed: true,
          filled: true,
          fillColor: Color.fromARGB(255, 255, 255, 255),
          hintText: 'Search Any Product',
          hintStyle: TextStyle(
            
            color: Color(0XFFBBBBBB),
            fontSize: 14,
            height: 20/14,
            fontWeight: FontWeight.w400,
          ),
          prefixIcon: Padding(
            padding: const EdgeInsets.only(left: 16.0),
            child: Icon(Icons.search, size: 24.0, color: Color(0XFFBBBBBB)),
          ),
          suffixIcon: Padding(
            // Adjust the padding as needed. For example, to add padding only to the right side:
            padding: const EdgeInsetsDirectional.only(end: 12.0),
            child: IconButton(
              icon: Icon(
                isMicOn ? Icons.mic : Icons.mic_off,
                color: isMicOn ? Color(0XFFBBBBBB) : Color(0XFFBBBBBB),
              ),
              onPressed: () {
                setState(() {
                  isMicOn = !isMicOn;
                });
              },
            ),
          ),
          border: InputBorder.none,
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(6.0),
            borderSide: BorderSide(color: Colors.transparent),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(6.0),
            borderSide: BorderSide(color: Colors.transparent),
          ),
        ),
      ),
    );
  }
}
