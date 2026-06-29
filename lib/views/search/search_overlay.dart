import 'dart:async';
import 'package:flutter/material.dart';
import 'package:project_uts/models/recipe_model.dart';
import 'package:project_uts/utils/app_text_styles.dart';
import 'package:project_uts/utils/app_colors.dart';
import 'package:project_uts/views/recipe/recipe_details.dart';

class SearchOverlay extends StatefulWidget {
  final List<Recipe> recipes;

  final bool isSavedPage;

  const SearchOverlay({
    super.key,
    required this.recipes,
    this.isSavedPage = false,
  });

  @override
  State<SearchOverlay> createState() => _SearchOverlayState();
}

class _SearchOverlayState extends State<SearchOverlay> {
  final TextEditingController controller = TextEditingController();
  List<Recipe> filtered = [];
  Timer? _debounce;

  @override
  void initState() {
    super.initState();
    filtered = widget.recipes;
  }

  Future<void> search(String query) async {
    await Future.delayed(const Duration(milliseconds: 200));

    final results = widget.recipes.where((r) {
      return r.title.toLowerCase().contains(query.toLowerCase());
    }).toList();

    setState(() {
      filtered = results;
    });
  }

  void onSearchChanged(String value) {
    if (_debounce?.isActive ?? false) _debounce!.cancel();

    _debounce = Timer(const Duration(milliseconds: 300), () {
      search(value);
    });
  }

  @override
  void dispose() {
    _debounce?.cancel();
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        height: 700,
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
        ),
        child: Column(
          children: [
            const SizedBox(height: 10),

            Container(
              width: 50,
              height: 5,
              decoration: BoxDecoration(
                color: Colors.grey,
                borderRadius: BorderRadius.circular(10),
              ),
            ),

            const SizedBox(height: 15),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                decoration: BoxDecoration(
                  color: const Color(0xFFF2F2F2),
                  borderRadius: BorderRadius.circular(30),
                ),
                child: TextField(
                  controller: controller,
                  onChanged: onSearchChanged,
                  autofocus: true,
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    hintText: "Search for recipes",
                    hintStyle: AppTextStyles.twenty.copyWith(
                      color: Colors.grey,
                    ),
                    contentPadding: const EdgeInsets.symmetric(vertical: 12),
                    prefixIcon: SizedBox(
                      width: 24,
                      height: 24,
                      child: Center(
                        child: Image.asset(
                          "assets/icons/search.png",
                          width: 24,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            Expanded(
              child: controller.text.isEmpty
                  ? const SizedBox()
                  : filtered.isEmpty
                  ? _buildEmptyState()
                  : ListView.separated(
                      itemCount: filtered.length,
                      separatorBuilder: (_, __) =>
                          Divider(height: 1, color: Colors.grey.shade300),
                      itemBuilder: (context, index) {
                        final recipe = filtered[index];

                        return InkWell(
                          onTap: () {
                            final ctx = context;

                            Navigator.pop(ctx);

                            Future.microtask(() {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) =>
                                      RecipeDetailPage(recipe: recipe),
                                ),
                              );
                            });
                          },
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 15,
                            ),
                            child: _highlightText(
                              recipe.title,
                              controller.text,
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _highlightText(String text, String query) {
    if (query.isEmpty) {
      return Text(
        text,
        style: AppTextStyles.seventeen.copyWith(fontWeight: FontWeight.w600),
      );
    }

    final lowerText = text.toLowerCase();
    final lowerQuery = query.toLowerCase();
    final startIndex = lowerText.indexOf(lowerQuery);

    if (startIndex == -1) {
      return Text(
        text,
        style: AppTextStyles.seventeen.copyWith(fontWeight: FontWeight.w600),
      );
    }

    final endIndex = startIndex + query.length;

    return RichText(
      text: TextSpan(
        children: [
          TextSpan(
            text: text.substring(0, startIndex),
            style: AppTextStyles.seventeen.copyWith(color: AppColors.black),
          ),
          TextSpan(
            text: text.substring(startIndex, endIndex),
            style: AppTextStyles.seventeen.copyWith(
              color: AppColors.black,
              fontWeight: FontWeight.bold,
            ),
          ),
          TextSpan(
            text: text.substring(endIndex),
            style: AppTextStyles.seventeen.copyWith(color: AppColors.black),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset("assets/icons/not_found.png", width: 60, height: 60),
          const SizedBox(height: 15),
          Text(
            widget.isSavedPage
                ? "You don't have that recipe saved"
                : "Sorry, we don’t have that\nrecipe yet",
            textAlign: TextAlign.center,
            style: AppTextStyles.twenty.copyWith(fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}
