import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:nfc_manager/nfc_manager.dart';
import 'package:url_launcher/url_launcher.dart';
import '../data/restaurants_data.dart';
import '../models/restaurant_model.dart';

class NfcReaderScreen extends StatefulWidget {
  const NfcReaderScreen({super.key});

  @override
  State<NfcReaderScreen> createState() => _NfcReaderScreenState();
}

class _NfcReaderScreenState extends State<NfcReaderScreen> {
  bool _isAvailable = false;
  bool _isScanning = false;
  String _status = 'قرّب البطاقة من خلف الجهاز لقراءتها';
  String? _restaurantDescription; // رابط الفيديو المخزَّن
  String? _driveUrl; // رابط الدرايف المخزَّن
  RestaurantModel? _restaurant;

  @override
  void initState() {
    super.initState();
    _checkAvailability();
  }

  Future<void> _checkAvailability() async {
    final available = await NfcManager.instance.isAvailable();
    setState(() {
      _isAvailable = available;
      if (!available) {
        _status = 'خاصية NFC غير مفعّلة أو غير مدعومة على هذا الجهاز.';
      }
    });
  }

  Future<void> _startSession() async {
    if (!_isAvailable || _isScanning) return;

    setState(() {
      _isScanning = true;
      _status = 'جاري البحث عن بطاقة... قرّب البطاقة من الهاتف.';
      _restaurantDescription = null;
      _driveUrl = null;
      _restaurant = null;
    });

    await NfcManager.instance.startSession(
      onDiscovered: (NfcTag tag) async {
        try {
          final data = tag.data;
          String? restaurantDescription;

          // بيانات NDEF إن وُجدت
          if (data['ndef'] != null) {
            final cachedMessage = data['ndef']['cachedMessage'];
            if (cachedMessage != null && cachedMessage['records'] != null) {
              final records = cachedMessage['records'] as List<dynamic>;
              for (final r in records) {
                final type = String.fromCharCodes(
                    (r['type'] as List<dynamic>).cast<int>());
                final payloadBytes =
                    (r['payload'] as List<dynamic>).cast<int>();
                String payloadText = '';
                if (type == 'T' && payloadBytes.isNotEmpty) {
                  // NDEF Text record: نحاول قراءة JSON أو رابط مباشر
                  final langCodeLen = payloadBytes[0] & 0x3F;
                  payloadText = String.fromCharCodes(
                      payloadBytes.sublist(1 + langCodeLen));
                  
                  // محاولة قراءة JSON
                  try {
                    final jsonData = jsonDecode(payloadText) as Map<String, dynamic>;
                    _driveUrl = jsonData['driveUrl'] as String?;
                    restaurantDescription = _driveUrl; // استخدام driveUrl للبحث
                  } catch (_) {
                    // إذا لم يكن JSON، نعتبره رابط drive مباشر
                    _driveUrl = payloadText;
                    restaurantDescription = payloadText;
                  }
                }
              }
            } else {
              restaurantDescription = null;
            }
          }

          RestaurantModel? restaurant;
          if (_driveUrl != null) {
            try {
              restaurant = RestaurantsData.restaurants.firstWhere(
                (r) => r.driveUrl == _driveUrl,
              );
            } catch (_) {
              restaurant = null;
            }
          }

          setState(() {
            _restaurantDescription = restaurantDescription;
            _restaurant = restaurant;
            if (_restaurant != null && _driveUrl == null) {
              _driveUrl = _restaurant!.driveUrl;
            }
            _status = 'تمت قراءة البطاقة بنجاح!';
          });
        } catch (e) {
          setState(() {
            _status = 'حدث خطأ أثناء القراءة: $e';
          });
        } finally {
          await NfcManager.instance.stopSession();
          if (mounted) {
            setState(() {
              _isScanning = false;
            });
          }
        }
      },
    );
  }


  Future<void> _openDriveUrl() async {
    final url = _driveUrl;
    if (url == null || url.isEmpty) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'لا يوجد رابط درايف متاح',
              textDirection: TextDirection.rtl,
            ),
          ),
        );
      }
      return;
    }

    try {
      final uri = Uri.parse(url);
      
      // محاولة فتح الرابط مباشرة
      await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'حدث خطأ: $e',
              textDirection: TextDirection.rtl,
            ),
          ),
        );
      }
      debugPrint('Error opening Drive URL: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('قراءة بطاقة NFC'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 16),
            Icon(
              Icons.nfc,
              size: 80,
              color: Theme.of(context).colorScheme.primary,
            ),
            const SizedBox(height: 16),
            Text(
              _status,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 16),
              textDirection: TextDirection.rtl,
            ),
            const SizedBox(height: 24),
            if (_restaurantDescription != null)
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (_restaurant != null) ...[
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(
                              width: 100,
                              height: 75,
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: Image.network(
                                  _restaurant!.thumbnail,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    _restaurant!.name,
                                    style: const TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                    ),
                                    textDirection: TextDirection.rtl,
                                  ),
                                  const SizedBox(height: 4),
                                  if (_restaurant!.badge != null &&
                                      _restaurant!.badge!.isNotEmpty)
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 8,
                                        vertical: 4,
                                      ),
                                      decoration: BoxDecoration(
                                        color: Theme.of(context)
                                            .colorScheme
                                            .primary
                                            .withOpacity(0.1),
                                        borderRadius: BorderRadius.circular(20),
                                      ),
                                      child: Text(
                                        _restaurant!.badge!,
                                        style: TextStyle(
                                          color: Theme.of(context)
                                              .colorScheme
                                              .primary,
                                          fontSize: 12,
                                          fontWeight: FontWeight.w600,
                                        ),
                                        textDirection: TextDirection.rtl,
                                      ),
                                    ),
                                  const SizedBox(height: 8),
                                  Text(
                                    _restaurant!.description,
                                    style: TextStyle(
                                      fontSize: 14,
                                      color: Colors.grey[700],
                                    ),
                                    textDirection: TextDirection.rtl,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        const Divider(),
                      ] else ...[
                        const Text(
                          'تم العثور على رابط فيديو، لكن لم يتم مطابقة أي مطعم في البيانات.',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                          textDirection: TextDirection.rtl,
                        ),
                        const SizedBox(height: 8),
                      ],
                      // Text(
                      //   'رابط الفيديو:',
                      //   style: const TextStyle(fontWeight: FontWeight.bold),
                      //   textDirection: TextDirection.rtl,
                      // ),
                      // const SizedBox(height: 4),
                      // Text(
                      //   _restaurantDescription!,
                      //   textDirection: TextDirection.ltr,
                      // ),
                      const SizedBox(height: 12),
                      if (_driveUrl != null && _driveUrl!.isNotEmpty)
                        ElevatedButton.icon(
                          onPressed: _openDriveUrl,
                          icon: const Icon(
                            Icons.cloud_download,
                          ),
                          label: const Text(
                            'افتح رابط الدرايف',
                            style: TextStyle(
                              color: Colors.white,
                            ),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Theme.of(context).colorScheme.secondary,
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            const Spacer(),
            ElevatedButton.icon(
              icon: Icon(_isScanning ? Icons.sync : Icons.nfc),
              label: Text(
                _isScanning ? 'جاري القراءة...' : 'ابدأ قراءة البطاقة',
              ),
              onPressed: _isAvailable && !_isScanning ? _startSession : null,
            ),
          ],
        ),
      ),
    );
  }
}


