import 'package:flutter/material.dart';
import 'package:hire_bd/models/category_model.dart';

class ServiceSpecificationPage extends StatefulWidget {
  const ServiceSpecificationPage({super.key});

  @override
  State<ServiceSpecificationPage> createState() => _ServiceSpecificationPageState();
}

class _ServiceSpecificationPageState extends State<ServiceSpecificationPage> {
  final Map<String, ServiceSpec> specs = {
    'c1': ServiceSpec(
      startingPrice: '৳500',
      estimatedTime: '2 - 3 Hours',
      includes: ['Deep cleaning of floor & windows', 'Kitchen & Bathroom sanitization', 'Dusting of furniture & fixtures', 'Trash removal'],
      tools: 'Vacuum cleaner, Mops, Cleaning agents',
      availability: 'Same Day Service Available',
      description: 'Professional home cleaning service to make your space sparkle.',
    ),
    'c2': ServiceSpec(
      startingPrice: '৳300',
      estimatedTime: '1 - 2 Hours',
      includes: ['Leakage repair', 'Pipe installation/replacement', 'Faucet & Sink repair', 'Drainage cleaning'],
      tools: 'Wrench, Pipe cutter, Sealant',
      availability: 'Emergency Service Available',
      description: 'Expert plumbing solutions for all your water system needs.',
    ),
    'c3': ServiceSpec(
      startingPrice: '৳400',
      estimatedTime: '1 - 2 Hours',
      includes: ['Wiring & Switchboard repair', 'Fan & Light installation', 'Circuit breaker diagnostics', 'Appliance connection'],
      tools: 'Tester, Multimeter, Insulation tape',
      availability: 'Scheduled Service',
      description: 'Certified electricians to ensure your safety and comfort.',
    ),
    'c4': ServiceSpec(
      startingPrice: '৳450',
      estimatedTime: 'Varies',
      includes: ['Furniture assembly/repair', 'Door & Window fixing', 'Custom woodwork', 'Polishing & Varnishing'],
      tools: 'Saws, Drill, Hammer, Wood glue',
      availability: 'Next Day Service',
      description: 'Skilled carpentry for repairs and broken furniture.',
    ),
    'c6': ServiceSpec(
      startingPrice: '৳600',
      estimatedTime: '1.5 - 2.5 Hours',
      includes: ['Air filter cleaning', 'Gas refill check', 'Water leakage fix', 'Performance tuning'],
      tools: 'Pressure washer, gauge manifold',
      availability: 'Scheduled Service',
      description: 'Keep your AC running efficiently with our expert service.',
    ),
  };

  @override
  Widget build(BuildContext context) {
    final category = ModalRoute.of(context)?.settings.arguments as CategoryModel?;
    final color = parseColor(category?.color);
    final spec = specs[category?.id] ?? buildDefaultSpec();

    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: Text(
          category?.name ?? 'Service Details',
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
        ),
        backgroundColor: Colors.transparent,
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [color, color.withAlpha(179)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        elevation: 0,
        foregroundColor: Colors.white,
      ),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Column(
              children: [
                buildHeader(category, color, spec),
                buildPriceCard(color, spec),
                buildDetails(spec),
              ],
            ),
          ),
        ],
      ),
      bottomSheet: buildBottomButtons(category, color),
    );
  }

  Widget buildHeader(CategoryModel? category, Color color, ServiceSpec spec) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(20, 120, 20, 30),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [color, color.withAlpha(179)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: const BorderRadius.vertical(bottom: Radius.circular(30)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white.withAlpha(51),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.handyman, color: Colors.white, size: 32),
          ),
          const SizedBox(height: 16),
          Text(
            category?.name ?? 'Service',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            spec.description,
            style: const TextStyle(color: Colors.white70, fontSize: 16, height: 1.4),
          ),
        ],
      ),
    );
  }

  Widget buildPriceCard(Color color, ServiceSpec spec) {
    return Transform.translate(
      offset: const Offset(0, -20),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withAlpha(20),
                blurRadius: 15,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Row(
            children: [
              Expanded(
                child: buildPriceText('Starting Price', spec.startingPrice, color, 24),
              ),
              Container(height: 40, width: 1, color: Colors.grey.shade200),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(left: 20),
                  child: buildPriceText('Estimated Time', spec.estimatedTime, Colors.black87, 18),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildPriceText(String label, String value, Color color, double fontSize) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: TextStyle(color: Colors.grey.shade600, fontSize: 13)),
        const SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(color: color, fontSize: fontSize, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }

  Widget buildDetails(ServiceSpec spec) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          buildSectionTitle('Service Includes'),
          const SizedBox(height: 12),
          ...spec.includes.map(buildIncludedItem),
          const SizedBox(height: 24),
          buildSectionTitle('Tools & Requirements'),
          const SizedBox(height: 10),
          buildInfoRow(Icons.build_circle_outlined, spec.tools),
          const SizedBox(height: 16),
          buildSectionTitle('Availability'),
          const SizedBox(height: 10),
          buildInfoRow(Icons.schedule, spec.availability),
          const SizedBox(height: 100),
        ],
      ),
    );
  }

  Widget buildIncludedItem(String item) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.check_circle, color: Colors.green.shade400, size: 20),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              item,
              style: TextStyle(color: Colors.grey.shade800, fontSize: 15),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildBottomButtons(CategoryModel? category, Color color) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton(
              onPressed: () => Navigator.of(context).pushNamed('/post-job', arguments: category),
              style: ElevatedButton.styleFrom(
                backgroundColor: color,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                elevation: 2,
              ),
              child: const Text(
                'Post a Job',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
              ),
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            height: 50,
            child: OutlinedButton(
              onPressed: () => Navigator.of(context).pushNamed('/category-detail', arguments: category),
              style: OutlinedButton.styleFrom(
                side: BorderSide(color: color),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: Text(
                'View Top Providers',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: color),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
    );
  }

  Widget buildInfoRow(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, color: Colors.grey.shade600, size: 22),
        const SizedBox(width: 12),
        Expanded(
          child: Text(text, style: TextStyle(color: Colors.grey.shade800, fontSize: 15)),
        ),
      ],
    );
  }

  ServiceSpec buildDefaultSpec() {
    return ServiceSpec(
      startingPrice: '৳300+',
      estimatedTime: '1 - 2 Hours',
      includes: ['Consultation', 'Diagnosis', 'Basic Repair', 'Service Warranty'],
      tools: 'Standard Professional Tools',
      availability: 'Standard Schedule',
      description: 'High quality service provided by verified experts.',
    );
  }

  Color parseColor(String? colorText) {
    if (colorText == null || colorText.isEmpty) return Colors.blue;

    try {
      final hex = colorText.replaceAll('#', '');
      if (hex.length == 6) {
        return Color(int.parse('0xFF$hex'));
      }
    } catch (_) {
      return Colors.blue;
    }

    return Colors.blue;
  }
}

class ServiceSpec {
  String startingPrice;
  String estimatedTime;
  List<String> includes;
  String tools;
  String availability;
  String description;

  ServiceSpec({
    required this.startingPrice,
    required this.estimatedTime,
    required this.includes,
    required this.tools,
    required this.availability,
    required this.description,
  });
}

