import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';

import '../models/signal_location.dart';
import '../routes/app_routes.dart';
import '../themes/app_spacing.dart';
import '../widgets/page_frame.dart';

class TrafficSignalReportScreen extends StatefulWidget {
  const TrafficSignalReportScreen({super.key});

  @override
  State<TrafficSignalReportScreen> createState() =>
      _TrafficSignalReportScreenState();
}

class _TrafficSignalReportScreenState extends State<TrafficSignalReportScreen> {
  static const _maxPhotos = 3;
  static const _faultTypes = [
    'Signal not changing',
    'Light is out',
    'Damaged signal',
    'Incorrect timing',
    'Other',
  ];

  final _formKey = GlobalKey<FormState>();
  final _junctionController = TextEditingController();
  final _signalIdController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _locationController = TextEditingController();
  final _imagePicker = ImagePicker();
  final List<XFile> _photos = [];
  final List<int> _demoPhotoIds = [];
  String? _faultType;
  SignalLocation? _selectedLocation;
  bool _isPickingPhoto = false;
  int _nextDemoPhotoId = 0;

  int get _photoCount => _photos.length + _demoPhotoIds.length;

  @override
  void dispose() {
    _junctionController.dispose();
    _signalIdController.dispose();
    _descriptionController.dispose();
    _locationController.dispose();
    super.dispose();
  }

  String? _requiredText(String? value, String label) {
    if (value == null || value.trim().isEmpty) return 'Enter $label.';
    return null;
  }

  String? _validateDescription(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Describe the signal fault.';
    }
    if (value.trim().length < 10) {
      return 'Add a little more detail (at least 10 characters).';
    }
    return null;
  }

  Future<XFile?> _pickLocalPhoto() async {
    if (_isPickingPhoto) return null;
    setState(() => _isPickingPhoto = true);
    try {
      return await _imagePicker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 85,
      );
    } on PlatformException {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Could not open your photos. Please try again.'),
          ),
        );
      }
      return null;
    } finally {
      if (mounted) setState(() => _isPickingPhoto = false);
    }
  }

  Future<void> _addPhoto() async {
    if (_photoCount >= _maxPhotos) {
      _showPhotoLimitMessage();
      return;
    }

    final photo = await _pickLocalPhoto();
    if (photo != null && mounted) setState(() => _photos.add(photo));
  }

  Future<void> _replacePhoto(int index) async {
    if (index >= _photos.length) return;
    final currentPhoto = _photos[index];
    final replacement = await _pickLocalPhoto();
    if (replacement != null &&
        mounted &&
        index < _photos.length &&
        identical(_photos[index], currentPhoto)) {
      setState(() => _photos[index] = replacement);
    }
  }

  Future<void> _replaceDemoPhoto(int id) async {
    final replacement = await _pickLocalPhoto();
    if (replacement != null && mounted && _demoPhotoIds.contains(id)) {
      setState(() {
        _demoPhotoIds.remove(id);
        _photos.add(replacement);
      });
    }
  }

  Future<void> _openDemoCamera() async {
    if (_photoCount >= _maxPhotos) {
      _showPhotoLimitMessage();
      return;
    }

    final captured = await Navigator.of(context)
        .pushNamed<bool>(AppRoutes.cameraCapture);
    if (captured == true && mounted) {
      setState(() => _demoPhotoIds.add(++_nextDemoPhotoId));
    }
  }

  Future<void> _chooseLocation() async {
    final location = await Navigator.of(context)
        .pushNamed<SignalLocation>(AppRoutes.locationSelection);
    if (location != null && mounted) {
      setState(() {
        _selectedLocation = location;
        _locationController.text = location.formLabel;
      });
    }
  }

  void _showPhotoLimitMessage() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('You can attach up to $_maxPhotos photos.')),
    );
  }

  void _removePhoto(int index) {
    setState(() => _photos.removeAt(index));
  }

  void _removeDemoPhoto(int id) {
    setState(() => _demoPhotoIds.remove(id));
  }

  Future<void> _submit() async {
    FocusScope.of(context).unfocus();
    final isValid = _formKey.currentState?.validate() ?? false;
    final faultType = _faultType;
    if (!isValid || faultType == null) return;

    await showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        icon: const Icon(Icons.fact_check_outlined),
        title: const Text('Report ready for review'),
        content: Text(
          'Your ${faultType.toLowerCase()} report for '
          '${_junctionController.text.trim()} passed the form checks. '
          'This frontend demo does not send the report or upload photos.',
        ),
        actions: [
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('Done'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final selectedLocation = _selectedLocation;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Report a signal'),
        leading: IconButton(
          tooltip: 'Back to dashboard',
          onPressed: () => Navigator.of(context).maybePop(),
          icon: const Icon(Icons.arrow_back_rounded),
        ),
      ),
      body: PageFrame(
        maxWidth: 760,
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Traffic signal report',
                style: theme.textTheme.headlineSmall,
              ),
              const SizedBox(height: AppSpacing.xSmall),
              Text(
                'Share what happened at the intersection. '
                'Required fields are marked with an asterisk.',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: AppSpacing.large),
              _FormSection(
                title: 'Junction details',
                icon: Icons.route_rounded,
                child: Column(
                  children: [
                    TextFormField(
                      key: const ValueKey('report-junction'),
                      controller: _junctionController,
                      textCapitalization: TextCapitalization.words,
                      textInputAction: TextInputAction.next,
                      validator: (value) =>
                          _requiredText(value, 'a junction name'),
                      decoration: const InputDecoration(
                        labelText: 'Junction name *',
                        hintText: 'e.g. Main Street & 4th Avenue',
                        prefixIcon: Icon(Icons.alt_route_rounded),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.standard),
                    TextFormField(
                      key: const ValueKey('report-signal-id'),
                      controller: _signalIdController,
                      textCapitalization: TextCapitalization.characters,
                      textInputAction: TextInputAction.next,
                      validator: (value) =>
                          _requiredText(value, 'a signal ID'),
                      decoration: const InputDecoration(
                        labelText: 'Signal ID *',
                        hintText: 'e.g. SIG-1042',
                        prefixIcon: Icon(Icons.tag_rounded),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.standard),
              _FormSection(
                title: 'Fault information',
                icon: Icons.warning_amber_rounded,
                child: Column(
                  children: [
                    DropdownButtonFormField<String>(
                      key: const ValueKey('report-fault-type'),
                      value: _faultType,
                      items: _faultTypes
                          .map(
                            (fault) => DropdownMenuItem(
                              value: fault,
                              child: Text(fault),
                            ),
                          )
                          .toList(),
                      onChanged: (value) => setState(() => _faultType = value),
                      validator: (value) =>
                          value == null ? 'Choose a fault type.' : null,
                      decoration: const InputDecoration(
                        labelText: 'Fault type *',
                        prefixIcon: Icon(Icons.report_problem_outlined),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.standard),
                    TextFormField(
                      key: const ValueKey('report-description'),
                      controller: _descriptionController,
                      textCapitalization: TextCapitalization.sentences,
                      textInputAction: TextInputAction.newline,
                      minLines: 4,
                      maxLines: 6,
                      maxLength: 500,
                      validator: _validateDescription,
                      decoration: const InputDecoration(
                        alignLabelWithHint: true,
                        labelText: 'Description *',
                        hintText:
                            'Tell us what you noticed and when it happens.',
                        prefixIcon: Icon(Icons.notes_rounded),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.standard),
              _FormSection(
                title: 'Date and location',
                icon: Icons.location_on_outlined,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    FormField<DateTime>(
                      initialValue: DateTime.now(),
                      validator: (value) =>
                          value == null
                              ? 'Choose the date of the fault.'
                              : null,
                      builder: (field) => Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Date of fault *',
                            style: theme.textTheme.labelLarge,
                          ),
                          const SizedBox(height: AppSpacing.small),
                          OutlinedButton.icon(
                            onPressed: () async {
                              final now = DateTime.now();
                              final date = await showDatePicker(
                                context: context,
                                initialDate: field.value ?? now,
                                firstDate: DateTime(2000),
                                lastDate: now,
                              );
                              if (date != null && field.mounted) {
                                field.didChange(date);
                              }
                            },
                            icon: const Icon(Icons.calendar_month_rounded),
                            label: Text(
                              field.value == null
                                  ? 'Choose date'
                                  : MaterialLocalizations.of(context)
                                      .formatMediumDate(field.value!),
                            ),
                          ),
                          if (field.errorText != null) ...[
                            const SizedBox(height: AppSpacing.xSmall),
                            Text(
                              field.errorText!,
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: colors.error,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                    const SizedBox(height: AppSpacing.standard),
                    TextFormField(
                      key: const ValueKey('report-location'),
                      controller: _locationController,
                      textCapitalization: TextCapitalization.words,
                      textInputAction: TextInputAction.next,
                      validator: (value) =>
                          _requiredText(value, 'a location'),
                      onChanged: (_) {
                        if (_selectedLocation != null) {
                          setState(() => _selectedLocation = null);
                        }
                      },
                      decoration: const InputDecoration(
                        labelText: 'Location *',
                        hintText: 'Street address or nearby landmark',
                        prefixIcon: Icon(Icons.place_outlined),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.small),
                    OutlinedButton.icon(
                      onPressed: _chooseLocation,
                      icon: const Icon(Icons.map_outlined),
                      label: Text(
                        selectedLocation == null
                            ? 'Choose on map'
                            : 'Change map location',
                      ),
                    ),
                    if (selectedLocation != null) ...[
                      const SizedBox(height: AppSpacing.small),
                      Text(
                        'Selected coordinates · '
                        '${selectedLocation.coordinateLabel}',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.standard),
              _FormSection(
                title: 'Photos',
                subtitle:
                    'Optional · Add up to $_maxPhotos photos from your device',
                icon: Icons.photo_camera_back_outlined,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Photos are only attached to this local form preview.',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.standard),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Selected photos',
                          style: theme.textTheme.titleSmall,
                        ),
                        Text(
                          '$_photoCount / $_maxPhotos selected',
                          style: theme.textTheme.labelMedium?.copyWith(
                            color: colors.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.small),
                    if (_photoCount == 0)
                      const _EmptyPhotoSelection()
                    else
                      Wrap(
                        spacing: AppSpacing.small,
                        runSpacing: AppSpacing.small,
                        children: [
                          for (final id in _demoPhotoIds)
                            _DemoPhotoThumbnail(
                              onReplace: () => _replaceDemoPhoto(id),
                              onRemove: () => _removeDemoPhoto(id),
                              isPickingPhoto: _isPickingPhoto,
                            ),
                          for (var index = 0; index < _photos.length; index++)
                            _PhotoThumbnail(
                              photo: _photos[index],
                              onReplace: () => _replacePhoto(index),
                              onRemove: () => _removePhoto(index),
                              isPickingPhoto: _isPickingPhoto,
                            ),
                        ],
                      ),
                    if (_photoCount < _maxPhotos) ...[
                      const SizedBox(height: AppSpacing.standard),
                      Wrap(
                        spacing: AppSpacing.small,
                        runSpacing: AppSpacing.small,
                        children: [
                          OutlinedButton.icon(
                            onPressed: _isPickingPhoto ? null : _addPhoto,
                            icon: _isPickingPhoto
                                ? const SizedBox(
                                    width: 18,
                                    height: 18,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                    ),
                                  )
                                : const Icon(Icons.add_photo_alternate_outlined),
                            label: Text(
                              _isPickingPhoto ? 'Opening…' : 'Choose from gallery',
                            ),
                          ),
                          OutlinedButton.icon(
                            onPressed: _isPickingPhoto ? null : _openDemoCamera,
                            icon: const Icon(Icons.photo_camera_outlined),
                            label: const Text('Camera demo'),
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.large),
              FilledButton.icon(
                onPressed: _submit,
                icon: const Icon(Icons.send_rounded),
                label: const Text('Submit report'),
              ),
              const SizedBox(height: AppSpacing.small),
              Text(
                'Frontend demo only · Nothing is uploaded or saved to an account.',
                textAlign: TextAlign.center,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FormSection extends StatelessWidget {
  const _FormSection({
    required this.title,
    required this.icon,
    required this.child,
    this.subtitle,
  });

  final String title;
  final String? subtitle;
  final IconData icon;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.standard),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: theme.colorScheme.primary),
                const SizedBox(width: AppSpacing.small),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title, style: theme.textTheme.titleMedium),
                      if (subtitle != null) ...[
                        const SizedBox(height: AppSpacing.xSmall),
                        Text(
                          subtitle!,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.standard),
            child,
          ],
        ),
      ),
    );
  }
}

class _PhotoThumbnail extends StatelessWidget {
  const _PhotoThumbnail({
    required this.photo,
    required this.onReplace,
    required this.onRemove,
    required this.isPickingPhoto,
  });

  final XFile photo;
  final VoidCallback onReplace;
  final VoidCallback onRemove;
  final bool isPickingPhoto;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return SizedBox(
      width: 112,
      height: 112,
      child: Stack(
        children: [
          Positioned.fill(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: Image.file(
                File(photo.path),
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => ColoredBox(
                  color: colors.surfaceContainerHighest,
                  child: const Icon(Icons.broken_image_outlined),
                ),
              ),
            ),
          ),
          Positioned(
            top: AppSpacing.xSmall,
            right: AppSpacing.xSmall,
            child: _PhotoActions(
              onReplace: onReplace,
              onRemove: onRemove,
              isPickingPhoto: isPickingPhoto,
            ),
          ),
        ],
      ),
    );
  }
}

class _DemoPhotoThumbnail extends StatelessWidget {
  const _DemoPhotoThumbnail({
    required this.onReplace,
    required this.onRemove,
    required this.isPickingPhoto,
  });

  final VoidCallback onReplace;
  final VoidCallback onRemove;
  final bool isPickingPhoto;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return SizedBox(
      width: 112,
      height: 112,
      child: Stack(
        children: [
          Positioned.fill(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: const _DemoPhotoScene(),
            ),
          ),
          Positioned(
            left: AppSpacing.xSmall,
            right: AppSpacing.xSmall,
            bottom: AppSpacing.xSmall,
            child: Text(
              'Demo capture',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                  ),
            ),
          ),
          Positioned(
            top: AppSpacing.xSmall,
            right: AppSpacing.xSmall,
            child: _PhotoActions(
              onReplace: onReplace,
              onRemove: onRemove,
              isPickingPhoto: isPickingPhoto,
            ),
          ),
          Positioned.fill(
            child: IgnorePointer(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: colors.outlineVariant),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PhotoActions extends StatelessWidget {
  const _PhotoActions({
    required this.onReplace,
    required this.onRemove,
    required this.isPickingPhoto,
  });

  final VoidCallback onReplace;
  final VoidCallback onRemove;
  final bool isPickingPhoto;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton.filledTonal(
          tooltip: 'Replace photo',
          onPressed: isPickingPhoto ? null : onReplace,
          icon: const Icon(Icons.refresh_rounded),
          visualDensity: VisualDensity.compact,
        ),
        IconButton.filledTonal(
          tooltip: 'Remove photo',
          onPressed: onRemove,
          icon: const Icon(Icons.close_rounded),
          visualDensity: VisualDensity.compact,
        ),
      ],
    );
  }
}

class _EmptyPhotoSelection extends StatelessWidget {
  const _EmptyPhotoSelection();

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.standard),
      decoration: BoxDecoration(
        color: colors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: colors.outlineVariant),
      ),
      child: Row(
        children: [
          Icon(Icons.photo_library_outlined, color: colors.secondary),
          const SizedBox(width: AppSpacing.medium),
          Expanded(
            child: Text(
              'No photos selected yet. Choose from your gallery or use the camera demo.',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DemoPhotoScene extends StatelessWidget {
  const _DemoPhotoScene();

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [colors.secondary, colors.primary],
        ),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            height: 30,
            child: ColoredBox(color: colors.onSurface.withValues(alpha: 0.65)),
          ),
          Positioned(
            bottom: 23,
            child: Icon(
              Icons.traffic_rounded,
              size: 62,
              color: colors.surface,
            ),
          ),
        ],
      ),
    );
  }
}
