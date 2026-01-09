import 'package:flutter/material.dart';

/// Screen to display specific service details (specs, price, time)
/// before the user proceeds to posting a job or viewing providers.
class ServiceSpecificationPage extends StatefulWidget {
  const ServiceSpecificationPage({Key? key}) : super(key: key);

  @override
  State<ServiceSpecificationPage> createState() =>
      _ServiceSpecificationPageState();
}

class _ServiceSpecificationPageState extends State<ServiceSpecificationPage> {
  String? categoryId;
  String? categoryName;
  String? categoryColor;

  /// Mock data for service specifications
  final Map<String, ServiceSpec> _specs = {
    'cat_cleaning': ServiceSpec(
      startingPrice: '৳500',
      estimatedTime: '2 - 3 Hours',
      includes: [
        'Deep cleaning of floor & windows',
        'Kitchen & Bathroom sanitization',
        'Dusting of furniture & fixtures',
        'Trash removal',
      ],
      tools: 'Vacuum cleaner, Mops, Cleaning agents',
      availability: 'Same Day Service Available',
      description:
          'Professional home cleaning service to make your space sparkle.',
    ),
    'cat_plumbing': ServiceSpec(
      startingPrice: '৳300',
      estimatedTime: '1 - 2 Hours',
      includes: [
        'Leakage repair',
        'Pipe installation/replacement',
        'Faucet & Sink repair',
        'Drainage cleaning',
      ],
      tools: 'Wrench, Pipe cutter, Sealant',
      availability: 'Emergency Service Available',
      description: 'Expert plumbing solutions for all your water system needs.',
    ),
    'cat_electrical': ServiceSpec(
      startingPrice: '৳400',
      estimatedTime: '1 - 2 Hours',
      includes: [
        'Wiring & Switchboard repair',
        'Fan & Light installation',
        'Circuit breaker diagnostics',
        'Appliance connection',
      ],
      tools: 'Tester, Multimeter, Insulation tape',
      availability: 'Scheduled Service',
      description: 'Certified electricians to ensure your safety and comfort.',
    ),
    'cat_ac': ServiceSpec(
      startingPrice: '৳600',
      estimatedTime: '1.5 - 2.5 Hours',
      includes: [
        'Air filter cleaning',
        'Gas refill check',
        'Water leakage fix',
        'Performance tuning',
      ],
      tools: 'Pressure washer, gauge manifold',
      availability: 'Scheduled Service',
      description: 'Keep your AC running efficiently with our expert service.',
    ),
    'cat_carpenter': ServiceSpec(
      startingPrice: '৳450',
      estimatedTime: 'Varies',
      includes: [
        'Furniture assembly/repair',
        'Door & Window fixing',
        'Custom woodwork',
        'Polishing & Varnishing',
      ],
      tools: 'Saws, Drill, Hammer, Wood glue',
      availability: 'Next Day Service',
      description: 'Skilled carpentry for repairs and broken furniture.',
    ),
  };

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final args =
        ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
    if (args != null) {
      categoryId = args['categoryId'] as String?;
      categoryName = args['categoryName'] as String?;
      categoryColor = args['categoryColor'] as String?;
    }
  }

  Color _parseColor(String? colorStr) {
    if (colorStr == null || colorStr.isEmpty) return Colors.blue;
    try {
      final hex = colorStr.replaceAll('#', '');
      if (hex.length == 6) {
        return Color(int.parse('0xFF$hex'));
      }
    } catch (_) {}
    return Colors.blue;
  }

  @override
  Widget build(BuildContext context) {
    final color = _parseColor(categoryColor);
    // Use matching spec or distinct default if not found
    final spec =
        _specs[categoryId] ??
        ServiceSpec(
          startingPrice: '৳300+',
          estimatedTime: '1 - 2 Hours',
          includes: [
            'Consultation',
            'Diagnosis',
            'Basic Repair',
            'Service Warranty',
          ],
          tools: 'Standard Professional Tools',
          availability: 'Standard Schedule',
          description: 'High quality service provided by verified experts.',
        );

    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: Text(
          categoryName ?? 'Service Details',
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
        ),
        backgroundColor: Colors.transparent,
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [color, color.withOpacity(0.7)],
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
                // Header
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.fromLTRB(20, 120, 20, 30),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [color, color.withOpacity(0.7)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: const BorderRadius.vertical(
                      bottom: Radius.circular(30),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.handyman,
                          color: Colors.white,
                          size: 32,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        categoryName ?? 'Service',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        spec.description,
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 16,
                          height: 1.4,
                        ),
                      ),
                    ],
                  ),
                ),
                // Pricing & Time Card
                Transform.translate(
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
                            color: Colors.black.withOpacity(0.08),
                            blurRadius: 15,
                            offset: const Offset(0, 5),
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Starting Price',
                                  style: TextStyle(
                                    color: Colors.grey.shade600,
                                    fontSize: 13,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  spec.startingPrice,
                                  style: TextStyle(
                                    color: color,
                                    fontSize: 24,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Container(
                            height: 40,
                            width: 1,
                            color: Colors.grey.shade200,
                          ),
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.only(left: 20),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Estimated Time',
                                    style: TextStyle(
                                      color: Colors.grey.shade600,
                                      fontSize: 13,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    spec.estimatedTime,
                                    style: const TextStyle(
                                      color: Colors.black87,
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                // Specifications
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildSectionTitle('Service Includes'),
                      const SizedBox(height: 12),
                      ...spec.includes.map(
                        (item) => Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Icon(
                                Icons.check_circle,
                                color: Colors.green.shade400,
                                size: 20,
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  item,
                                  style: TextStyle(
                                    color: Colors.grey.shade800,
                                    fontSize: 15,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),
                      _buildSectionTitle('Tools & Requirements'),
                      const SizedBox(height: 10),
                      _buildInfoRow(Icons.build_circle_outlined, spec.tools),
                      const SizedBox(height: 16),
                      _buildSectionTitle('Availability'),
                      const SizedBox(height: 10),
                      _buildInfoRow(Icons.schedule, spec.availability),
                      const SizedBox(height: 100), // Space for FAB
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      bottomSheet: Container(
        color: Colors.white,
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.of(context).pushNamed(
                    '/post-job',
                    arguments: {
                      'categoryId': categoryId,
                      'categoryName': categoryName,
                    },
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: color,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 2,
                ),
                child: const Text(
                  'Post a Job',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: OutlinedButton(
                onPressed: () {
                  Navigator.of(context).pushNamed(
                    '/category-detail',
                    arguments: {
                      'categoryId': categoryId,
                      'categoryName': categoryName,
                      'categoryColor': categoryColor,
                    },
                  );
                },
                style: OutlinedButton.styleFrom(
                  side: BorderSide(color: color),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text(
                  'View Top Providers',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
    );
  }

  Widget _buildInfoRow(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, color: Colors.grey.shade600, size: 22),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            text,
            style: TextStyle(color: Colors.grey.shade800, fontSize: 15),
          ),
        ),
      ],
    );
  }
}

class ServiceSpec {
  final String startingPrice;
  final String estimatedTime;
  final List<String> includes;
  final String tools;
  final String availability;
  final String description;

  ServiceSpec({
    required this.startingPrice,
    required this.estimatedTime,
    required this.includes,
    required this.tools,
    required this.availability,
    required this.description,
  });
}
