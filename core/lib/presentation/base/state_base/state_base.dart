import 'package:flutter/foundation.dart';
import 'package:geolocator/geolocator.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core.dart';
import '../../../l10n/localization_ext.dart';

part 'state_base.error_handler.dart';
part 'state_base.ext.dart';

/// Base state class that provides common functionality for all stateful widgets
/// in the application including error handling, loading states,
/// and notifications.
abstract class CoreStateBase<T extends StatefulWidget> extends State<T>
    with StateBaseInjectedMixin {
  ErrorType? errorTypeShowing;

  bool get isLoading => EasyLoading.isShow;

  /// Override this to provide bloc instance for error handling
  CoreDelegate? get delegate => null;

  /// Override this to disable automatic error handling
  bool get willHandleError => true;

  /// The delegate this state registered its handlers with, captured at
  /// [initState]. Held so [dispose] removes exactly the handlers it added,
  /// even if the [delegate] getter would resolve differently (or throw)
  /// once the element is defunct.
  CoreDelegate? _activeDelegate;

  @override
  @mustCallSuper
  void initState() {
    super.initState();
    _logLifecycle('initState');
    _setupDelegate();
  }

  @override
  @mustCallSuper
  void dispose() {
    _teardownDelegate();
    _logLifecycle('dispose');
    super.dispose();
  }

  /// Logs lifecycle events with consistent formatting
  void _logLifecycle(String event) {
    logUtils.d('[${T.toString()}] $event');
  }

  /// Sets up delegate handlers for error and loading management
  void _setupDelegate() {
    if (!willHandleError) {
      return;
    }
    final activeDelegate = delegate;
    _activeDelegate = activeDelegate;
    activeDelegate?.addErrorHandler(onError);
    activeDelegate?.addLoadingHandler(invokeLoading);
  }

  /// Removes the handlers registered in [_setupDelegate] so a delegate that
  /// outlives this screen (e.g. a shared bloc) does not retain dead callbacks
  /// or notify a disposed screen.
  void _teardownDelegate() {
    _activeDelegate
      ?..removeErrorHandler(onError)
      ..removeLoadingHandler(invokeLoading);
    _activeDelegate = null;
  }

  /// Shows loading indicator with customizable options
  void showLoading({
    bool? dismissOnTap,
    String? status,
    EasyLoadingMaskType maskType = EasyLoadingMaskType.clear,
  }) {
    EasyLoading.show(
      status: status ?? coreL10n.loading,
      indicator: const Loading(brightness: Brightness.dark),
      dismissOnTap: dismissOnTap ?? kDebugMode,
      maskType: maskType,
    );
  }

  /// Hides loading indicator if currently showing
  void hideLoading() {
    if (EasyLoading.isShow) {
      EasyLoading.dismiss();
    }
  }

  void invokeLoading(bool isLoading) {
    if (!mounted) {
      return;
    }
    if (isLoading) {
      showLoading();
    } else {
      hideLoading();
    }
  }

  /// Handles errors with Firebase-specific processing
  void onError(ErrorData error) {
    final processedError = _processFirebaseError(error);
    hideLoading();
    _onError(processedError);
  }

  /// Processes Firebase authentication errors
  ErrorData _processFirebaseError(ErrorData error) {
    if (error.origin != ErrorOrigin.firebase || error.errorCode == null) {
      return error;
    }

    final firebaseAuthExceptionType = FirebaseAuthExceptionTypeExt.fromString(
      error.errorCode!,
    );

    if (firebaseAuthExceptionType == null) {
      return error;
    }

    final localizedMessage = firebaseAuthExceptionType.localizedErrorMessage(
      context,
    );
    return error.copyWith(message: localizedMessage);
  }

  /// Handles unauthorized errors - triggers auth flow
  void backToAuth({VoidCallback? onSuccess, VoidCallback? onSkip}) {
    logUtils.w(
      '''There is no backToAuth implementation. Please override it in subclass if needed.''',
    );
  }

  /// Shows error dialog with consistent styling
  void showErrorDialog(
    String? message,
    ErrorData error, {
    VoidCallback? onClose,
  }) {
    errorTypeShowing = error.type;

    final displayMessage = message?.isNotEmpty == true
        ? message!
        : coreL10n.technicalIssues;

    showNoticeErrorDialog(
      context: context,
      message: displayMessage,
      onClose: () {
        onCloseErrorDialog();
        onClose?.call();
      },
    );
  }

  /// Resets error state
  void _onCloseErrorDialog() {
    errorTypeShowing = null;
  }

  /// Public method to close error dialog
  @mustCallSuper
  void onCloseErrorDialog() => _onCloseErrorDialog();

  /// Shows login required dialog
  Future<dynamic> showLoginRequired({
    String? message,
    required ErrorData error,
  }) {
    errorTypeShowing = error.type;

    return showNoticeConfirmDialog(
      context: context,
      message: coreL10n.loginRequired,
      title: coreL10n.inform,
      rightBtn: coreL10n.login,
      leftBtn: coreL10n.skip,
      onConfirmed: backToAuth,
    ).then((value) {
      onCloseErrorDialog();
      return value;
    });
  }

  /// Shows no internet connection notification
  void showNoInternetDialog() {
    showSnackBar(context: context, message: coreL10n.noInternet);
  }

  /// Handles logic errors
  void onClientError(String? message, ErrorData error) {
    showErrorDialog(message, error);
  }

  /// Returns base loading widget
  Widget get loading => const Loading();

  /// Performs logout operation
  Future<void> doLogout() async {
    logUtils.i('Performing logout');

    try {
      showLoading(status: coreL10n.loggingOut);

      await Future.wait([coreLocalDataManager.clearData()]);

      logUtils.i('Logout completed successfully');
    } catch (e) {
      logUtils.e('Logout failed: $e');
      rethrow;
    } finally {
      hideLoading();
    }
  }
}
