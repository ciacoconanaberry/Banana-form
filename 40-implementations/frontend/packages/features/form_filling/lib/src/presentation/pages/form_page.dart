import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:form_filling/src/providers.dart';
import 'package:form_filling/src/presentation/pages/success_page.dart';

class FormPage extends ConsumerStatefulWidget {
  const FormPage({super.key});

  @override
  ConsumerState<FormPage> createState() => _FormPageState();
}

class _FormPageState extends ConsumerState<FormPage> {
  final _pageController = PageController();
  int _currentStep = 0;

  // Form State
  final Map<String, String> _formData = {};
  
  // Controllers
  final Map<String, TextEditingController> _controllers = {};

  @override
  void initState() {
    super.initState();
    // Initialize controllers for required fields
    _controllers['entry.714758676'] = TextEditingController();
    _controllers['entry.666491739'] = TextEditingController();
    _controllers['entry.2072434362'] = TextEditingController();
  }

  @override
  void dispose() {
    for (var controller in _controllers.values) {
      controller.dispose();
    }
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Listen for submission success
    ref.listen<AsyncValue<void>>(formControllerProvider, (previous, next) {
      next.whenOrNull(
        data: (_) {
          Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => const SuccessPage()),
          );
        },
        error: (err, stack) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Submission failed: $err'),
              backgroundColor: Colors.red,
            ),
          );
        },
      );
    });

    final formState = ref.watch(formControllerProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Scan Tiket Timbang', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xFFFFE135),
      ),
      body: Column(
        children: [
          LinearProgressIndicator(
            value: (_currentStep + 1) / 2,
            backgroundColor: Colors.grey[200],
            color: const Color(0xFFFFB700),
            minHeight: 6,
          ),
          Expanded(
            child: PageView(
              controller: _pageController,
              physics: const NeverScrollableScrollPhysics(),
              onPageChanged: (index) => setState(() => _currentStep = index),
              children: [
                _buildDriverSection(),
                _buildBatubaraSection(),
              ],
            ),
          ),
          _buildNavigationControls(formState),
        ],
      ),
    );
  }

  Widget _buildDriverSection() {
    return _SectionLayout(
      title: 'Scan Tiket Timbang Driver Batubara',
      description: 'Silahkan isi data armada dan driver.',
      children: [
        _buildScanField(
          entryId: 'entry.714758676',
          label: '[Scan QR] Nomor Lambung Dump Truck',
          icon: Icons.local_shipping,
          hint: 'Martabak (dummy)',
        ),
        const SizedBox(height: 24),
        _buildRadioField(
          entryId: 'entry.1706503937',
          question: 'tipe Truk',
          options: ['Tronton', 'Trailer'],
        ),
        const SizedBox(height: 24),
        _buildScanField(
          entryId: 'entry.666491739',
          label: '[Scan QR] ID & Nama Driver',
          icon: Icons.person_search,
          hint: 'Telor (dummy)',
        ),
      ],
    );
  }

  Widget _buildBatubaraSection() {
    return _SectionLayout(
      title: 'Batubara',
      description: 'Detail timbangan batubara.',
      children: [
        _buildDatePicker('entry.1793182708', 'Tanggal Batubara'),
        const SizedBox(height: 24),
        _buildTimePicker('entry.1025273679', 'Jam Batubara'),
        const SizedBox(height: 24),
        TextField(
          controller: _controllers['entry.2072434362'],
          onChanged: (val) => _formData['entry.2072434362'] = val,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(
            labelText: 'Tonase Batubara',
            border: OutlineInputBorder(),
            prefixIcon: Icon(Icons.scale),
            hintText: 'Masukkan tonase (1 - 100)',
          ),
        ),
      ],
    );
  }

  Widget _buildScanField({
    required String entryId,
    required String label,
    required IconData icon,
    required String hint,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        const SizedBox(height: 8),
        TextField(
          controller: _controllers[entryId],
          onChanged: (val) => _formData[entryId] = val,
          decoration: InputDecoration(
            hintText: hint,
            border: const OutlineInputBorder(),
            prefixIcon: Icon(icon),
            suffixIcon: IconButton(
              icon: const Icon(Icons.qr_code_scanner),
              onPressed: () => _showScanner(entryId),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildRadioField({
    required String entryId,
    required String question,
    required List<String> options,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(question, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        const SizedBox(height: 8),
        ...options.map((opt) => RadioListTile<String>(
          title: Text(opt),
          value: opt,
          groupValue: _formData[entryId],
          onChanged: (val) => setState(() => _formData[entryId] = val!),
          contentPadding: EdgeInsets.zero,
        )),
      ],
    );
  }

  Widget _buildDatePicker(String entryId, String label) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        const SizedBox(height: 8),
        InkWell(
          onTap: () async {
            final date = await showDatePicker(
              context: context,
              initialDate: DateTime.now(),
              firstDate: DateTime(2020),
              lastDate: DateTime(2030),
            );
            if (date != null) {
              setState(() => _formData[entryId] = date.toIso8601String().split('T')[0]);
            }
          },
          child: InputDecorator(
            decoration: const InputDecoration(border: OutlineInputBorder(), prefixIcon: Icon(Icons.calendar_today)),
            child: Text(_formData[entryId] ?? 'Pilih Tanggal'),
          ),
        ),
      ],
    );
  }

  Widget _buildTimePicker(String entryId, String label) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        const SizedBox(height: 8),
        InkWell(
          onTap: () async {
            final time = await showTimePicker(
              context: context,
              initialTime: TimeOfDay.now(),
            );
            if (time != null) {
              setState(() => _formData[entryId] = '${time.hour}:${time.minute}');
            }
          },
          child: InputDecorator(
            decoration: const InputDecoration(border: OutlineInputBorder(), prefixIcon: Icon(Icons.access_time)),
            child: Text(_formData[entryId] ?? 'Pilih Waktu'),
          ),
        ),
      ],
    );
  }

  void _showScanner(String entryId) {
    Navigator.of(context).push(
      MaterialPageRoute(
        fullscreenDialog: false,
        builder: (_) => _ScannerScreen(
          onScan: (code) {
            setState(() {
              _formData[entryId] = code;
              _controllers[entryId]?.text = code;
            });
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Scanned: $code')),
            );
          },
        ),
      ),
    );
  }

  Widget _buildNavigationControls(AsyncValue<void> formState) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 8, 24, 32),
      child: Row(
        children: [
          if (_currentStep > 0)
            Expanded(
              child: OutlinedButton(
                onPressed: () => _pageController.previousPage(duration: const Duration(milliseconds: 300), curve: Curves.ease),
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size(0, 54),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: const Text('KEMBALI'),
              ),
            ),
          if (_currentStep > 0) const SizedBox(width: 16),
          Expanded(
            flex: 2,
            child: ElevatedButton(
              onPressed: () {
                if (_currentStep < 1) {
                  _pageController.nextPage(duration: const Duration(milliseconds: 300), curve: Curves.ease);
                } else {
                  _submitForm();
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF673AB7), // Purple like GForm
                foregroundColor: Colors.white,
                minimumSize: const Size(0, 54),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: formState.maybeWhen(
                loading: () => const SizedBox(
                  height: 20,
                  width: 20,
                  child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                ),
                orElse: () => Text(
                  _currentStep < 1 ? 'BERIKUTNYA' : 'KIRIM',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _submitForm() {
    // Validate Tonase (1-100)
    final tonaseStr = _formData['entry.2072434362'];
    if (tonaseStr != null) {
      final tonase = double.tryParse(tonaseStr);
      if (tonase == null || tonase < 1 || tonase > 100) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Tonase harus antara 1 dan 100'), backgroundColor: Colors.orange),
        );
        return;
      }
    }

    ref.read(formControllerProvider.notifier).submit(_formData);
  }
}

class _ScannerScreen extends StatefulWidget {
  final ValueChanged<String> onScan;

  const _ScannerScreen({required this.onScan});

  @override
  State<_ScannerScreen> createState() => _ScannerScreenState();
}

class _ScannerScreenState extends State<_ScannerScreen> {
  MobileScannerController? _controller;
  String? _errorMessage;
  bool _isInitializing = true;

  @override
  void initState() {
    super.initState();
    _initCamera();
  }

  Future<void> _initCamera() async {
    try {
      final controller = MobileScannerController(
        facing: CameraFacing.back,
        detectionSpeed: DetectionSpeed.normal,
      );
      _controller = controller;
      setState(() {
        _isInitializing = false;
        _errorMessage = null;
      });
    } catch (e) {
      setState(() {
        _isInitializing = false;
        _errorMessage = _mapError(e);
      });
    }
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  String _mapError(Object error) {
    final msg = error.toString().toLowerCase();
    if (msg.contains('permission') || msg.contains('denied') || msg.contains('notauthorized')) {
      return 'Camera permission denied.\nPlease allow camera access in browser settings and try again.';
    }
    if (msg.contains('notfound') || msg.contains('no camera') || msg.contains('not available')) {
      return 'No camera found on this device.';
    }
    if (msg.contains('inuse') || msg.contains('already')) {
      return 'Camera is already in use by another application.';
    }
    return 'Camera error: ${error.toString().replaceAll('MobileScannerException:', '').trim()}';
  }

  void _handleDetect(BarcodeCapture capture) {
    final barcodes = capture.barcodes;
    if (barcodes.isNotEmpty) {
      final String? code = barcodes.first.rawValue;
      if (code != null && code.isNotEmpty) {
        widget.onScan(code);
        Navigator.of(context).pop();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text('Scan QR Code'),
        backgroundColor: const Color(0xFFFFE135),
        foregroundColor: Colors.black,
      ),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    if (_isInitializing) {
      return const Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircularProgressIndicator(color: Colors.white),
            SizedBox(height: 16),
            Text('Initializing camera...', style: TextStyle(color: Colors.white70)),
          ],
        ),
      );
    }

    if (_errorMessage != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.error_outline, size: 56, color: Colors.redAccent),
              const SizedBox(height: 16),
              Text(
                _errorMessage!,
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.white, fontSize: 16),
              ),
              const SizedBox(height: 24),
              ElevatedButton.icon(
                onPressed: () {
                  setState(() {
                    _isInitializing = true;
                    _errorMessage = null;
                  });
                  _initCamera();
                },
                icon: const Icon(Icons.refresh),
                label: const Text('RETRY'),
              ),
            ],
          ),
        ),
      );
    }

    return Column(
      children: [
        Expanded(
          child: MobileScanner(
            controller: _controller!,
            errorBuilder: (context, error, child) {
              // Defer state update to avoid build-during-build
              WidgetsBinding.instance.addPostFrameCallback((_) {
                if (mounted) {
                  setState(() => _errorMessage = _mapError(error));
                }
              });
              return const Center(child: CircularProgressIndicator(color: Colors.white));
            },
            onDetect: _handleDetect,
          ),
        ),
        Container(
          color: Colors.black87,
          padding: const EdgeInsets.only(bottom: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildControlButton(Icons.flip_camera_android, 'Flip', () {
                _controller?.switchCamera();
              }),
              _buildControlButton(Icons.flash_on, 'Torch', () {
                _controller?.toggleTorch();
              }),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildControlButton(IconData icon, String label, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: Colors.white, size: 28),
            const SizedBox(height: 4),
            Text(label, style: const TextStyle(color: Colors.white70, fontSize: 12)),
          ],
        ),
      ),
    );
  }
}

class _SectionLayout extends StatelessWidget {
  final String title;
  final String description;
  final List<Widget> children;

  const _SectionLayout({required this.title, required this.description, required this.children});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Text(description, style: TextStyle(color: Colors.grey[600], fontSize: 14)),
          const SizedBox(height: 32),
          ...children,
        ],
      ),
    );
  }
}
