import 'package:flutter/material.dart';
import '../models/feedback_model.dart';
import 'hasil_feedback_page.dart';

class FormFeedbackPage extends StatefulWidget {
  const FormFeedbackPage({super.key});

  @override
  State<FormFeedbackPage> createState() => _FormFeedbackPageState();
}

class _FormFeedbackPageState extends State<FormFeedbackPage> {
  final _formKey = GlobalKey<FormState>();
  final _namaController = TextEditingController();
  final _komentarController = TextEditingController();

  int _rating = 0;
  bool _isSubmitting = false;

  @override
  void dispose() {
    _namaController.dispose();
    _komentarController.dispose();
    super.dispose();
  }

  void _submitFeedback() {
    if (_formKey.currentState!.validate()) {
      if (_rating == 0) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Silakan pilih rating terlebih dahulu!'),
            backgroundColor: Colors.orange,
            behavior: SnackBarBehavior.floating,
          ),
        );
        return;
      }

      setState(() {
        _isSubmitting = true;
      });

      // Simulasi loading
      Future.delayed(const Duration(milliseconds: 1500), () {
        if (!mounted) return;

        final feedback = FeedbackModel(
          nama: _namaController.text,
          komentar: _komentarController.text,
          rating: _rating,
          tanggal: DateTime.now(),
        );

        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => HasilFeedbackPage(feedback: feedback),
          ),
        ).then((_) {
          if (!mounted) return;
          // Reset form setelah kembali
          setState(() {
            _namaController.clear();
            _komentarController.clear();
            _rating = 0;
            _isSubmitting = false;
          });
        });
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              const Color(0xFF2196F3),
              Colors.blue.shade50,
            ],
            stops: const [0.0, 0.4],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              _buildHeader(),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      _buildFormCard(),
                      const SizedBox(height: 20),
                      _buildSubmitButton(),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.rate_review_rounded,
              size: 50,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'Form Feedback',
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Berikan feedback Anda untuk kami',
            style: TextStyle(
              fontSize: 16,
              color: Colors.white.withOpacity(0.9),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFormCard() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
        boxShadow: [
          BoxShadow(
            color: Colors.blue.shade200,
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildSectionTitle('Informasi Pribadi', Icons.person_rounded),
              const SizedBox(height: 16),
              _buildNamaField(),
              const SizedBox(height: 24),
              _buildSectionTitle('Rating', Icons.star_rounded),
              const SizedBox(height: 16),
              _buildRatingSection(),
              const SizedBox(height: 24),
              _buildSectionTitle('Komentar', Icons.comment_rounded),
              const SizedBox(height: 16),
              _buildKomentarField(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title, IconData icon) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: const Color(0xFF2196F3).withOpacity(0.1),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(
            icon,
            color: const Color(0xFF2196F3),
            size: 20,
          ),
        ),
        const SizedBox(width: 12),
        Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
      ],
    );
  }

  Widget _buildNamaField() {
    return TextFormField(
      controller: _namaController,
      decoration: InputDecoration(
        labelText: 'Nama Lengkap',
        hintText: 'Masukkan nama Anda',
        prefixIcon: const Icon(Icons.person_outline_rounded),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: const BorderSide(
            color: Color(0xFF2196F3),
            width: 2,
          ),
        ),
        filled: true,
        fillColor: Colors.grey.shade50,
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Nama tidak boleh kosong';
        }
        if (value.length < 3) {
          return 'Nama minimal 3 karakter';
        }
        return null;
      },
      onChanged: (value) {
        setState(() {}); // Update real-time
      },
    );
  }

  Widget _buildRatingSection() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(
          color: _rating > 0 ? const Color(0xFF2196F3) : Colors.grey.shade300,
          width: _rating > 0 ? 2 : 1,
        ),
      ),
      child: Column(
        children: [
          const Text(
            'Bagaimana pengalaman Anda?',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: List.generate(5, (index) {
              final starRating = index + 1;
              return GestureDetector(
                onTap: () {
                  setState(() {
                    _rating = starRating;
                  });
                },
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: _rating >= starRating
                        ? const Color(0xFF2196F3)
                        : Colors.white,
                    shape: BoxShape.circle,
                    boxShadow: [
                      if (_rating >= starRating)
                        BoxShadow(
                          color: const Color(0xFF2196F3).withOpacity(0.3),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                    ],
                  ),
                  child: Icon(
                    _rating >= starRating
                        ? Icons.star_rounded
                        : Icons.star_outline_rounded,
                    size: 32,
                    color: _rating >= starRating
                        ? Colors.white
                        : Colors.grey.shade400,
                  ),
                ),
              );
            }),
          ),
          if (_rating > 0) ...[
            const SizedBox(height: 16),
            Text(
              FeedbackModel(
                nama: '',
                komentar: '',
                rating: _rating,
                tanggal: DateTime.now(),
              ).ratingEmoji,
              style: const TextStyle(fontSize: 32),
            ),
            const SizedBox(height: 8),
            Text(
              FeedbackModel(
                nama: '',
                komentar: '',
                rating: _rating,
                tanggal: DateTime.now(),
              ).ratingText,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Colors.blue.shade700,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildKomentarField() {
    return TextFormField(
      controller: _komentarController,
      maxLines: 5,
      maxLength: 500,
      decoration: InputDecoration(
        labelText: 'Komentar',
        hintText: 'Tulis komentar atau saran Anda di sini...',
        alignLabelWithHint: true,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: const BorderSide(
            color: Color(0xFF2196F3),
            width: 2,
          ),
        ),
        filled: true,
        fillColor: Colors.grey.shade50,
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Komentar tidak boleh kosong';
        }
        if (value.length < 10) {
          return 'Komentar minimal 10 karakter';
        }
        return null;
      },
      onChanged: (value) {
        setState(() {}); // Update real-time
      },
    );
  }

  Widget _buildSubmitButton() {
    final isFormValid = _namaController.text.length >= 3 &&
        _komentarController.text.length >= 10 &&
        _rating > 0;

    return SizedBox(
      width: double.infinity,
      height: 60,
      child: ElevatedButton(
        onPressed: _isSubmitting
            ? null
            : (isFormValid ? _submitFeedback : null),
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF2196F3),
          disabledBackgroundColor: Colors.grey.shade300,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          elevation: isFormValid ? 8 : 0,
          shadowColor: const Color(0xFF2196F3).withOpacity(0.5),
        ),
        child: _isSubmitting
            ? const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              width: 24,
              height: 24,
              child: CircularProgressIndicator(
                color: Colors.white,
                strokeWidth: 3,
              ),
            ),
            SizedBox(width: 16),
            Text(
              'Mengirim Feedback...',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ],
        )
            : Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.send_rounded,
              color: Colors.white,
            ),
            const SizedBox(width: 12),
            Text(
              'Kirim Feedback',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: isFormValid ? Colors.white : Colors.grey.shade500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}