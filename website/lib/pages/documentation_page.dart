import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import '../utils/widget_data.dart';

class DocumentationPage extends StatefulWidget {
  final VoidCallback onBack;

  const DocumentationPage({super.key, required this.onBack});

  @override
  State<DocumentationPage> createState() => _DocumentationPageState();
}

class _DocumentationPageState extends State<DocumentationPage> {
  String _selectedComponent = 'AnimatedButton';
  String _searchQuery = '';
  final TextEditingController _searchController = TextEditingController();

  List<MapEntry<String, List<String>>> get filteredCategories {
    if (_searchQuery.isEmpty) {
      return WidgetData.categories.entries.toList();
    }

    final filtered = <String, List<String>>{};
    for (final category in WidgetData.categories.entries) {
      final matchingComponents = category.value
          .where((component) =>
              component.toLowerCase().contains(_searchQuery.toLowerCase()))
          .toList();

      if (matchingComponents.isNotEmpty) {
        filtered[category.key] = matchingComponents;
      }
    }
    return filtered.entries.toList();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0A0A),
      body: ScrollConfiguration(
        behavior: const SmoothScrollBehavior(),
        child: Row(
        children: [
          // Sidebar
          Container(
            width: 300,
            decoration: const BoxDecoration(
              color: Color(0xFF0F0F0F),
              border: Border(
                right: BorderSide(color: Color(0xFF1A1A1A)),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: const BoxDecoration(
                    border: Border(
                      bottom: BorderSide(color: Color(0xFF1A1A1A)),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          IconButton(
                            onPressed: widget.onBack,
                            icon: const Icon(Icons.arrow_back, color: Colors.white70),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            'Flutter UI Bits',
                            style: GoogleFonts.inter(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Padding(
                        padding: const EdgeInsets.only(left: 48),
                        child: Text(
                          '${WidgetData.categories.values.fold(0, (sum, list) => sum + list.length)} Components',
                          style: GoogleFonts.inter(
                            color: Colors.white60,
                            fontSize: 13,
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      // Search
                      TextField(
                        controller: _searchController,
                        style: GoogleFonts.inter(color: Colors.white),
                        decoration: InputDecoration(
                          hintText: 'Search components...',
                          hintStyle: GoogleFonts.inter(color: Colors.white.withValues(alpha: 0.4)),
                          prefixIcon: Icon(Icons.search, size: 20, color: Colors.white.withValues(alpha: 0.4)),
                          filled: true,
                          fillColor: const Color(0xFF1A1A1A),
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 12,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide: const BorderSide(color: Color(0xFF2A2A2A)),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide: const BorderSide(color: Color(0xFF2A2A2A)),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide: const BorderSide(color: Color(0xFF6366F1)),
                          ),
                        ),
                        onChanged: (value) {
                          setState(() => _searchQuery = value);
                        },
                      ),
                    ],
                  ),
                ),
                // Categories List
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.all(16),
                    children: filteredCategories.map((category) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(left: 12, top: 16, bottom: 8),
                            child: Text(
                              category.key.toUpperCase(),
                              style: GoogleFonts.inter(
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                                color: Colors.white.withValues(alpha: 0.5),
                                letterSpacing: 0.8,
                              ),
                            ),
                          ),
                          ...category.value.map((component) {
                            final isSelected = _selectedComponent == component;
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 4),
                              child: Row(
                                children: [
                                  // Vertical line with animated indicator
                                  SizedBox(
                                    width: 20,
                                    child: Center(
                                      child: Container(
                                        width: 2,
                                        height: 32,
                                        color: Colors.white.withValues(alpha: 0.1),
                                        child: AnimatedAlign(
                                          duration: const Duration(milliseconds: 300),
                                          curve: Curves.easeInOut,
                                          alignment: Alignment.center,
                                          child: AnimatedContainer(
                                            duration: const Duration(milliseconds: 300),
                                            curve: Curves.easeInOut,
                                            width: isSelected ? 6 : 0,
                                            height: isSelected ? 20 : 0,
                                            decoration: BoxDecoration(
                                              color: Colors.white,
                                              borderRadius: BorderRadius.circular(3),
                                              boxShadow: isSelected
                                                  ? [
                                                      const BoxShadow(
                                                        color: Colors.white38,
                                                        blurRadius: 8,
                                                        spreadRadius: 1,
                                                      ),
                                                    ]
                                                  : null,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  // Component item with animations
                                  Expanded(
                                    child: MouseRegion(
                                      cursor: SystemMouseCursors.click,
                                      child: GestureDetector(
                                        onTap: () => setState(() => _selectedComponent = component),
                                        child: TweenAnimationBuilder<double>(
                                          tween: Tween(begin: 0.0, end: isSelected ? 1.0 : 0.0),
                                          duration: const Duration(milliseconds: 300),
                                          curve: Curves.easeInOut,
                                          builder: (context, value, child) {
                                            return Transform.scale(
                                              scale: 1.0 + (value * 0.02),
                                              child: AnimatedContainer(
                                                duration: const Duration(milliseconds: 300),
                                                curve: Curves.easeInOut,
                                                padding: const EdgeInsets.symmetric(
                                                  horizontal: 16,
                                                  vertical: 8,
                                                ),
                                                decoration: BoxDecoration(
                                                  color: Color.lerp(
                                                    Colors.transparent,
                                                    Colors.white,
                                                    value,
                                                  ),
                                                  borderRadius: BorderRadius.circular(20),
                                                  boxShadow: value > 0
                                                      ? [
                                                          BoxShadow(
                                                            color: Colors.white.withValues(alpha: 0.1 * value),
                                                            blurRadius: 10 * value,
                                                            spreadRadius: 2 * value,
                                                          ),
                                                        ]
                                                      : null,
                                                ),
                                                child: AnimatedDefaultTextStyle(
                                                  duration: const Duration(milliseconds: 300),
                                                  curve: Curves.easeInOut,
                                                  style: GoogleFonts.inter(
                                                    color: Color.lerp(
                                                      Colors.white70,
                                                      Colors.black,
                                                      value,
                                                    ),
                                                    fontWeight: FontWeight.lerp(
                                                      FontWeight.w400,
                                                      FontWeight.w600,
                                                      value,
                                                    ),
                                                    fontSize: 14,
                                                  ),
                                                  child: Text(component),
                                                ),
                                              ),
                                            );
                                          },
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            );
                          }),
                        ],
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),
          ),
          // Main Content
          Expanded(
            child: ComponentDetailView(componentName: _selectedComponent),
          ),
        ],
        ),
      ),
    );
  }
}

// Smooth scroll behavior for web
class SmoothScrollBehavior extends ScrollBehavior {
  const SmoothScrollBehavior();

  @override
  ScrollPhysics getScrollPhysics(BuildContext context) {
    return const BouncingScrollPhysics();
  }
}

class ComponentDetailView extends StatelessWidget {
  final String componentName;

  const ComponentDetailView({super.key, required this.componentName});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFF0A0A0A),
      child: ListView(
        padding: const EdgeInsets.all(48),
        children: [
          // Component Name
          Text(
            componentName,
            style: GoogleFonts.inter(
              fontSize: 40,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 12),
          // Description
          Text(
            WidgetData.getDescription(componentName),
            style: GoogleFonts.inter(
              fontSize: 16,
              color: Colors.white60,
              height: 1.6,
            ),
          ),
          const SizedBox(height: 48),
          // Preview & Code Section Side by Side
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Preview in Mobile Card
              Expanded(
                flex: 2,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Preview',
                      style: GoogleFonts.inter(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 16),
                    // Mobile Device Frame
                    Center(
                      child: Container(
                        width: 380,
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: const Color(0xFF1A1A1A),
                          borderRadius: BorderRadius.circular(40),
                          border: Border.all(color: const Color(0xFF2A2A2A), width: 8),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.5),
                              blurRadius: 40,
                              spreadRadius: 0,
                              offset: const Offset(0, 20),
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            // Phone Notch
                            Container(
                              width: 120,
                              height: 28,
                              decoration: BoxDecoration(
                                color: const Color(0xFF0A0A0A),
                                borderRadius: BorderRadius.circular(20),
                              ),
                            ),
                            const SizedBox(height: 16),
                            // Screen Content
                            Container(
                              width: double.infinity,
                              height: 600,
                              decoration: BoxDecoration(
                                color: const Color(0xFF0F0F0F),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: SingleChildScrollView(
                                  padding: const EdgeInsets.all(24),
                                  child: Center(
                                    child: WidgetData.buildPreview(componentName),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 32),
              // Code Section
              Expanded(
                flex: 3,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Code',
                          style: GoogleFonts.inter(
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                        ElevatedButton.icon(
                          onPressed: () => _copyCode(context, componentName),
                          icon: const Icon(Icons.copy, size: 16),
                          label: const Text('Copy Code'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF6366F1),
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Container(
                      height: 680,
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        color: const Color(0xFF0F0F0F),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: const Color(0xFF1A1A1A)),
                      ),
                      child: SingleChildScrollView(
                        child: SelectableText(
                          WidgetData.getCode(componentName),
                          style: GoogleFonts.jetBrainsMono(
                            color: const Color(0xFFE0E0E0),
                            fontSize: 14,
                            height: 1.6,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 48),
          // Installation
          Text(
            'Installation',
            style: GoogleFonts.inter(
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: const Color(0xFF6366F1).withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFF6366F1).withOpacity(0.2)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Add to pubspec.yaml:',
                  style: GoogleFonts.inter(
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color(0xFF0F0F0F),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: SelectableText(
                    'dependencies:\n  flutter_ui_bits: ^0.0.1',
                    style: GoogleFonts.jetBrainsMono(
                      fontSize: 13,
                      color: const Color(0xFFE0E0E0),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _copyCode(BuildContext context, String componentName) {
    Clipboard.setData(ClipboardData(text: WidgetData.getCode(componentName)));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Code copied to clipboard!',
          style: GoogleFonts.inter(color: Colors.white),
        ),
        backgroundColor: const Color(0xFF22C55E),
        behavior: SnackBarBehavior.floating,
        margin: const EdgeInsets.all(16),
        duration: const Duration(seconds: 2),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }
}
