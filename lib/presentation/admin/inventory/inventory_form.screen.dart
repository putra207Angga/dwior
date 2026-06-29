import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:dwior/infrastructure/theme/colors.dart';
import 'package:dwior/presentation/admin/controllers/admin.controller.dart';
import 'package:dwior/domain/core/models/main.models.dart';

class InventoryFormScreen extends StatefulWidget {
  final InventoryItem? item;
  const InventoryFormScreen({super.key, this.item});

  @override
  State<InventoryFormScreen> createState() => _InventoryFormScreenState();
}

class _InventoryFormScreenState extends State<InventoryFormScreen> {
  final AdminController controller = Get.find<AdminController>();
  final _formKey = GlobalKey<FormState>();

  late TextEditingController _nameController;
  late TextEditingController _skuController;
  late TextEditingController _categoryController;
  late TextEditingController _stockController;
  late TextEditingController _unitController;
  late TextEditingController _costPriceController;
  late TextEditingController _sellingPriceController;
  late TextEditingController _thresholdController;
  late String _selectedIndustry;
  final Map<String, TextEditingController> _metadataControllers = {};

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.item?.name ?? "");
    _skuController = TextEditingController(text: widget.item?.sku ?? "");
    _categoryController = TextEditingController(
      text: widget.item?.category ?? "Umum",
    );
    _stockController = TextEditingController(
      text: widget.item?.stock.toString() ?? "0",
    );
    _unitController = TextEditingController(text: widget.item?.unit ?? "pcs");
    _costPriceController = TextEditingController(
      text: widget.item?.costPrice.toString() ?? "0",
    );
    _sellingPriceController = TextEditingController(
      text: widget.item?.sellingPrice.toString() ?? "0",
    );
    _thresholdController = TextEditingController(
      text: widget.item?.threshold.toString() ?? "5",
    );
    _selectedIndustry = widget.item?.industry ?? "retail";
    _initMetadataControllers();
  }

  void _initMetadataControllers() {
    _metadataControllers.clear();
    final metadata = widget.item?.metadata ?? {};
    if (_selectedIndustry == "cafe") {
      _metadataControllers["expired_date"] = TextEditingController(
        text: metadata["expired_date"] ?? "",
      );
      _metadataControllers["origin"] = TextEditingController(
        text: metadata["origin"] ?? "",
      );
    } else if (_selectedIndustry == "showroom") {
      _metadataControllers["year"] = TextEditingController(
        text: metadata["year"] ?? "",
      );
      _metadataControllers["transmission"] = TextEditingController(
        text: metadata["transmission"] ?? "",
      );
      _metadataControllers["mileage"] = TextEditingController(
        text: metadata["mileage"] ?? "",
      );
      _metadataControllers["plate_number"] = TextEditingController(
        text: metadata["plate_number"] ?? "",
      );
    } else if (_selectedIndustry == "umkm") {
      _metadataControllers["production_date"] = TextEditingController(
        text: metadata["production_date"] ?? "",
      );
      _metadataControllers["permit_number"] = TextEditingController(
        text: metadata["permit_number"] ?? "",
      );
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _skuController.dispose();
    _categoryController.dispose();
    _stockController.dispose();
    _unitController.dispose();
    _costPriceController.dispose();
    _sellingPriceController.dispose();
    _thresholdController.dispose();
    for (var controller in _metadataControllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  void _save() {
    if (_formKey.currentState!.validate()) {
      final name = _nameController.text;
      final category = _categoryController.text;
      final stock = double.tryParse(_stockController.text) ?? 0;
      final unit = _unitController.text;
      final sku = _skuController.text;
      final costPrice = double.tryParse(_costPriceController.text) ?? 0;
      final sellingPrice = double.tryParse(_sellingPriceController.text) ?? 0;
      final threshold = double.tryParse(_thresholdController.text) ?? 5;

      final Map<String, dynamic> metadata = {};
      _metadataControllers.forEach((key, controller) {
        if (controller.text.isNotEmpty) {
          metadata[key] = controller.text;
        }
      });

      if (widget.item == null) {
        controller.addInventoryItem(
          name: name,
          category: category,
          stock: stock,
          unit: unit,
          sku: sku.isEmpty ? null : sku,
          costPrice: costPrice,
          sellingPrice: sellingPrice,
          threshold: threshold,
          industry: _selectedIndustry,
          metadata: metadata,
        );
      } else {
        // Update logic
        final updated = widget.item!.copyWith(
          name: name,
          category: category,
          stock: stock,
          unit: unit,
          sku: sku.isEmpty ? null : sku,
          costPrice: costPrice,
          sellingPrice: sellingPrice,
          threshold: threshold,
          industry: _selectedIndustry,
          metadata: metadata,
        );
        final index = controller.inventory.indexOf(widget.item!);
        if (index != -1) {
          controller.inventory[index] = updated;
        }
      }
      Get.back();
      HapticFeedback.heavyImpact();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: POSColors.background,
      appBar: AppBar(
        title: Text(widget.item == null ? "Tambah Item Baru" : "Edit Item"),
        backgroundColor: Colors.white,
        foregroundColor: POSColors.textPrimary,
        elevation: 0,
        actions: [
          TextButton(
            onPressed: _save,
            child: const Text(
              "SIMPAN",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(width: 16),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildIndustrySelector(),
              const SizedBox(height: 32),
              _buildSectionTitle("Informasi Utama"),
              _buildTextField(
                _nameController,
                "Nama Item Binis",
                Icons.inventory_2_rounded,
                validator: (v) => v!.isEmpty ? "Nama wajib diisi" : null,
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: _buildTextField(
                      _skuController,
                      "SKU / Barcode",
                      Icons.qr_code_rounded,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: _buildTextField(
                      _categoryController,
                      "Kategori",
                      Icons.category_rounded,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 32),
              _buildSectionTitle("Stok & Satuan"),
              Row(
                children: [
                  Expanded(
                    child: _buildTextField(
                      _stockController,
                      "Stok Saat Ini",
                      Icons.numbers_rounded,
                      keyboardType: TextInputType.number,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: _buildTextField(
                      _unitController,
                      "Satuan (kg, pcs, L)",
                      Icons.straighten_rounded,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              _buildTextField(
                _thresholdController,
                "Ambangan Stok Rendah (Alert)",
                Icons.warning_amber_rounded,
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 32),
              _buildSectionTitle("Harga & Keuangan"),
              Row(
                children: [
                  Expanded(
                    child: _buildTextField(
                      _costPriceController,
                      "Harga Beli (Modal)",
                      Icons.account_balance_wallet_rounded,
                      keyboardType: TextInputType.number,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: _buildTextField(
                      _sellingPriceController,
                      "Harga Jual",
                      Icons.payments_rounded,
                      keyboardType: TextInputType.number,
                    ),
                  ),
                ],
              ),
              _buildIndustrySpecificFields(),
              const SizedBox(height: 48),
              if (widget.item != null)
                Center(
                  child: TextButton.icon(
                    onPressed: () {
                      controller.removeInventoryItem(widget.item!);
                      Get.back();
                    },
                    icon: const Icon(Icons.delete_outline, color: Colors.red),
                    label: const Text(
                      "Hapus Item",
                      style: TextStyle(color: Colors.red),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildIndustrySelector() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle("Jenis Industri"),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: POSColors.glassShadow,
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: _selectedIndustry,
              isExpanded: true,
              items: const [
                DropdownMenuItem(
                  value: "retail",
                  child: Text("Toko Retail / Umum"),
                ),
                DropdownMenuItem(
                  value: "cafe",
                  child: Text("Kafe / Restaurant"),
                ),
                DropdownMenuItem(
                  value: "showroom",
                  child: Text("Showroom Kendaraan"),
                ),
                DropdownMenuItem(
                  value: "umkm",
                  child: Text("UMKM / Home Industry"),
                ),
              ],
              onChanged: (v) {
                if (v != null) {
                  setState(() {
                    _selectedIndustry = v;
                    _initMetadataControllers();
                  });
                }
              },
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildIndustrySpecificFields() {
    if (_selectedIndustry == "retail") return const SizedBox();

    List<Widget> fields = [];
    String title = "";

    if (_selectedIndustry == "cafe") {
      title = "Detail Kuliner";
      fields = [
        _buildTextField(
          _metadataControllers["expired_date"]!,
          "Tanggal Kadaluarsa",
          Icons.event_note_rounded,
        ),
        const SizedBox(height: 16),
        _buildTextField(
          _metadataControllers["origin"]!,
          "Asal / Batch",
          Icons.location_on_rounded,
        ),
      ];
    } else if (_selectedIndustry == "showroom") {
      title = "Spesifikasi Kendaraan";
      fields = [
        Row(
          children: [
            Expanded(
              child: _buildTextField(
                _metadataControllers["year"]!,
                "Tahun",
                Icons.calendar_today_rounded,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: _buildTextField(
                _metadataControllers["transmission"]!,
                "Transmisi",
                Icons.settings_input_component_rounded,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        _buildTextField(
          _metadataControllers["mileage"]!,
          "Kilometer",
          Icons.speed_rounded,
        ),
        const SizedBox(height: 16),
        _buildTextField(
          _metadataControllers["plate_number"]!,
          "Nomor Polisi",
          Icons.pin_rounded,
        ),
      ];
    } else if (_selectedIndustry == "umkm") {
      title = "Detail Produksi";
      fields = [
        _buildTextField(
          _metadataControllers["production_date"]!,
          "Tanggal Produksi",
          Icons.factory_rounded,
        ),
        const SizedBox(height: 16),
        _buildTextField(
          _metadataControllers["permit_number"]!,
          "Nomor Izin (P-IRT/BPOM)",
          Icons.verified_user_rounded,
        ),
      ];
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 32),
        _buildSectionTitle(title),
        ...fields,
      ],
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Text(
        title.toUpperCase(),
        style: const TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w900,
          color: POSColors.textSubtle,
          letterSpacing: 1.5,
        ),
      ),
    );
  }

  Widget _buildTextField(
    TextEditingController controller,
    String label,
    IconData icon, {
    TextInputType? keyboardType,
    String? Function(String?)? validator,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: POSColors.glassShadow,
      ),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        validator: validator,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon, size: 20, color: POSColors.primary),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide.none,
          ),
          filled: true,
          fillColor: Colors.transparent,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 16,
          ),
        ),
      ),
    );
  }
}
