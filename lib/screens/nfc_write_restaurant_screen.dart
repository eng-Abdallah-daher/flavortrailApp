import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:nfc_manager/nfc_manager.dart';
import '../data/restaurants_data.dart';
import '../models/restaurant_model.dart';

/// شاشة لاختيار مطعم وكتابته على بطاقة NFC
class NfcWriteRestaurantScreen extends StatefulWidget {
  const NfcWriteRestaurantScreen({super.key});

  @override
  State<NfcWriteRestaurantScreen> createState() =>
      _NfcWriteRestaurantScreenState();
}

class _NfcWriteRestaurantScreenState extends State<NfcWriteRestaurantScreen> {
  String? _selectedRestaurantId;
  bool _isWriting = false;
  String _status = 'اختر مطعماً ثم قرّب البطاقة من الهاتف للكتابة.';

  final List<RestaurantModel> _restaurants = RestaurantsData.restaurants;

  Future<void> _startWrite() async {
    if (_selectedRestaurantId == null || _isWriting) return;

    final restaurant =
        _restaurants.firstWhere((r) => r.id == _selectedRestaurantId);

    setState(() {
      _isWriting = true;
      _status = 'جاري الانتظار لبطاقة NFC... قرّب البطاقة من الهاتف.';
    });

    await NfcManager.instance.startSession(
      onDiscovered: (NfcTag tag) async {
        try {
          final ndef = Ndef.from(tag);
          if (ndef == null) {
            setState(() {
              _status = 'هذه البطاقة لا تدعم NDEF، جرّب بطاقة أخرى.';
            });
            await NfcManager.instance.stopSession(errorMessage: 'NDEF not supported');
            return;
          }

          if (!ndef.isWritable) {
            setState(() {
              _status = 'البطاقة غير قابلة للكتابة.';
            });
            await NfcManager.instance.stopSession(errorMessage: 'Tag not writable');
            return;
          }

          // نخزّن JSON يحتوي على رابط الدرايف
          final jsonData = {
            'driveUrl': restaurant.driveUrl,
          };
          final jsonString = jsonEncode(jsonData);
          final payload = jsonString.codeUnits;
          final langCode = 'en'.codeUnits;
          final textPayload = <int>[
            langCode.length, // status byte: UTF-8 + lang length
            ...langCode,
            ...payload,
          ];

          final record = NdefRecord(
            typeNameFormat: NdefTypeNameFormat.nfcWellknown,
            type: Uint8List.fromList('T'.codeUnits),
            identifier: Uint8List(0),
            payload: Uint8List.fromList(textPayload),
          );

          // التأكد من أن حجم الرسالة لا يتجاوز سعة البطاقة
          final estimatedSize = record.payload.length +
              record.type.length +
              record.identifier.length +
              3; // هيدر تقريبي لكل سجل
          if (estimatedSize > ndef.maxSize) {
            setState(() {
              _status =
                  'رابط الفيديو أطول من سعة هذه البطاقة. استخدم بطاقة بسعة أكبر أو رابط أقصر.';
            });
            await NfcManager.instance
                .stopSession(errorMessage: 'Tag capacity too small');
            return;
          }

          final message = NdefMessage([
            NdefRecord(
              typeNameFormat: record.typeNameFormat,
              type: record.type,
              identifier: record.identifier,
              payload: record.payload,
            ),
          ]);

          await ndef.write(message);

          setState(() {
            _status = 'تمت الكتابة بنجاح! تم تخزين بيانات المطعم على البطاقة.';
          });

          await NfcManager.instance.stopSession();
        } catch (e) {
          setState(() {
            _status = 'حدث خطأ أثناء الكتابة: $e';
          });
          await NfcManager.instance.stopSession(errorMessage: e.toString());
        } finally {
          if (mounted) {
            setState(() {
              _isWriting = false;
            });
          }
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('برمجة بطاقة NFC بمطعم'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'اختر المطعم الذي تريد ربط البطاقة به:',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              textDirection: TextDirection.rtl,
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              value: _selectedRestaurantId,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'اختيار مطعم',
              ),
              items: _restaurants
                  .map(
                    (r) => DropdownMenuItem<String>(
                      value: r.id,
                      child: Text(
                        r.name,
                        textDirection: TextDirection.rtl,
                      ),
                    ),
                  )
                  .toList(),
              onChanged: (value) {
                setState(() {
                  _selectedRestaurantId = value;
                });
              },
            ),
            const SizedBox(height: 16),
            Text(
              _status,
              textDirection: TextDirection.rtl,
            ),
            const Spacer(),
            ElevatedButton.icon(
              icon: Icon(_isWriting ? Icons.sync : Icons.nfc),
              label: Text(
                _isWriting ? 'جاري الكتابة...' : 'اكتب المطعم على البطاقة',
              ),
              onPressed: _selectedRestaurantId != null && !_isWriting
                  ? _startWrite
                  : null,
            ),
          ],
        ),
      ),
    );
  }
}


