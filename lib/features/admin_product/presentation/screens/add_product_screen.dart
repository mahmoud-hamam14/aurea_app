import 'dart:io';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
<<<<<<< HEAD
import '../../../../core/theme/themes.dart';
=======
import '../../../../core/theme/app_theme.dart';
>>>>>>> 7ee282b747e296b3e00e877993caedf1a4a9bde0
import '../widgets/add_product_app_bar.dart';
import '../widgets/aurea_text_area.dart';
import '../widgets/aurea_text_field.dart';
import '../widgets/image_drop_zone.dart';
import '../widgets/section_card.dart';
import '../../data/models/product_model.dart';
import '../cubits/product_cubit.dart';
import '../cubits/product_state.dart';
<<<<<<< HEAD
import 'package:nti_ecommerce_team4/generated/l10n.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/theme/app_colors.dart';
=======
import '../../data/date_source/product_service.dart';
>>>>>>> 7ee282b747e296b3e00e877993caedf1a4a9bde0

class AddProductPage extends StatefulWidget {
  const AddProductPage({super.key});
  

  @override
  State<AddProductPage> createState() => _AddProductPageState();
}


class _AddProductPageState extends State<AddProductPage> {
  final sellerId = TextEditingController(text: "d051dbf3-f5d8-410d-0e50-08de06562562");
  final nameEn = TextEditingController();
  final nameAr = TextEditingController();
  final price = TextEditingController();
  final stock = TextEditingController(text: '10');
  final color = TextEditingController(text: 'Gold');
  final descEn = TextEditingController();
  final descAr = TextEditingController();
  final imageUrlController = TextEditingController();

  File? _pickedImage;
  bool _isSaving = false;

  // قائمة صور متنوعة للاستخدام في حالة عدم وجود رابط
  final List<String> _jewelryLibrary = [
    "https://images.unsplash.com/photo-1515562141207-7a88fb7ce338",
    "https://images.unsplash.com/photo-1599643478518-a784e5dc4c8f",
    "https://images.unsplash.com/photo-1601121141461-9d6647bca1ed",
    "https://images.unsplash.com/photo-1617038220319-276d3cfab638",
    "https://images.unsplash.com/photo-1605100804763-247f67b3557e",
    "https://images.unsplash.com/photo-1573408339375-f99b9bb2051c",
    "https://images.unsplash.com/photo-1535632066927-ab7c9ab60908",
  ];

  @override
  void dispose() {
    for (final c in [sellerId, nameEn, nameAr, price, stock, color, descEn, descAr, imageUrlController]) {
      c.dispose();
    }
    super.dispose();
  }

<<<<<<< HEAD
  void _onSavePressed() {
    final s = S.of(context);
    if (nameEn.text.isEmpty || price.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Name and Price are required")));
      return;
    }

    setState(() => _isSaving = true);
    
    // منطق اختيار الصورة:
    // 1. إذا وضع المستخدم رابط يدوياً نستخدمه.
    // 2. إذا لم يضع رابط ولكن اختار صورة من المعرض، نستخدم صورة عشوائية من المكتبة (لأننا لا نملك API لرفع الملفات حالياً).
    // 3. إذا لم يختر شيئاً نستخدم أول صورة.
    
    String finalImageUrl = imageUrlController.text.trim();
    if (finalImageUrl.isEmpty) {
      // هنا نختار صورة مختلفة في كل مرة لضمان التنوع
      finalImageUrl = _jewelryLibrary[Random().nextInt(_jewelryLibrary.length)];
    }
    
    final product = ProductModel(
      sellerId: sellerId.text,
      name: nameEn.text,
      nameArabic: nameAr.text,
      price: int.tryParse(price.text),
      stock: int.tryParse(stock.text),
      color: color.text,
      description: descEn.text,
      descriptionArabic: descAr.text,
      coverPictureUrl: finalImageUrl,
=======
  void _save() {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        backgroundColor: isDark
            ? AppColors.lightSurface
            : AppColors.darkSurface,
        content: Text(
          'Product saved successfully',
          style:
              (isDark
                      ? AppTextStyles.bodyMedium.copyWith(
                          color: AppColors.lightTextPrimary,
                        )
                      : AppTextStyles.bodyMedium.copyWith(
                          color: AppColors.darkTextPrimary,
                        ))
                  .copyWith(fontWeight: FontWeight.w600),
        ),
      ),
>>>>>>> 7ee282b747e296b3e00e877993caedf1a4a9bde0
    );
    
    context.read<ProductCubit>().addProduct(product);
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final s = S.of(context);

<<<<<<< HEAD
    return BlocListener<ProductCubit, ProductState>(
      listener: (context, state) {
        if (state is ProductLoaded) {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(s.productAdded), backgroundColor: Colors.green));
          Navigator.pop(context);
        } else if (state is ProductError) {
          setState(() => _isSaving = false);
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.message), backgroundColor: Colors.red));
        }
      },
=======
    return BlocProvider(
      create: (context) => ProductCubit(ProductService())..loadProducts(),
>>>>>>> 7ee282b747e296b3e00e877993caedf1a4a9bde0
      child: Scaffold(
        body: SafeArea(
          child: Column(
            children: [
              AddProductAppBar(onClose: () => Navigator.maybePop(context)),
              Expanded(
<<<<<<< HEAD
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final bool isWide = constraints.maxWidth > 900;
                    return SingleChildScrollView(
                      padding: const EdgeInsets.all(20),
                      child: Center(
                        child: Container(
                          constraints: const BoxConstraints(maxWidth: 900),
                          child: Column(
                            children: [
                              SectionCard(
                                title: 'Product Image Source',
                                child: Column(
                                  children: [
                                    AureaTextField(
                                      label: 'Image URL (Optional)',
                                      hint: 'https://...',
                                      controller: imageUrlController,
                                      suffix: 'URL',
                                    ),
                                    const Padding(
                                      padding: EdgeInsets.symmetric(vertical: 12),
                                      child: Text("OR", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey)),
                                    ),
                                    ImageDropzone(
                                      onImagePicked: (file) {
                                        setState(() => _pickedImage = file);
                                      },
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 16),
                              _buildForm(isDark, s),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
=======
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SectionCard(
                        title: 'Product Image',
                        child: ImageDropzone(),
                      ),
                      const SizedBox(height: 16),
                      SectionCard(
                        title: 'Basic Information',
                        child: Column(
                          children: [
                            AureaTextField(
                              label: 'Seller ID',
                              hint: 'e.g. d051dbf3...',
                              controller: sellerId,
                            ),
                            const SizedBox(height: 14),
                            AureaTextField(
                              label: 'Product Name',
                              hint: 'e.g. Aurelia...',
                              controller: nameEn,
                            ),
                            const SizedBox(height: 14),
                            AureaTextField(
                              label: 'Product Name (Arabic)',
                              hint: 'اسم المنتج',
                              controller: nameAr,
                              rtl: true,
                            ),
                            const SizedBox(height: 14),
                            AureaTextField(
                              label: 'Price (SAR)',
                              hint: '0.00',
                              controller: price,
                              keyboardType: const TextInputType.numberWithOptions(
                                decimal: true,
                              ),
                              suffix: 'SAR',
                            ),
                            const SizedBox(height: 14),
                            AureaTextField(
                              label: 'Stock',
                              hint: '1',
                              controller: stock,
                              keyboardType: TextInputType.number,
                            ),
                            const SizedBox(height: 14),
                            AureaTextField(
                              label: 'Color',
                              hint: 'e.g. 18K Yellow Gold',
                              controller: color,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),
                      SectionCard(
                        title: 'Product Narrative',
                        child: Column(
                          children: [
                            AureaTextArea(
                              label: 'Description',
                              hint: 'Describe the craftsmanship...',
                              controller: descEn,
                            ),
                            const SizedBox(height: 14),
                            AureaTextArea(
                              label: 'Description (Arabic)',
                              hint: 'وصف المنتج...',
                              controller: descAr,
                              rtl: true,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 24),
                      SizedBox(
                        width: double.infinity,
                        height: 52,
                        child: ElevatedButton(
                          onPressed: ()async {
                            final product = ProductModel(
                              sellerId: sellerId.text,
                              name: nameEn.text,
                              nameArabic: nameAr.text,
                              price: int.tryParse(price.text),
                              stock: int.tryParse(stock.text),
                              color: color.text,
                              description: descEn.text,
                              descriptionArabic: descAr.text,
                            );
                           await context.read<ProductCubit>().addProduct(product);
                            context.read<ProductCubit>().loadProducts();
                            _save();
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.gold,
                            foregroundColor: isDark
                                ? AppColors.darkBackground
                                : AppColors.white,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                          child: Text(
                            'Save Product',
                            style: AppTextStyles.buttonText.copyWith(
                              color: isDark
                                  ? AppColors.darkBackground
                                  : AppColors.white,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
>>>>>>> 7ee282b747e296b3e00e877993caedf1a4a9bde0
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
<<<<<<< HEAD

  Widget _buildForm(bool isDark, S s) {
    return Column(
      children: [
        SectionCard(
          title: 'Product Information',
          child: Column(
            children: [
              AureaTextField(label: s.productName, hint: 'e.g. Aurelia...', controller: nameEn),
              const SizedBox(height: 14),
              AureaTextField(label: s.arabicName, hint: 'اسم المنتج', controller: nameAr, rtl: true),
              const SizedBox(height: 14),
              AureaTextField(label: '${s.price} (SAR)', hint: '0.00', controller: price, keyboardType: TextInputType.number, suffix: 'SAR'),
              const SizedBox(height: 14),
              AureaTextField(label: s.stock, hint: '1', controller: stock, keyboardType: TextInputType.number),
              const SizedBox(height: 14),
              AureaTextField(label: s.color, hint: 'e.g. 18K Yellow Gold', controller: color),
            ],
          ),
        ),
        const SizedBox(height: 16),
        SectionCard(
          title: s.description,
          child: Column(
            children: [
              AureaTextArea(label: s.description, hint: 'Describe the craftsmanship...', controller: descEn),
              const SizedBox(height: 14),
              AureaTextArea(label: s.arabicDescription, hint: 'وصف المنتج...', controller: descAr, rtl: true),
            ],
          ),
        ),
        const SizedBox(height: 24),
        SizedBox(
          width: double.infinity,
          height: 52,
          child: ElevatedButton(
            onPressed: _isSaving ? null : _onSavePressed,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.gold,
              disabledBackgroundColor: AppColors.gold.withOpacity(0.5),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
            ),
            child: _isSaving 
              ? const SizedBox(height: 24, width: 24, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
              : Text(s.saveProduct, style: AppTextStyles.buttonText.copyWith(color: isDark ? AppColors.darkBackground : AppColors.white)),
          ),
        ),
      ],
    );
  }
}
=======
}
>>>>>>> 7ee282b747e296b3e00e877993caedf1a4a9bde0
