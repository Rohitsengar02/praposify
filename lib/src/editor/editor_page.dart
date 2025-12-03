import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:praposalapp/src/common/utils/theme.dart';
import 'package:praposalapp/src/providers/document_provider.dart';
import 'package:google_fonts/google_fonts.dart';

class EditorPage extends ConsumerStatefulWidget {
  final String? id;
  const EditorPage({super.key, this.id});

  @override
  ConsumerState<EditorPage> createState() => _EditorPageState();
}

class _EditorPageState extends ConsumerState<EditorPage>
    with SingleTickerProviderStateMixin {
  final _formKey = GlobalKey<FormBuilderState>();
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDesktop = MediaQuery.of(context).size.width > 900;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go('/'),
        ),
        title: const Text("Editor"),
        actions: [
          IconButton(
            icon: const Icon(Icons.save),
            onPressed: () {
              // Save logic
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(const SnackBar(content: Text("Saved draft!")));
            },
          ),
          const SizedBox(width: 8),
          FilledButton.icon(
            onPressed: () {
              // Export logic
            },
            icon: const Icon(Icons.download, size: 16),
            label: const Text("Export PDF"),
          ),
          const SizedBox(width: 16),
        ],
      ),
      body: GradientBackground(
        child: isDesktop ? _buildDesktopLayout() : _buildMobileLayout(),
      ),
    );
  }

  Widget _buildDesktopLayout() {
    return Row(
      children: [
        Expanded(
          flex: 4,
          child: Container(
            decoration: BoxDecoration(
              border: Border(
                right: BorderSide(
                  color: Theme.of(context).dividerColor.withValues(alpha: 0.1),
                ),
              ),
            ),
            child: _buildFormPanel(),
          ),
        ),
        Expanded(flex: 6, child: _buildPreviewPanel()),
      ],
    );
  }

  Widget _buildMobileLayout() {
    return Column(
      children: [
        TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: "Edit", icon: Icon(Icons.edit)),
            Tab(text: "Preview", icon: Icon(Icons.visibility)),
          ],
          indicatorColor: Theme.of(context).colorScheme.primary,
          labelColor: Theme.of(context).colorScheme.primary,
          unselectedLabelColor: Theme.of(context).textTheme.bodyMedium?.color,
        ),
        Expanded(
          child: TabBarView(
            controller: _tabController,
            children: [_buildFormPanel(), _buildPreviewPanel()],
          ),
        ),
      ],
    );
  }

  Widget _buildFormPanel() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Proposal Details",
            style: Theme.of(
              context,
            ).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 24),
          FormBuilder(
            key: _formKey,
            onChanged: () {
              _formKey.currentState!.save();
              final values = _formKey.currentState!.value;
              ref
                  .read(documentProvider.notifier)
                  .updateTitle(values['title'] ?? '');
              ref
                  .read(documentProvider.notifier)
                  .updateClientName(values['client_name'] ?? '');
              ref
                  .read(documentProvider.notifier)
                  .updateContent(values['content'] ?? '');
            },
            child: Column(
              children: [
                FormBuilderTextField(
                  name: 'title',
                  initialValue: ref.read(documentProvider).title,
                  decoration: const InputDecoration(
                    labelText: 'Proposal Title',
                  ),
                ),
                const SizedBox(height: 16),
                FormBuilderTextField(
                  name: 'client_name',
                  initialValue: ref.read(documentProvider).clientName,
                  decoration: const InputDecoration(labelText: 'Client Name'),
                ),
                const SizedBox(height: 16),
                FormBuilderTextField(
                  name: 'content',
                  initialValue: ref.read(documentProvider).content,
                  maxLines: 10,
                  decoration: const InputDecoration(
                    labelText: 'Content',
                    alignLabelWithHint: true,
                  ),
                ),
                // Add more fields here (Date, Items, etc.)
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPreviewPanel() {
    final doc = ref.watch(documentProvider);

    return Container(
      color: Colors.black12, // Darker background for preview area
      padding: const EdgeInsets.all(40),
      child: Center(
        child: AspectRatio(
          aspectRatio: 1 / 1.414, // A4 Ratio
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.2),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            padding: const EdgeInsets.all(40), // Page margins
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Icon(
                      Icons.hexagon,
                      size: 40,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                    Text(
                      "PROPOSAL",
                      style: GoogleFonts.oswald(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.grey[800],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 40),

                // Title
                Text(
                  doc.title.isEmpty ? "Untitled Proposal" : doc.title,
                  style: GoogleFonts.playfairDisplay(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                const SizedBox(height: 20),

                // Client Info
                Text(
                  "Prepared for:",
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    color: Colors.grey[600],
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  doc.clientName.isEmpty ? "[Client Name]" : doc.clientName,
                  style: GoogleFonts.inter(fontSize: 18, color: Colors.black87),
                ),

                const SizedBox(height: 40),
                Divider(color: Colors.grey[300]),
                const SizedBox(height: 40),

                // Content
                Expanded(
                  child: Text(
                    doc.content.isEmpty
                        ? "Start typing to add content..."
                        : doc.content,
                    style: GoogleFonts.inter(
                      fontSize: 14,
                      height: 1.6,
                      color: Colors.black87,
                    ),
                  ),
                ),

                // Footer
                Divider(color: Colors.grey[300]),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Page 1 of 1",
                      style: GoogleFonts.inter(
                        fontSize: 10,
                        color: Colors.grey[500],
                      ),
                    ),
                    Text(
                      "Generated by Proposify",
                      style: GoogleFonts.inter(
                        fontSize: 10,
                        color: Colors.grey[500],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
