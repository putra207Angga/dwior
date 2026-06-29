import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:dwior/infrastructure/theme/colors.dart';
import 'package:dwior/domain/core/models/main.models.dart';
import 'package:dwior/presentation/admin/promotions/controllers/promo.controller.dart';
import 'package:dwior/infrastructure/theme/widgets/pressable_scale.dart';

class PromoFormScreen extends StatefulWidget {
  final Promo? promo;

  const PromoFormScreen({super.key, this.promo});

  @override
  State<PromoFormScreen> createState() => _PromoFormScreenState();
}

class _PromoFormScreenState extends State<PromoFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;
  late TextEditingController _descController;
  late TextEditingController _valueController;
  late TextEditingController _minPurchaseController;
  late TextEditingController _maxUsageController;

  late PromoType _selectedType;
  late DateTime _startDate;
  late DateTime _endDate;
  late bool _isActive;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.promo?.name ?? '');
    _descController = TextEditingController(
      text: widget.promo?.description ?? '',
    );
    _valueController = TextEditingController(
      text: widget.promo?.value.toString() ?? '0',
    );
    _minPurchaseController = TextEditingController(
      text: widget.promo?.minimumPurchase?.toString() ?? '',
    );
    _maxUsageController = TextEditingController(
      text: widget.promo?.maxUsage?.toString() ?? '',
    );

    _selectedType = widget.promo?.type ?? PromoType.percentage;
    _startDate = widget.promo?.startDate ?? DateTime.now();
    _endDate =
        widget.promo?.endDate ?? DateTime.now().add(const Duration(days: 30));
    _isActive = widget.promo?.isActive ?? true;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          widget.promo == null ? 'Buat Promo Baru' : 'Edit Promo',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.white,
        foregroundColor: POSColors.textPrimary,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          onPressed: () => Get.back(),
          icon: const Icon(Icons.close_rounded),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildTextField(
                controller: _nameController,
                label: 'Nama Promo',
                hint: 'Contoh: Diskon Weekend 20%',
                validator: (v) =>
                    v?.isEmpty ?? true ? 'Nama wajib diisi' : null,
              ),
              const SizedBox(height: 16),

              _buildTextField(
                controller: _descController,
                label: 'Deskripsi',
                hint: 'Jelaskan detail promo',
                maxLines: 3,
              ),
              const SizedBox(height: 16),

              DropdownButtonFormField<PromoType>(
                initialValue: _selectedType,
                decoration: const InputDecoration(
                  labelText: 'Tipe Promo',
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(12)),
                  ),
                ),
                items: PromoType.values.map((type) {
                  return DropdownMenuItem(
                    value: type,
                    child: Text(type.displayName),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    _selectedType = value!;
                  });
                },
              ),
              const SizedBox(height: 16),

              if (_selectedType == PromoType.percentage ||
                  _selectedType == PromoType.fixedAmount ||
                  _selectedType == PromoType.happyHour)
                _buildTextField(
                  controller: _valueController,
                  label: _selectedType == PromoType.percentage
                      ? 'Persentase Diskon (%)'
                      : 'Nilai Diskon (Rp)',
                  hint: '0',
                  keyboardType: TextInputType.number,
                  validator: (v) =>
                      v?.isEmpty ?? true ? 'Nilai wajib diisi' : null,
                ),
              const SizedBox(height: 16),

              Row(
                children: [
                  Expanded(
                    child: _buildDateField(
                      label: 'Tanggal Mulai',
                      date: _startDate,
                      onTap: () async {
                        final picked = await showDatePicker(
                          context: context,
                          initialDate: _startDate,
                          firstDate: DateTime.now(),
                          lastDate: DateTime.now().add(
                            const Duration(days: 365),
                          ),
                        );
                        if (picked != null) {
                          setState(() {
                            _startDate = picked;
                          });
                        }
                      },
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: _buildDateField(
                      label: 'Tanggal Berakhir',
                      date: _endDate,
                      onTap: () async {
                        final picked = await showDatePicker(
                          context: context,
                          initialDate: _endDate,
                          firstDate: _startDate,
                          lastDate: DateTime.now().add(
                            const Duration(days: 365),
                          ),
                        );
                        if (picked != null) {
                          setState(() {
                            _endDate = picked;
                          });
                        }
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              Row(
                children: [
                  Expanded(
                    child: _buildTextField(
                      controller: _minPurchaseController,
                      label: 'Minimal Pembelian (Opsional)',
                      hint: 'Rp 0',
                      keyboardType: TextInputType.number,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: _buildTextField(
                      controller: _maxUsageController,
                      label: 'Maksimal Penggunaan (Opsional)',
                      hint: 'Tidak terbatas',
                      keyboardType: TextInputType.number,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              SwitchListTile(
                title: const Text('Aktifkan Promo'),
                value: _isActive,
                onChanged: (value) {
                  setState(() {
                    _isActive = value;
                  });
                },
                activeThumbColor: POSColors.primary,
                tileColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              const SizedBox(height: 32),

              PressableScale(
                onTap: _savePromo,
                child: Container(
                  width: double.infinity,
                  height: 56,
                  decoration: BoxDecoration(
                    gradient: POSColors.primaryGradient,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: POSColors.softShadow,
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    widget.promo == null ? 'BUAT PROMO' : 'SIMPAN PERUBAHAN',
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      letterSpacing: 1,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    String? hint,
    int maxLines = 1,
    TextInputType? keyboardType,
    String? Function(String?)? validator,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: POSColors.softShadow,
      ),
      child: TextFormField(
        controller: controller,
        maxLines: maxLines,
        keyboardType: keyboardType,
        validator: validator,
        decoration: InputDecoration(
          labelText: label,
          hintText: hint,
          filled: true,
          fillColor: Colors.transparent,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: POSColors.border, width: 1),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: POSColors.border, width: 1),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: POSColors.primary, width: 2),
          ),
        ),
      ),
    );
  }

  Widget _buildDateField({
    required String label,
    required DateTime date,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: InputDecorator(
        decoration: InputDecoration(
          labelText: label,
          filled: true,
          fillColor: Colors.white,
          border: const OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(12)),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              '${date.day}/${date.month}/${date.year}',
              style: const TextStyle(fontSize: 16),
            ),
            const Icon(Icons.calendar_today, size: 20),
          ],
        ),
      ),
    );
  }

  void _savePromo() {
    if (_formKey.currentState!.validate()) {
      final promo = Promo(
        id:
            widget.promo?.id ??
            DateTime.now().millisecondsSinceEpoch.toString(),
        name: _nameController.text,
        description: _descController.text.isEmpty ? null : _descController.text,
        type: _selectedType,
        value: double.tryParse(_valueController.text) ?? 0,
        startDate: _startDate,
        endDate: _endDate,
        minimumPurchase: _minPurchaseController.text.isEmpty
            ? null
            : double.tryParse(_minPurchaseController.text),
        maxUsage: _maxUsageController.text.isEmpty
            ? null
            : int.tryParse(_maxUsageController.text),
        isActive: _isActive,
        currentUsage: widget.promo?.currentUsage ?? 0,
      );

      Get.find<PromoController>().savePromo(promo);
      Get.back();
      Get.snackbar(
        'Berhasil',
        widget.promo == null
            ? 'Promo berhasil dibuat'
            : 'Promo berhasil diupdate',
        backgroundColor: POSColors.success,
        colorText: Colors.white,
      );
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descController.dispose();
    _valueController.dispose();
    _minPurchaseController.dispose();
    _maxUsageController.dispose();
    super.dispose();
  }
}
