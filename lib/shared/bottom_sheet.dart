import 'package:flutter/material.dart';

/// 🔹 Shows a Threads-style bottom sheet with options.
/// Call this function like: `showMoreOptions(context);`
void showMoreOptions(BuildContext context) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: const Color(0xFF1C1C1E), // iOS dark sheet color
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (context) {
      return SafeArea(
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // 🔹 Drag handle
              Container(
                margin: const EdgeInsets.symmetric(vertical: 10),
                height: 4,
                width: 40,
                decoration: BoxDecoration(
                  color: Colors.grey[600],
                  borderRadius: BorderRadius.circular(2),
                ),
              ),

              // ✅ Actions with gray background (first group)
              _optionItem(
                icon: Icons.translate,
                label: "See translation",
                context: context,
                onPressed: () {
                  Navigator.pop(context); // close bottom sheet
                },
              ),
              _optionItem(
                icon: Icons.bookmark_border,
                label: "Save",
                context: context,
                onPressed: () {
                  Navigator.pop(context); // close bottom sheet

                  // ✅ Show SnackBar
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: const Text("Post saved!"),
                      duration: const Duration(seconds: 3),
                      backgroundColor: Colors.grey[800],
                      behavior: SnackBarBehavior.floating,
                      action: SnackBarAction(
                        label: "Undo",
                        textColor: Colors.white,
                        onPressed: () {
                          // ✅ Undo action
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text("Save undone."),
                              duration: Duration(seconds: 2),
                            ),
                          );
                        },
                      ),
                    ),
                  );
                },
              ),
              _optionItem(
                icon: Icons.visibility_off_outlined,
                label: "Not interested",
                context: context,
                onPressed: () {
                  Navigator.pop(context);
                },
              ),
              _optionItem(
                icon: Icons.link,
                label: "Copy link",
                context: context,
                onPressed: () {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: const Text("Link copied!"),
                      duration: const Duration(seconds: 3),
                      backgroundColor: Colors.grey[800],
                      behavior: SnackBarBehavior.floating,
                      action: SnackBarAction(
                        label: "Undo",
                        textColor: Colors.white,
                        onPressed: () {
                          // ✅ Undo action
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text("Save undone."),
                              duration: Duration(seconds: 2),
                            ),
                          );
                        },
                      ),
                    ),
                  );
                },

              ),

              const Divider(color: Colors.grey, thickness: 0.4, height: 1),

              // ✅ Second group
              _optionItem(
                icon: Icons.volume_off_outlined,
                label: "Mute",
                context: context,
                onPressed: () {
                  Navigator.pop(context);
                },
              ),
              _optionItem(
                icon: Icons.person_off_outlined,
                label: "Restrict",
                context: context,
                onPressed: () {
                  Navigator.pop(context);
                },
              ),

              // ✅ Danger zone
              _optionItem(
                icon: Icons.block,
                label: "Block",
                context: context,
                isDanger: true,
                onPressed: () {
                  Navigator.pop(context);
                },
              ),
              _optionItem(
                icon: Icons.flag_outlined,
                label: "Report",
                context: context,
                isDanger: true,
                onPressed: () {
                  Navigator.pop(context);
                },
              ),

              const SizedBox(height: 10),
            ],
          ),
        ),
      );
    },
  );
}

/// 🔹 Reusable item widget
Widget _optionItem({
  required IconData icon,
  required String label,
  required BuildContext context,
  required VoidCallback onPressed,
  bool isDanger = false,
}) {
  return InkWell(
    onTap: onPressed, // ✅ fixed: now uses custom onPressed
    child: Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Row(
        children: [
          Icon(icon, color: isDanger ? Colors.red : Colors.white, size: 22),
          const SizedBox(width: 16),
          Text(
            label,
            style: TextStyle(
              color: isDanger ? Colors.red : Colors.white,
              fontSize: 16,
            ),
          ),
        ],
      ),
    ),
  );
}
