import 'package:flutter/material.dart';

import '../../constants/app_colors.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final TextEditingController searchController = TextEditingController();

  String selectedCategory = 'All';

  final List<Map<String, String>> providers = [
    {
      'name': 'Ramesh Karki',
      'service': 'Plumbing Specialist',
      'rating': '4.8',
      'location': 'Kathmandu',
    },
    {
      'name': 'Suman Rai',
      'service': 'Home Maintenance',
      'rating': '4.6',
      'location': 'Dharan, Sunsari',
    },
    {
      'name': 'Nisha Sharma',
      'service': 'Electrical Technician',
      'rating': '4.9',
      'location': 'Kathmandu',
    },
  ];

  final List<String> categories = [
    'All',
    'Plumbing',
    'Electrical',
    'Cleaning',
    'Repairs',
  ];

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final filteredProviders = providers.where((provider) {
      final query = searchController.text.toLowerCase();

      final matchesSearch =
          provider['name']!.toLowerCase().contains(query) ||
          provider['service']!.toLowerCase().contains(query);

      final matchesCategory =
          selectedCategory == 'All' ||
          provider['service']!.toLowerCase().contains(
            selectedCategory.toLowerCase(),
          );

      return matchesSearch && matchesCategory;
    }).toList();

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text(
          'Find a Service',
          style: TextStyle(color: AppColors.text, fontWeight: FontWeight.bold),
        ),
        backgroundColor: AppColors.background,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: searchController,
              onChanged: (value) => setState(() {}),
              decoration: InputDecoration(
                hintText: 'What service do you need?',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: AppColors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),

            const SizedBox(height: 22),

            const Text(
              'Popular Categories',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: AppColors.text,
              ),
            ),

            const SizedBox(height: 12),

            SizedBox(
              height: 38,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: categories.length,
                separatorBuilder: (_, index) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final category = categories[index];
                  final isSelected = selectedCategory == category;

                  return ChoiceChip(
                    label: Text(category),
                    selected: isSelected,
                    onSelected: (_) {
                      setState(() {
                        selectedCategory = category;
                      });
                    },
                    selectedColor: AppColors.primary,
                    backgroundColor: AppColors.lightGreen,
                    labelStyle: TextStyle(
                      color: isSelected ? AppColors.white : AppColors.primary,
                      fontSize: 11,
                    ),
                    showCheckmark: false,
                  );
                },
              ),
            ),

            const SizedBox(height: 22),

            Text(
              '${filteredProviders.length} Providers Near You',
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.bold,
                color: AppColors.text,
              ),
            ),

            const SizedBox(height: 12),

            Expanded(
              child: filteredProviders.isEmpty
                  ? const Center(
                      child: Text(
                        'No providers found.',
                        style: TextStyle(color: AppColors.grey),
                      ),
                    )
                  : ListView.builder(
                      itemCount: filteredProviders.length,
                      itemBuilder: (context, index) {
                        final provider = filteredProviders[index];

                        return Container(
                          margin: const EdgeInsets.only(bottom: 12),
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: AppColors.white,
                            borderRadius: BorderRadius.circular(13),
                            border: Border.all(color: AppColors.border),
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: 50,
                                height: 50,
                                decoration: BoxDecoration(
                                  color: AppColors.lightGreen,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: const Icon(
                                  Icons.person,
                                  color: AppColors.primary,
                                  size: 28,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      provider['name']!,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 14,
                                        color: AppColors.text,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      provider['service']!,
                                      style: const TextStyle(
                                        color: AppColors.grey,
                                        fontSize: 11,
                                      ),
                                    ),
                                    const SizedBox(height: 5),
                                    Row(
                                      children: [
                                        const Icon(
                                          Icons.star,
                                          size: 14,
                                          color: Colors.amber,
                                        ),
                                        Text(
                                          ' ${provider['rating']}',
                                          style: const TextStyle(fontSize: 11),
                                        ),
                                        const SizedBox(width: 10),
                                        const Icon(
                                          Icons.location_on_outlined,
                                          size: 13,
                                          color: AppColors.grey,
                                        ),
                                        Expanded(
                                          child: Text(
                                            provider['location']!,
                                            style: const TextStyle(
                                              fontSize: 10,
                                              color: AppColors.grey,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              const Icon(
                                Icons.arrow_forward_ios,
                                size: 14,
                                color: AppColors.grey,
                              ),
                            ],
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
}
