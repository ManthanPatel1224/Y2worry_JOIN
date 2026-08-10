import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../../../core/theme/app_colors.dart';
import '../../../../../../core/utils/app_size.dart';
import '../../../../../../widgets/custom_text_field.dart';

class Step3Bank extends StatefulWidget {
  const Step3Bank({super.key});

  @override
  State<Step3Bank> createState() => Step3BankState();
}

class Step3BankState extends State<Step3Bank> {
  // ==================================================
  // Controllers
  // ==================================================

  late final TextEditingController _accountHolderController;
  late final TextEditingController _accountNumberController;
  late final TextEditingController _ifscController;
  late final TextEditingController _upiController;

  // ==================================================
  // Focus Nodes
  // ==================================================

  late final FocusNode _accountHolderFocusNode;
  late final FocusNode _accountNumberFocusNode;
  late final FocusNode _ifscFocusNode;
  late final FocusNode _upiFocusNode;

  // ==================================================
  // Errors
  // ==================================================

  String? _accountHolderError;
  String? _accountNumberError;
  String? _ifscError;
  String? _upiError;
  String? _documentError;

  // ==================================================
  // Documents
  // ==================================================

  XFile? _governmentId;
  XFile? _professionalLicense;
  XFile? _degreeCertificate;
  XFile? _noc;
  XFile? _selfie;

  // ==================================================
  // Picker
  // ==================================================

  final ImagePicker _imagePicker = ImagePicker();

  // ==================================================
  // Lifecycle
  // ==================================================

  @override
  void initState() {
    super.initState();

    // --------------------------------------------------
    // Controllers
    // --------------------------------------------------

    _accountHolderController = TextEditingController();
    _accountNumberController = TextEditingController();
    _ifscController = TextEditingController();
    _upiController = TextEditingController();

    // --------------------------------------------------
    // Focus Nodes
    // --------------------------------------------------

    _accountHolderFocusNode = FocusNode();
    _accountNumberFocusNode = FocusNode();
    _ifscFocusNode = FocusNode();
    _upiFocusNode = FocusNode();

    // --------------------------------------------------
    // Inline Validation Listeners
    // --------------------------------------------------

    _accountHolderController.addListener(_clearAccountHolderError);

    _accountNumberController.addListener(_clearAccountNumberError);

    _ifscController.addListener(_clearIfscError);

    _upiController.addListener(_clearUpiError);

    // --------------------------------------------------
    // Focus Listeners
    // --------------------------------------------------

    _accountHolderFocusNode.addListener(_handleFocusChange);

    _accountNumberFocusNode.addListener(_handleFocusChange);

    _ifscFocusNode.addListener(_handleFocusChange);

    _upiFocusNode.addListener(_handleFocusChange);
  }

  @override
  void dispose() {
    // --------------------------------------------------
    // Controllers
    // --------------------------------------------------

    _accountHolderController
      ..removeListener(_clearAccountHolderError)
      ..dispose();

    _accountNumberController
      ..removeListener(_clearAccountNumberError)
      ..dispose();

    _ifscController
      ..removeListener(_clearIfscError)
      ..dispose();

    _upiController
      ..removeListener(_clearUpiError)
      ..dispose();

    // --------------------------------------------------
    // Focus Nodes
    // --------------------------------------------------

    _accountHolderFocusNode
      ..removeListener(_handleFocusChange)
      ..dispose();

    _accountNumberFocusNode
      ..removeListener(_handleFocusChange)
      ..dispose();

    _ifscFocusNode
      ..removeListener(_handleFocusChange)
      ..dispose();

    _upiFocusNode
      ..removeListener(_handleFocusChange)
      ..dispose();

    super.dispose();
  }

  // ==================================================
  // Focus / Keyboard Handling
  // ==================================================

  void _handleFocusChange() {
    if (!mounted) {
      return;
    }

    FocusNode? focusedNode;

    if (_accountHolderFocusNode.hasFocus) {
      focusedNode = _accountHolderFocusNode;
    } else if (_accountNumberFocusNode.hasFocus) {
      focusedNode = _accountNumberFocusNode;
    } else if (_ifscFocusNode.hasFocus) {
      focusedNode = _ifscFocusNode;
    } else if (_upiFocusNode.hasFocus) {
      focusedNode = _upiFocusNode;
    }

    if (focusedNode == null) {
      return;
    }

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !focusedNode!.hasFocus) {
        return;
      }

      final fieldContext = focusedNode.context;

      if (fieldContext == null) {
        return;
      }

      Scrollable.ensureVisible(
        fieldContext,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
        alignment: 0.15,
        alignmentPolicy: ScrollPositionAlignmentPolicy.explicit,
      );
    });
  }

  // ==================================================
  // Inline Error Handling
  // ==================================================

  void _clearAccountHolderError() {
    if (_accountHolderError == null) {
      return;
    }

    final value = _accountHolderController.text.trim();

    final isValid =
        value.length >= 2 && RegExp(r"^[a-zA-Z][a-zA-Z .'-]*$").hasMatch(value);

    if (!isValid) {
      return;
    }

    setState(() {
      _accountHolderError = null;
    });
  }

  void _clearAccountNumberError() {
    if (_accountNumberError == null) {
      return;
    }

    final value = _accountNumberController.text.trim();

    if (!RegExp(r'^\d{9,18}$').hasMatch(value)) {
      return;
    }

    setState(() {
      _accountNumberError = null;
    });
  }

  void _clearIfscError() {
    if (_ifscError == null) {
      return;
    }

    final value = _ifscController.text.trim().toUpperCase();

    if (!RegExp(r'^[A-Z]{4}0[A-Z0-9]{6}$').hasMatch(value)) {
      return;
    }

    setState(() {
      _ifscError = null;
    });
  }

  void _clearUpiError() {
    if (_upiError == null) {
      return;
    }

    final value = _upiController.text.trim();

    // --------------------------------------------------
    // UPI is optional.
    // --------------------------------------------------

    if (value.isEmpty) {
      setState(() {
        _upiError = null;
      });

      return;
    }

    final isValid = RegExp(
      r'^[a-zA-Z0-9._-]+@[a-zA-Z0-9._-]+$',
    ).hasMatch(value);

    if (!isValid) {
      return;
    }

    setState(() {
      _upiError = null;
    });
  }

  // ==================================================
  // Document Picker
  // ==================================================

  Future<void> _pickDocument({
    required DocumentType type,
    bool useCamera = false,
  }) async {
    try {
      final XFile? file = await _imagePicker.pickImage(
        source: useCamera ? ImageSource.camera : ImageSource.gallery,
        imageQuality: 85,
      );

      if (file == null || !mounted) {
        return;
      }

      setState(() {
        switch (type) {
          case DocumentType.governmentId:
            _governmentId = file;
            break;

          case DocumentType.professionalLicense:
            _professionalLicense = file;
            break;

          case DocumentType.degreeCertificate:
            _degreeCertificate = file;
            break;

          case DocumentType.noc:
            _noc = file;
            break;

          case DocumentType.selfie:
            _selfie = file;
            break;
        }

        // Any uploaded document satisfies
        // the "at least one document" requirement.
        _documentError = null;
      });
    } catch (_) {
      if (!mounted) {
        return;
      }

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Unable to select the document. Please try again.'),
        ),
      );
    }
  }

  // ==================================================
  // Validation
  // ==================================================

  bool validateAndSave() {
    FocusScope.of(context).unfocus();

    // --------------------------------------------------
    // Read values
    // --------------------------------------------------

    final accountHolder = _accountHolderController.text.trim();

    final accountNumber = _accountNumberController.text.trim();

    final ifsc = _ifscController.text.trim().toUpperCase();

    final upi = _upiController.text.trim();

    // --------------------------------------------------
    // Errors
    // --------------------------------------------------

    String? accountHolderError;
    String? accountNumberError;
    String? ifscError;
    String? upiError;
    String? documentError;

    // --------------------------------------------------
    // Account Holder
    // --------------------------------------------------

    if (accountHolder.isEmpty) {
      accountHolderError = 'Account holder name is required.';
    } else if (accountHolder.length < 2) {
      accountHolderError = 'Please enter a valid account holder name.';
    } else if (!RegExp(r"^[a-zA-Z][a-zA-Z .'-]*$").hasMatch(accountHolder)) {
      accountHolderError = 'Enter a valid account holder name.';
    }

    // --------------------------------------------------
    // Account Number
    // --------------------------------------------------

    if (accountNumber.isEmpty) {
      accountNumberError = 'Account number is required.';
    } else if (!RegExp(r'^\d{9,18}$').hasMatch(accountNumber)) {
      accountNumberError = 'Enter a valid account number.';
    }

    // --------------------------------------------------
    // IFSC
    // --------------------------------------------------

    if (ifsc.isEmpty) {
      ifscError = 'IFSC code is required.';
    } else if (!RegExp(r'^[A-Z]{4}0[A-Z0-9]{6}$').hasMatch(ifsc)) {
      ifscError = 'Enter a valid IFSC code.';
    }

    // --------------------------------------------------
    // UPI
    // --------------------------------------------------

    if (upi.isNotEmpty &&
        !RegExp(r'^[a-zA-Z0-9._-]+@[a-zA-Z0-9._-]+$').hasMatch(upi)) {
      upiError = 'Enter a valid UPI ID.';
    }

    // --------------------------------------------------
    // Documents
    // --------------------------------------------------

    final hasAnyDocument =
        _governmentId != null ||
        _professionalLicense != null ||
        _degreeCertificate != null ||
        _noc != null ||
        _selfie != null;

    if (!hasAnyDocument) {
      documentError = 'At least one document is required.';
    }

    // --------------------------------------------------
    // Update UI
    // --------------------------------------------------

    setState(() {
      _accountHolderError = accountHolderError;

      _accountNumberError = accountNumberError;

      _ifscError = ifscError;

      _upiError = upiError;

      _documentError = documentError;
    });

    // --------------------------------------------------
    // Final Result
    // --------------------------------------------------

    final isValid =
        accountHolderError == null &&
        accountNumberError == null &&
        ifscError == null &&
        upiError == null &&
        documentError == null;

    if (isValid) {
      _saveData();
    }

    return isValid;
  }

  // ==================================================
  // Save
  // ==================================================

  void _saveData() {
    // --------------------------------------------------
    // Bank/document API payload is not connected yet.
    //
    // We will connect this to SignupRequestModel
    // once the backend bank/document payload
    // is finalized.
    // --------------------------------------------------
  }

  // ==================================================
  // Build
  // ==================================================

  @override
  Widget build(BuildContext context) {
    AppSize.init(context);

    final keyboardHeight = MediaQuery.viewInsetsOf(context).bottom;

    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: SingleChildScrollView(
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,

        // ------------------------------------------------
        // Keyboard-safe bottom space
        // ------------------------------------------------
        padding: EdgeInsets.only(
          left: AppSize.w(16),
          right: AppSize.w(16),
          top: AppSize.h(20),
          bottom: AppSize.h(20) + keyboardHeight,
        ),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // ==================================================
            // Bank Details Card
            // ==================================================
            _buildSectionCard(
              context: context,
              icon: Icons.account_balance_rounded,
              title: 'Bank Details',
              subtitle: 'Add your bank details for professional payouts.',
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // --------------------------------------------------
                  // Account Holder
                  // --------------------------------------------------
                  CustomTextField(
                    controller: _accountHolderController,
                    focusNode: _accountHolderFocusNode,
                    nextFocusNode: _accountNumberFocusNode,
                    title: 'Account Holder Name',
                    hintText: 'e.g. Manthan Patel',
                    isRequired: true,
                    textCapitalization: TextCapitalization.words,
                    textInputAction: TextInputAction.next,
                    errorText: _accountHolderError,
                  ),

                  SizedBox(height: AppSize.h(18)),

                  // --------------------------------------------------
                  // Account Number
                  // --------------------------------------------------
                  CustomTextField(
                    controller: _accountNumberController,
                    focusNode: _accountNumberFocusNode,
                    nextFocusNode: _ifscFocusNode,
                    title: 'Account Number',
                    hintText: 'e.g. 1234567890',
                    isRequired: true,
                    keyboardType: TextInputType.number,
                    textInputAction: TextInputAction.next,
                    errorText: _accountNumberError,
                    maxLength: 18,
                  ),

                  SizedBox(height: AppSize.h(18)),

                  // --------------------------------------------------
                  // IFSC
                  // --------------------------------------------------
                  CustomTextField(
                    controller: _ifscController,
                    focusNode: _ifscFocusNode,
                    nextFocusNode: _upiFocusNode,
                    title: 'IFSC Code',
                    hintText: 'e.g. SBIN0001234',
                    isRequired: true,
                    textCapitalization: TextCapitalization.characters,
                    textInputAction: TextInputAction.next,
                    errorText: _ifscError,
                    maxLength: 11,
                  ),

                  SizedBox(height: AppSize.h(18)),

                  // --------------------------------------------------
                  // UPI
                  // --------------------------------------------------
                  CustomTextField(
                    controller: _upiController,
                    focusNode: _upiFocusNode,
                    title: 'UPI ID',
                    hintText: 'e.g. name@bank',
                    textInputAction: TextInputAction.done,
                    errorText: _upiError,
                  ),
                ],
              ),
            ),

            SizedBox(height: AppSize.h(20)),

            // ==================================================
            // Document Upload Card
            // ==================================================
            _buildSectionCard(
              context: context,
              icon: Icons.description_outlined,
              title: 'Document Uploads',
              subtitle: 'Upload at least one document for verification.',
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // --------------------------------------------------
                  // Government ID
                  // --------------------------------------------------
                  _buildUploadField(
                    context: context,
                    title: 'Government ID',
                    subtitle: 'Aadhaar / PAN',
                    icon: Icons.badge_outlined,
                    file: _governmentId,
                    onTap: () {
                      _pickDocument(type: DocumentType.governmentId);
                    },
                  ),

                  SizedBox(height: AppSize.h(12)),

                  // --------------------------------------------------
                  // Professional License
                  // --------------------------------------------------
                  _buildUploadField(
                    context: context,
                    title: 'Professional License',
                    subtitle: 'Registration certificate',
                    icon: Icons.workspace_premium_outlined,
                    file: _professionalLicense,
                    onTap: () {
                      _pickDocument(type: DocumentType.professionalLicense);
                    },
                  ),

                  SizedBox(height: AppSize.h(12)),

                  // --------------------------------------------------
                  // Degree Certificate
                  // --------------------------------------------------
                  _buildUploadField(
                    context: context,
                    title: 'Degree Certificate',
                    subtitle: 'Professional qualification',
                    icon: Icons.school_outlined,
                    file: _degreeCertificate,
                    onTap: () {
                      _pickDocument(type: DocumentType.degreeCertificate);
                    },
                  ),

                  SizedBox(height: AppSize.h(12)),

                  // --------------------------------------------------
                  // NOC
                  // --------------------------------------------------
                  _buildUploadField(
                    context: context,
                    title: 'NOC',
                    subtitle: 'If applicable',
                    icon: Icons.verified_outlined,
                    file: _noc,
                    isOptional: true,
                    onTap: () {
                      _pickDocument(type: DocumentType.noc);
                    },
                  ),

                  SizedBox(height: AppSize.h(12)),

                  // --------------------------------------------------
                  // Selfie
                  // --------------------------------------------------
                  _buildUploadField(
                    context: context,
                    title: 'Selfie Verification',
                    subtitle: 'Take a clear selfie using camera',
                    icon: Icons.camera_alt_outlined,
                    file: _selfie,
                    onTap: () {
                      _pickDocument(type: DocumentType.selfie, useCamera: true);
                    },
                  ),

                  // --------------------------------------------------
                  // Document Error
                  // --------------------------------------------------
                  if (_documentError != null) ...[
                    SizedBox(height: AppSize.h(10)),
                    _buildDocumentError(context),
                  ],
                ],
              ),
            ),

            SizedBox(height: AppSize.h(20)),

            // ==================================================
            // Verification Note
            // ==================================================
            _buildVerificationCard(context),

            SizedBox(height: AppSize.h(12)),
          ],
        ),
      ),
    );
  }

  // ==================================================
  // Section Card
  // ==================================================

  Widget _buildSectionCard({
    required BuildContext context,
    required IconData icon,
    required String title,
    required String subtitle,
    required Widget child,
  }) {
    final theme = Theme.of(context);

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(AppSize.w(16)),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.border),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.035),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // --------------------------------------------------
          // Header
          // --------------------------------------------------
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: theme.colorScheme.primary.withOpacity(.10),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: theme.colorScheme.primary, size: 21),
              ),

              SizedBox(width: AppSize.w(12)),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(height: AppSize.h(3)),
                    Text(
                      subtitle,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                        height: 1.35,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          SizedBox(height: AppSize.h(20)),

          child,
        ],
      ),
    );
  }

  // ==================================================
  // Upload Field
  // ==================================================

  Widget _buildUploadField({
    required BuildContext context,
    required String title,
    required String subtitle,
    required IconData icon,
    required XFile? file,
    required VoidCallback onTap,
    bool isOptional = false,
  }) {
    final theme = Theme.of(context);

    final uploaded = file != null;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: EdgeInsets.symmetric(
            horizontal: AppSize.w(12),
            vertical: AppSize.h(12),
          ),
          decoration: BoxDecoration(
            color: uploaded
                ? theme.colorScheme.primary.withOpacity(.06)
                : theme.colorScheme.surface,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: uploaded
                  ? theme.colorScheme.primary.withOpacity(.35)
                  : AppColors.border,
            ),
          ),
          child: Row(
            children: [
              // --------------------------------------------------
              // Icon
              // --------------------------------------------------
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: uploaded
                      ? theme.colorScheme.primary.withOpacity(.12)
                      : theme.colorScheme.onSurface.withOpacity(.05),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  uploaded ? Icons.check_circle_outline_rounded : icon,
                  color: uploaded
                      ? theme.colorScheme.primary
                      : theme.colorScheme.onSurfaceVariant,
                  size: 21,
                ),
              ),

              SizedBox(width: AppSize.w(12)),

              // --------------------------------------------------
              // Text
              // --------------------------------------------------
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),

                    SizedBox(height: AppSize.h(3)),

                    Text(
                      uploaded ? file.name : subtitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: uploaded
                            ? theme.colorScheme.primary
                            : theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(width: AppSize.w(8)),

              // --------------------------------------------------
              // Action
              // --------------------------------------------------
              if (isOptional && !uploaded)
                Text(
                  'Optional',
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                    fontWeight: FontWeight.w500,
                  ),
                )
              else
                Icon(
                  uploaded
                      ? Icons.check_circle_rounded
                      : Icons.upload_file_rounded,
                  color: theme.colorScheme.primary,
                  size: 21,
                ),
            ],
          ),
        ),
      ),
    );
  }

  // ==================================================
  // Document Error
  // ==================================================

  Widget _buildDocumentError(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Icon(
          Icons.error_outline_rounded,
          color: AppColors.error,
          size: 17,
        ),
        const SizedBox(width: 7),
        Expanded(
          child: Text(
            _documentError!,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: AppColors.error,
              fontWeight: FontWeight.w400,
              height: 1.3,
            ),
          ),
        ),
      ],
    );
  }

  // ==================================================
  // Verification Card
  // ==================================================

  Widget _buildVerificationCard(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: EdgeInsets.all(AppSize.w(14)),
      decoration: BoxDecoration(
        color: theme.colorScheme.primary.withOpacity(.06),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: theme.colorScheme.primary.withOpacity(.16)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.info_outline_rounded,
            color: theme.colorScheme.primary,
            size: 20,
          ),

          SizedBox(width: AppSize.w(10)),

          Expanded(
            child: Text(
              'Your bank details and uploaded '
              'documents will be used for '
              'professional verification and payouts.',
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ==================================================
// Document Type
// ==================================================

enum DocumentType {
  governmentId,
  professionalLicense,
  degreeCertificate,
  noc,
  selfie,
}
