import 'package:flutter/material.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Hakkında',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.red.shade700,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(40),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.red.shade700, Colors.red.shade500],
                ),
              ),
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.2),
                          blurRadius: 20,
                        ),
                      ],
                    ),
                    child: Icon(
                      Icons.location_city,
                      size: 60,
                      color: Colors.red.shade700,
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'Türkiye Turizm Rehberi',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Versiyon 1.0.0',
                    style: TextStyle(fontSize: 14, color: Colors.white70),
                  ),
                ],
              ),
            ),

            // Content
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildSection(
                    'Uygulama Amacı',
                    'Bu uygulama, Türkiye\'deki şehirleri ve bu şehirlere ait turistik yerleri harita tabanlı olarak kullanıcıya sunan bir turizm rehberidir. Kullanıcıların şehirleri keşfetmesini, turistik noktaları harita üzerinde görmesini ve favori yerlerini kaydedebilmesini sağlar.',
                    Icons.info_outline,
                    Colors.blue,
                  ),

                  const SizedBox(height: 20),

                  _buildSection(
                    'Özellikler',
                    '• Türkiye\'nin önemli şehirlerini keşfedin\n'
                        '• Turistik yerleri kategorilere göre görüntüleyin\n'
                        '• Harita üzerinde konumları inceleyin\n'
                        '• Favori yerlerinizi kaydedin\n'
                        '• Detaylı bilgi ve aktivite önerileri',
                    Icons.star_outline,
                    Colors.orange,
                  ),

                  const SizedBox(height: 20),

                  _buildSection(
                    'Kullanılan Teknolojiler',
                    '• Flutter\n'
                        '• Dart\n'
                        '• Google Maps API\n'
                        '• SharedPreferences',
                    Icons.code,
                    Colors.green,
                  ),

                  const SizedBox(height: 20),

                  _buildSection(
                    'Ders Bilgileri',
                    'Mobil Programlama',
                    Icons.school,
                    Colors.purple,
                  ),

                  const SizedBox(height: 20),

                  _buildSection(
                    'Geliştirici',
                    'Bu uygulama, Mobil Programlama dersi kapsamında geliştirilmiştir.',
                    Icons.person_outline,
                    Colors.red,
                  ),

                  const SizedBox(height: 30),

                  // Footer
                  Center(
                    child: Column(
                      children: [
                        const Divider(),
                        const SizedBox(height: 10),
                        Text(
                          '© 2026 Türkiye Turizm Rehberi',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey.shade600,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          'Tüm hakları saklıdır',
                          style: TextStyle(
                            fontSize: 11,
                            color: Colors.grey.shade500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSection(
    String title,
    String content,
    IconData icon,
    Color color,
  ) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: color.withValues(alpha: 0.2), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: color, size: 24),
              ),
              const SizedBox(width: 12),
              Text(
                title,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            content,
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey.shade700,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}
