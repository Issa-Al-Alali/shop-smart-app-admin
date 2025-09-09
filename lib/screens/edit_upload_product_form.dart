import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shopsmart_admin_ar/consts/app_constants.dart';
import 'package:shopsmart_admin_ar/models/product_model.dart';
import 'package:shopsmart_admin_ar/screens/loading_manager.dart';
import 'package:shopsmart_admin_ar/services/my_app_method.dart';
import 'package:shopsmart_admin_ar/widgets/subtitle_text.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:uuid/uuid.dart';
import '../consts/my_validators.dart';
import '../widgets/title_text.dart'; // Ensure this is styled to fit the new theme

class EditOrUploadProductScreen extends StatefulWidget {
  static const routeName = '/EditOrUploadProductScreen';

  const EditOrUploadProductScreen({
    super.key,
    this.productModel,
  });
  final ProductModel? productModel;
  @override
  State<EditOrUploadProductScreen> createState() =>
      _EditOrUploadProductScreenState();
}

class _EditOrUploadProductScreenState extends State<EditOrUploadProductScreen> {
  final _formKey = GlobalKey<FormState>();
  XFile? _pickedImage;
  bool isEditing = false;
  String? productNetworkImage;

  late TextEditingController _titleController,
      _priceController,
      _descriptionController,
      _quantityController;
  String? _categoryValue;
  bool _isLoading = false;
  String? productImageUrl;

  @override
  void initState() {
    if (widget.productModel != null) {
      isEditing = true;
      productNetworkImage = widget.productModel!.productImage;
      _categoryValue = widget.productModel!.productCategory;
    }
    _titleController =
        TextEditingController(text: widget.productModel?.productTitle);
    _priceController =
        TextEditingController(text: widget.productModel?.productPrice);
    _descriptionController =
        TextEditingController(text: widget.productModel?.productDescription);
    _quantityController =
        TextEditingController(text: widget.productModel?.productQuantity);

    super.initState();
  }

  @override
  void dispose() {
    _titleController.dispose();
    _priceController.dispose();
    _descriptionController.dispose();
    _quantityController.dispose();
    super.dispose();
  }

  void clearForm() {
    setState(() {
      _titleController.clear();
      _priceController.clear();
      _descriptionController.clear();
      _quantityController.clear();
      _categoryValue = null; // Also clear category selection
      _pickedImage = null; // Clear picked image
      productNetworkImage = null; // Clear network image
    });
  }

  void removePickedImage() {
    setState(() {
      _pickedImage = null;
      productNetworkImage = null;
    });
  }

  Future<void> _uploadProduct() async {
    final isValid = _formKey.currentState!.validate();
    FocusScope.of(context).unfocus();
    if (_pickedImage == null) {
      MyAppMethods.showErrorORWarningDialog(
          context: context,
          subtitle: "Make sure to pick an image",
          fct: () {});
      return;
    }
    if (_categoryValue == null) {
      MyAppMethods.showErrorORWarningDialog(
        context: context,
        subtitle: "Please select a category",
        fct: () {},
      );
      return;
    }
    if (isValid) {
      _formKey.currentState!.save();
      try {
        setState(() {
          _isLoading = true;
        });
        final productID = const Uuid().v4();
        if (_pickedImage != null) {
          final ref = FirebaseStorage.instanceFor(
            bucket: "gs://shopsmart-146dc.appspot.com",
          )
              .ref()
              .child("productsImages")
              .child("$productID.jpg");
          await ref.putFile(File(_pickedImage!.path));
          productImageUrl = await ref.getDownloadURL();
        }
        await FirebaseFirestore.instance.collection("products").doc(productID).set({
          'productId': productID,
          'productTitle': _titleController.text,
          'productPrice': _priceController.text,
          'productImage': productImageUrl,
          'productCategory': _categoryValue,
          'productDescription': _descriptionController.text,
          'productQuantity': _quantityController.text,
          'createdAt': Timestamp.now(),
        });
        Fluttertoast.showToast(
          msg: "Product Added Successfully!",
          toastLength: Toast.LENGTH_SHORT,
          backgroundColor: Theme.of(context).colorScheme.primary, // Use theme color
          textColor: Theme.of(context).colorScheme.onPrimary, // Use theme color
        );
        if (!mounted) return;
        await MyAppMethods.showErrorORWarningDialog(
            isError: false,
            context: context,
            subtitle: "Product added. Do you want to clear the form?",
            fct: () {
              clearForm();
            });
      } on FirebaseException catch (error) {
        await MyAppMethods.showErrorORWarningDialog(
            context: context,
            subtitle: "An Error Occurred: ${error.message}",
            fct: () {});
      } catch (error) {
        await MyAppMethods.showErrorORWarningDialog(
            context: context,
            subtitle: "An unexpected Error Occurred: $error",
            fct: () {});
      } finally {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  Future<void> _editProduct() async {
    final isValid = _formKey.currentState!.validate();
    FocusScope.of(context).unfocus();
    if (_pickedImage == null && productNetworkImage == null) {
      MyAppMethods.showErrorORWarningDialog(
        context: context,
        subtitle: "Please pick an image for the product",
        fct: () {},
      );
      return;
    }
    if (_categoryValue == null) {
      MyAppMethods.showErrorORWarningDialog(
        context: context,
        subtitle: "Please select a category",
        fct: () {},
      );
      return;
    }
    if (isValid) {
      _formKey.currentState!.save();
      try {
        setState(() {
          _isLoading = true;
        });
        if (_pickedImage != null) {
          final ref = FirebaseStorage.instanceFor(
            bucket: "gs://shopsmart-146dc.appspot.com",
          )
              .ref()
              .child("productsImages")
              .child("${widget.productModel!.productId}.jpg");
          await ref.putFile(File(_pickedImage!.path));
          productImageUrl = await ref.getDownloadURL();
        }
        await FirebaseFirestore.instance
            .collection("products")
            .doc(widget.productModel!.productId)
            .update({
          'productId': widget.productModel!.productId,
          'productTitle': _titleController.text,
          'productPrice': _priceController.text,
          'productImage': productImageUrl ?? productNetworkImage,
          'productCategory': _categoryValue,
          'productDescription': _descriptionController.text,
          'productQuantity': _quantityController.text,
          'createdAt': widget.productModel!.createdAt, // Keep original creation date
        });
        Fluttertoast.showToast(
          msg: "Product Edited Successfully!",
          toastLength: Toast.LENGTH_SHORT,
          backgroundColor: Theme.of(context).colorScheme.primary,
          textColor: Theme.of(context).colorScheme.onPrimary,
        );
        if (!mounted) return;
        await MyAppMethods.showErrorORWarningDialog(
            isError: false,
            context: context,
            subtitle: "Product updated. Do you want to clear the form?",
            fct: () {
              clearForm();
            });
      } on FirebaseException catch (error) {
        await MyAppMethods.showErrorORWarningDialog(
            context: context,
            subtitle: "An Error Occurred: ${error.message}",
            fct: () {});
      } catch (error) {
        await MyAppMethods.showErrorORWarningDialog(
            context: context,
            subtitle: "An unexpected Error Occurred: $error",
            fct: () {});
      } finally {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  Future<void> localImagePicker() async {
    final ImagePicker picker = ImagePicker();
    await MyAppMethods.imagePickerDialog(
      context: context,
      cameraFCT: () async {
        _pickedImage = await picker.pickImage(source: ImageSource.camera);
        setState(() {
          productNetworkImage = null; // Clear network image if new local is picked
        });
      },
      galleryFCT: () async {
        _pickedImage = await picker.pickImage(source: ImageSource.gallery);
        setState(() {
          productNetworkImage = null; // Clear network image if new local is picked
        });
      },
      removeFCT: () {
        removePickedImage(); // Use existing method to clear all image states
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final theme = Theme.of(context);

    return LoadingManager(
      isLoading: _isLoading,
      child: GestureDetector(
        onTap: () {
          FocusScope.of(context).unfocus(); // Dismiss keyboard on tap outside
        },
        child: Scaffold(
          appBar: AppBar(
            centerTitle: true,
            title: TitlesTextWidget(
              label: isEditing ? "Edit Product" : "Upload New Product", // Dynamic title
              fontSize: 22,
            ),
            // Optional: Add a clear button in the app bar if it makes sense here
            actions: [
              if (isEditing) // Show clear only in edit mode, or if _pickedImage is not null
                IconButton(
                  onPressed: () {
                    MyAppMethods.showErrorORWarningDialog(
                      context: context,
                      subtitle: "Are you sure you want to clear all fields?",
                      fct: clearForm,
                      isError: false,
                    );
                  },
                  icon: const Icon(Icons.refresh_rounded), // Refresh icon for clear
                  tooltip: 'Clear Form',
                  color: theme.colorScheme.onSurface,
                ),
            ],
          ),
          body: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24.0), // Consistent, generous padding
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start, // Align content to start
                  children: [
                    // --- Product Image Section ---
                    Center(
                      child: Stack(
                        children: [
                          if (isEditing && productNetworkImage != null)
                            ClipRRect(
                              borderRadius: BorderRadius.circular(16),
                              child: Image.network(
                                productNetworkImage!,
                                height: size.width * 0.6, // Larger image area
                                width: size.width * 0.7,
                                fit: BoxFit.cover, // Ensures image covers the space
                                alignment: Alignment.center,
                              ),
                            )
                          else if (_pickedImage == null)
                            InkWell(
                              onTap: localImagePicker,
                              borderRadius: BorderRadius.circular(16),
                              child: DottedBorder(
                                borderType: BorderType.RRect,
                                radius: const Radius.circular(16),
                                dashPattern: const [8, 4], // More dashes for modern look
                                strokeWidth: 2,
                                color: theme.colorScheme.primary, // Use theme color for border
                                child: Container(
                                  width: size.width * 0.7, // Consistent width
                                  height: size.width * 0.6,
                                  alignment: Alignment.center,
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(
                                        Icons.add_photo_alternate_rounded, // Friendlier icon
                                        size: 60,
                                        color: theme.colorScheme.primary.withOpacity(0.7),
                                      ),
                                      const SizedBox(height: 12),
                                      Text(
                                        "Tap to Add Product Image",
                                        style: theme.textTheme.titleMedium?.copyWith(
                                          color: theme.colorScheme.onSurface.withOpacity(0.8),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            )
                          else // _pickedImage is not null
                            ClipRRect(
                              borderRadius: BorderRadius.circular(16),
                              child: Image.file(
                                File(_pickedImage!.path),
                                height: size.width * 0.6,
                                width: size.width * 0.7,
                                fit: BoxFit.cover,
                                alignment: Alignment.center,
                              ),
                            ),
                          // Remove image button always visible if an image exists
                          if (_pickedImage != null || productNetworkImage != null)
                            Positioned(
                              top: 8,
                              right: 8,
                              child: GestureDetector(
                                onTap: () {
                                  MyAppMethods.showErrorORWarningDialog(
                                    context: context,
                                    subtitle: "Are you sure you want to remove the image?",
                                    fct: removePickedImage,
                                    isError: false,
                                  );
                                },
                                child: Container(
                                  padding: const EdgeInsets.all(4),
                                  decoration: BoxDecoration(
                                    color: theme.colorScheme.error.withOpacity(0.9),
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Icon(Icons.close_rounded, color: Colors.white, size: 20),
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                    if (_pickedImage != null || productNetworkImage != null)
                      Align(
                        alignment: Alignment.center,
                        child: TextButton.icon(
                          onPressed: localImagePicker,
                          icon: const Icon(Icons.edit_rounded),
                          label: const Text("Change Image"),
                        ),
                      ),
                    const SizedBox(height: 32), // More space after image

                    // --- Category Dropdown ---
                    InputDecorator(
                      decoration: InputDecoration(
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide(color: theme.colorScheme.onSurface.withOpacity(0.5)),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide(color: theme.colorScheme.onSurface.withOpacity(0.3)),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide(color: theme.colorScheme.primary, width: 2),
                        ),
                        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      ),
                      isEmpty: _categoryValue == null,
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton<String>(
                          value: _categoryValue,
                          hint: Text(
                            "Select Category",
                            style: theme.inputDecorationTheme.hintStyle,
                          ),
                          isExpanded: true, // Make dropdown expand fully
                          items: AppConstants.categoriesDropDownList!
                              .map((category) => DropdownMenuItem<String>(
                            value: category.value,
                            child: Text(category.value!),
                          ))
                              .toList(),
                          onChanged: (String? value) {
                            setState(() {
                              _categoryValue = value;
                            });
                          },
                          // Style dropdown items
                          dropdownColor: theme.cardColor,
                          style: theme.textTheme.bodyLarge?.copyWith(
                            color: theme.colorScheme.onSurface,
                          ),
                          icon: Icon(
                            Icons.keyboard_arrow_down_rounded,
                            color: theme.colorScheme.onSurface.withOpacity(0.6),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 24), // Space after category

                    // --- Product Details Form ---
                    TextFormField(
                      controller: _titleController,
                      key: const ValueKey('Title'),
                      maxLength: 80,
                      minLines: 1,
                      maxLines: 2,
                      keyboardType: TextInputType.multiline,
                      textInputAction: TextInputAction.next, // Go to next field
                      decoration: const InputDecoration(
                        labelText: 'Product Title', // Use labelText for floating label
                        hintText: 'e.g., Elegant Summer Dress',
                      ),
                      validator: (value) {
                        return MyValidators.uploadProdTexts(
                          value: value,
                          toBeReturnedString: "Please enter a valid title",
                        );
                      },
                    ),
                    const SizedBox(height: 16), // Consistent spacing
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start, // Align to top for multi-line inputs
                      children: [
                        Flexible(
                          flex: 1,
                          child: TextFormField(
                            controller: _priceController,
                            key: const ValueKey('Price \$'),
                            keyboardType:
                            const TextInputType.numberWithOptions(decimal: true), // Allow decimals
                            inputFormatters: <TextInputFormatter>[
                              FilteringTextInputFormatter.allow(
                                RegExp(r'^\d*\.?\d{0,2}'), // Allow only numbers and max 2 decimal places
                              ),
                            ],
                            decoration: InputDecoration(
                              labelText: 'Price',
                              hintText: 'e.g., 29.99',
                              prefixText: '\$ ', // Simpler prefix
                              prefixStyle: theme.textTheme.titleMedium?.copyWith(
                                color: theme.colorScheme.primary, // Blue prefix
                              ),
                            ),
                            validator: (value) {
                              return MyValidators.uploadProdTexts(
                                value: value,
                                toBeReturnedString: "Price is missing",
                              );
                            },
                          ),
                        ),
                        const SizedBox(
                          width: 16, // Consistent spacing
                        ),
                        Flexible(
                          flex: 1,
                          child: TextFormField(
                            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                            controller: _quantityController,
                            keyboardType: TextInputType.number,
                            key: const ValueKey('Quantity'),
                            decoration: const InputDecoration(
                              labelText: 'Quantity',
                              hintText: 'e.g., 50',
                            ),
                            validator: (value) {
                              return MyValidators.uploadProdTexts(
                                value: value,
                                toBeReturnedString: "Quantity is missing",
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      key: const ValueKey('Description'),
                      controller: _descriptionController,
                      minLines: 4, // Slightly fewer min lines for better initial view
                      maxLines: 6, // Reduced max lines to keep form compact
                      maxLength: 1000,
                      textCapitalization: TextCapitalization.sentences,
                      decoration: const InputDecoration(
                        labelText: 'Product Description',
                        hintText: 'Provide a detailed description of the product...',
                        alignLabelWithHint: true, // Align label with hint for multiline
                      ),
                      validator: (value) {
                        return MyValidators.uploadProdTexts(
                          value: value,
                          toBeReturnedString: "Description is missing",
                        );
                      },
                    ),
                    const SizedBox(
                      height: kBottomNavigationBarHeight + 20, // More space for bottom sheet
                    )
                  ],
                ),
              ),
            ),
          ),
          // --- Bottom Action Bar ---
          bottomNavigationBar: Container(
            padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 12.0),
            decoration: BoxDecoration(
              color: theme.scaffoldBackgroundColor, // Background matches scaffold
              boxShadow: [
                BoxShadow(
                  color: theme.colorScheme.onSurface.withOpacity(0.1),
                  blurRadius: 10,
                  offset: const Offset(0, -5), // Shadow above the bar
                ),
              ],
              borderRadius: const BorderRadius.vertical(top: Radius.circular(20)), // Rounded top corners
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(
                      foregroundColor: theme.colorScheme.error, // Red for clear
                      side: BorderSide(color: theme.colorScheme.error, width: 1.5),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    icon: const Icon(Icons.clear_all_rounded),
                    label: Text(
                      "Clear",
                      style: theme.textTheme.labelLarge?.copyWith(
                        color: theme.colorScheme.error,
                      ),
                    ),
                    onPressed: () {
                      MyAppMethods.showErrorORWarningDialog(
                        context: context,
                        subtitle: "Are you sure you want to clear all fields?",
                        fct: clearForm,
                        isError: false,
                      );
                    },
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      foregroundColor: Colors.white, // Text color for button
                      backgroundColor: theme.colorScheme.primary, // Primary for action
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    icon: Icon(isEditing ? Icons.save_rounded : Icons.cloud_upload_rounded), // Dynamic icon
                    label: Text(
                      isEditing ? "Save Changes" : "Upload Product", // Dynamic label
                      style: theme.textTheme.labelLarge?.copyWith(color: Colors.white),
                    ),
                    onPressed: () {
                      if (isEditing) {
                        _editProduct();
                      } else {
                        _uploadProduct();
                      }
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}