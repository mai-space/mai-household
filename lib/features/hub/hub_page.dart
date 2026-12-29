import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mai_hub_client/mai_hub_client.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../../app/services.dart';
import '../../data/data_context.dart';
import '../../hub/hub_service.dart';
import '../../l10n/l10n.dart';
import '../../widgets/common.dart';
import '../household/share_pages.dart';

/// Kurzer Stand („Abgeglichen 14:02“, „Warte auf Freigabe“ …).
String hubStatusText(BuildContext context, HubStatus h) {
  final l10n = context.l10n;
  return switch (h.phase) {
    HubPhase.off => l10n.hubIntroShort,
    HubPhase.syncing => l10n.hubSyncing,
    HubPhase.waiting => l10n.hubWaiting,
    HubPhase.error => hubErrorText(l10n, h.error),
    HubPhase.idle =>
      h.lastSyncAt == null
          ? l10n.syncNever
          : l10n.syncLast(TimeOfDay.fromDateTime(h.lastSyncAt!).format(context)),
  };
}

String hubErrorText(AppLocalizations l10n, String? code) => switch (code) {
  'unreachable' => l10n.hubErrorUnreachable,
  'incompatible' => l10n.hubErrorIncompatible,
  'handle' => l10n.hubErrorHandle,
  'code' => l10n.hubErrorCode,
  'fingerprint' => l10n.hubErrorFingerprint,
  'identity' => l10n.hubErrorIdentity,
  'recovery' => l10n.hubErrorRecovery,
  'link' => l10n.hubErrorLink,
  'insecure' => l10n.hubErrorInsecure,
  'ai' || 'ai_forbidden' => l10n.aiError,
  _ => l10n.hubErrorServer,
};

/// Familienserver (Mai Hub): verbinden, Familie einladen, Geräte koppeln,
/// KI erlauben. Ohne Server bleibt alles lokal.
class HubPage extends StatefulWidget {
  const HubPage({super.key});

  @override
  State<HubPage> createState() => _HubPageState();
}

class _HubPageState extends State<HubPage> {
  bool _ai = false;
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final v = await context.services.ctx.setting(SettingKeys.aiEnabled);
    if (mounted) setState(() => _ai = v == '1');
  }

  Future<void> _run(Future<void> Function() f) async {
    if (_busy) return;
    setState(() => _busy = true);
    final l10n = context.l10n;
    try {
      await f();
    } on HubException catch (e) {
      if (mounted) showMessage(context, hubErrorText(l10n, e.code));
    } catch (_) {
      if (mounted) showMessage(context, l10n.hubErrorServer);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _setAi(bool v) async {
    final l10n = context.l10n;
    final ctx = context.services.ctx;
    if (v) {
      final ok = await showDialog<bool>(
        context: context,
        builder: (context) => AlertDialog(
          icon: const Icon(Icons.auto_awesome_outlined),
          title: Text(l10n.aiConsentTitle),
          content: Text(l10n.aiConsentText),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: Text(l10n.commonCancel),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(context, true),
              child: Text(l10n.aiConsentAccept),
            ),
          ],
        ),
      );
      if (ok != true) return;
    }
    await ctx.setSetting(SettingKeys.aiEnabled, v ? '1' : '0');
    await _load();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final hub = context.services.hub;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.hubTitle)),
      body: ValueListenableBuilder<HubStatus>(
        valueListenable: hub.status,
        builder: (context, h, _) => AbsorbPointer(
          absorbing: _busy,
          child: ListView(
            padding: const EdgeInsets.only(bottom: 32),
            children: [
              if (_busy) const LinearProgressIndicator(),
              if (!h.connected) ..._disconnected(context) else ..._connected(context, h),
            ],
          ),
        ),
      ),
    );
  }

  List<Widget> _disconnected(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    return [
      Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
        child: Text(l10n.hubIntro, style: theme.textTheme.bodyLarge),
      ),
      ListTile(
        leading: const Icon(Icons.qr_code_scanner),
        title: Text(l10n.hubScanInvite),
        subtitle: Text(l10n.hubScanInviteHint),
        onTap: () => Navigator.of(context).push(
          MaterialPageRoute<void>(builder: (_) => const ScanPage()),
        ),
      ),
      ListTile(
        leading: const Icon(Icons.dns_outlined),
        title: Text(l10n.hubSetupNew),
        subtitle: Text(l10n.hubSetupNewHint),
        onTap: () => _connectForm(context, _Mode.setup),
      ),
      ListTile(
        leading: const Icon(Icons.vpn_key_outlined),
        title: Text(l10n.hubEnterCode),
        subtitle: Text(l10n.hubEnterCodeHint),
        onTap: () => _connectForm(context, _Mode.invite),
      ),
      ListTile(
        leading: const Icon(Icons.restore),
        title: Text(l10n.hubRecover),
        subtitle: Text(l10n.hubRecoverHint),
        onTap: () => _connectForm(context, _Mode.recover),
      ),
    ];
  }

  Future<void> _connectForm(BuildContext context, _Mode mode) async {
    final services = context.services;
    final myName = await services.ctx.setting(SettingKeys.myName) ?? '';
    if (!context.mounted) return;
    final result = await Navigator.of(context).push<_FormResult>(
      MaterialPageRoute(
        builder: (_) => _ConnectForm(mode: mode, suggestedName: myName),
      ),
    );
    if (result == null) return;
    await _run(() async {
      final hub = services.hub;
      switch (mode) {
        case _Mode.setup:
          await hub.createAccount(
            server: result.server,
            handle: result.handle,
            setupCode: result.code,
            familyName: result.familyName,
          );
        case _Mode.invite:
          await hub.joinWithInvite(
            InviteLink(
              server: HubService.normalizeServer(result.server),
              code: result.code,
            ),
            handle: result.handle,
          );
        case _Mode.recover:
          await hub.recover(
            server: result.server,
            handle: result.handle,
            recoveryKey: result.code,
          );
      }
    });
  }

  List<Widget> _connected(BuildContext context, HubStatus h) {
    final l10n = context.l10n;
    final services = context.services;
    final theme = Theme.of(context);
    return [
      ListTile(
        leading: Icon(switch (h.phase) {
          HubPhase.error => Icons.cloud_off_outlined,
          HubPhase.waiting => Icons.hourglass_top,
          HubPhase.syncing => Icons.cloud_sync_outlined,
          _ => Icons.cloud_done_outlined,
        }),
        title: Text(h.familyName ?? l10n.hubConnectedTo(h.server ?? '')),
        subtitle: Text(
          '${h.handle ?? ''} · ${h.server ?? ''}\n${hubStatusText(context, h)}',
        ),
        isThreeLine: true,
        trailing: IconButton(
          tooltip: l10n.syncNow,
          icon: const Icon(Icons.refresh),
          onPressed: () => services.hub.syncNow(),
        ),
      ),
      if (h.phase == HubPhase.waiting)
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
          child: Text(l10n.hubWaitingHint, style: theme.textTheme.bodySmall),
        ),
      SectionHeader(l10n.hubFamily, icon: Icons.family_restroom),
      ListTile(
        leading: const Icon(Icons.person_add_alt),
        title: Text(l10n.hubInvite),
        subtitle: Text(l10n.hubInviteHint),
        onTap: () => _showInvite(context, h),
      ),
      ListTile(
        leading: const Icon(Icons.devices_other),
        title: Text(l10n.hubLinkDevice),
        subtitle: Text(l10n.hubLinkDeviceHint),
        onTap: () => _showLink(context),
      ),
      ListTile(
        leading: const Icon(Icons.qr_code_scanner),
        title: Text(l10n.hubScanInvite),
        subtitle: Text(l10n.hubScanJoinHint),
        onTap: () => Navigator.of(context).push(
          MaterialPageRoute<void>(builder: (_) => const ScanPage()),
        ),
      ),
      SectionHeader(l10n.hubSafety, icon: Icons.shield_outlined),
      FutureBuilder<String>(
        future: services.hub.fingerprint(),
        builder: (context, snap) => ListTile(
          leading: const Icon(Icons.fingerprint),
          title: Text(l10n.hubFingerprint),
          subtitle: Text(
            snap.data ?? '…',
            style: const TextStyle(fontFamily: 'monospace'),
          ),
        ),
      ),
      ListTile(
        leading: const Icon(Icons.key_outlined),
        title: Text(l10n.hubRecoveryCreate),
        subtitle: Text(l10n.hubRecoveryCreateHint),
        onTap: () => _run(() async {
          final key = await services.hub.setupRecovery();
          if (!context.mounted) return;
          await _showRecoveryKey(context, key);
        }),
      ),
      SectionHeader(l10n.aiTitle, icon: Icons.auto_awesome_outlined),
      SwitchListTile(
        secondary: const Icon(Icons.auto_awesome_outlined),
        title: Text(l10n.aiEnable),
        subtitle: Text(l10n.aiEnableHint),
        value: _ai,
        onChanged: _setAi,
      ),
      const SizedBox(height: 8),
      ListTile(
        leading: Icon(Icons.link_off, color: theme.colorScheme.error),
        title: Text(l10n.hubDisconnect),
        subtitle: Text(l10n.hubDisconnectHint),
        onTap: () async {
          final ok = await showDialog<bool>(
            context: context,
            builder: (context) => AlertDialog(
              title: Text(l10n.hubDisconnect),
              content: Text(l10n.hubDisconnectConfirm),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context, false),
                  child: Text(l10n.commonCancel),
                ),
                FilledButton(
                  onPressed: () => Navigator.pop(context, true),
                  child: Text(l10n.hubDisconnect),
                ),
              ],
            ),
          );
          if (ok == true) await services.hub.disconnect();
        },
      ),
    ];
  }

  Future<void> _showInvite(BuildContext context, HubStatus h) async {
    final l10n = context.l10n;
    final hub = context.services.hub;
    String? familyName = h.familyName;
    if (h.familyId == null) {
      familyName = await askText(
        context,
        title: l10n.hubFamilyName,
        hint: l10n.hubFamilyNameHint,
        confirm: l10n.commonNext,
        cancel: l10n.commonCancel,
      );
      if (familyName == null || !context.mounted) return;
    }
    InviteLink? link;
    await _run(() async {
      link = await hub.createInvite(familyName: familyName);
    });
    if (link == null || !context.mounted) return;
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => _QrPage(
          title: l10n.hubInvite,
          intro: l10n.hubInviteShow,
          data: link!.encode(),
          footer: l10n.hubInviteFingerprint(
            _group(link!.fingerprint),
          ),
        ),
      ),
    );
  }

  Future<void> _showLink(BuildContext context) async {
    final l10n = context.l10n;
    final hub = context.services.hub;
    DeviceLink? link;
    await _run(() async {
      link = await hub.createDeviceLink();
    });
    if (link == null || !context.mounted) return;
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => _QrPage(
          title: l10n.hubLinkDevice,
          intro: l10n.hubLinkShow,
          data: link!.encode(),
          footer: l10n.hubLinkWarning,
          copyable: true,
        ),
      ),
    );
  }

  static String _group(String s) {
    final b = StringBuffer();
    for (var i = 0; i < s.length; i++) {
      if (i > 0 && i % 4 == 0) b.write(' ');
      b.write(s[i]);
    }
    return b.toString();
  }

  Future<void> _showRecoveryKey(BuildContext context, String key) {
    final l10n = context.l10n;
    return showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        icon: const Icon(Icons.key_outlined),
        title: Text(l10n.hubRecoveryTitle),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l10n.hubRecoveryText),
            const SizedBox(height: 16),
            SelectableText(
              key,
              style: const TextStyle(fontFamily: 'monospace', fontSize: 16),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Clipboard.setData(ClipboardData(text: key)),
            child: Text(l10n.hubCopy),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context),
            child: Text(l10n.hubRecoveryDone),
          ),
        ],
      ),
    );
  }
}

enum _Mode { setup, invite, recover }

class _FormResult {
  const _FormResult(this.server, this.handle, this.code, this.familyName);

  final String server;
  final String handle;
  final String code;
  final String? familyName;
}

/// Formular: Server-Adresse, Kontoname und Code (je nach Weg).
class _ConnectForm extends StatefulWidget {
  const _ConnectForm({required this.mode, required this.suggestedName});

  final _Mode mode;
  final String suggestedName;

  @override
  State<_ConnectForm> createState() => _ConnectFormState();
}

class _ConnectFormState extends State<_ConnectForm> {
  final _server = TextEditingController();
  late final _handle = TextEditingController(
    text: widget.mode == _Mode.recover
        ? ''
        : HubService.suggestHandle(widget.suggestedName),
  );
  final _code = TextEditingController();
  final _family = TextEditingController();
  String? _serverError;
  bool _checking = false;

  @override
  void dispose() {
    _server.dispose();
    _handle.dispose();
    _code.dispose();
    _family.dispose();
    super.dispose();
  }

  bool get _valid =>
      _server.text.trim().isNotEmpty &&
      HubService.validHandle(_handle.text.trim()) &&
      _code.text.trim().isNotEmpty;

  Future<void> _submit() async {
    final l10n = context.l10n;
    setState(() {
      _checking = true;
      _serverError = null;
    });
    try {
      await context.services.hub.checkServer(_server.text);
    } on HubException catch (e) {
      setState(() {
        _checking = false;
        _serverError = hubErrorText(l10n, e.code);
      });
      return;
    }
    if (!mounted) return;
    Navigator.pop(
      context,
      _FormResult(
        _server.text.trim(),
        _handle.text.trim(),
        _code.text.trim(),
        _family.text.trim().isEmpty ? null : _family.text.trim(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final (title, codeLabel) = switch (widget.mode) {
      _Mode.setup => (l10n.hubSetupNew, l10n.hubSetupCode),
      _Mode.invite => (l10n.hubEnterCode, l10n.hubInviteCode),
      _Mode.recover => (l10n.hubRecover, l10n.hubRecoveryKey),
    };
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            controller: _server,
            keyboardType: TextInputType.url,
            autocorrect: false,
            onChanged: (_) => setState(() {}),
            decoration: InputDecoration(
              labelText: l10n.hubServer,
              hintText: 'https://hub.example.org',
              errorText: _serverError,
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _handle,
            autocorrect: false,
            onChanged: (_) => setState(() {}),
            decoration: InputDecoration(
              labelText: l10n.hubHandle,
              helperText: l10n.hubHandleHint,
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _code,
            autocorrect: false,
            onChanged: (_) => setState(() {}),
            decoration: InputDecoration(labelText: codeLabel),
          ),
          if (widget.mode == _Mode.setup) ...[
            const SizedBox(height: 12),
            TextField(
              controller: _family,
              textCapitalization: TextCapitalization.words,
              decoration: InputDecoration(
                labelText: l10n.hubFamilyName,
                hintText: l10n.hubFamilyNameHint,
              ),
            ),
          ],
          const SizedBox(height: 24),
          FilledButton(
            onPressed: _valid && !_checking ? _submit : null,
            child: _checking
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : Text(l10n.hubConnect),
          ),
          const SizedBox(height: 16),
          Text(l10n.hubPrivacyNote, style: Theme.of(context).textTheme.bodySmall),
        ],
      ),
    );
  }
}

/// QR-Code zum Scannen (Einladung oder Kopplung).
class _QrPage extends StatelessWidget {
  const _QrPage({
    required this.title,
    required this.intro,
    required this.data,
    required this.footer,
    this.copyable = false,
  });

  final String title;
  final String intro;
  final String data;
  final String footer;
  final bool copyable;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          Text(intro, style: theme.textTheme.bodyLarge),
          const SizedBox(height: 24),
          Center(
            child: Container(
              color: Colors.white,
              padding: const EdgeInsets.all(16),
              child: QrImageView(data: data, size: 240),
            ),
          ),
          const SizedBox(height: 24),
          Text(footer, style: theme.textTheme.bodyMedium),
          if (copyable) ...[
            const SizedBox(height: 12),
            TextButton.icon(
              icon: const Icon(Icons.copy),
              label: Text(l10n.hubCopy),
              onPressed: () => Clipboard.setData(ClipboardData(text: data)),
            ),
          ],
        ],
      ),
    );
  }
}

/// Beitritt per gescanntem Einladungs-Link: Kontoname bestätigen.
Future<void> joinHubInvite(BuildContext context, InviteLink link) async {
  final l10n = context.l10n;
  final services = context.services;
  String? handle;
  if (!services.hub.connected) {
    final myName = await services.ctx.setting(SettingKeys.myName) ?? '';
    if (!context.mounted) return;
    handle = await askText(
      context,
      title: link.familyName.isEmpty
          ? l10n.hubJoinTitle
          : l10n.hubJoinFamily(link.familyName),
      initial: HubService.suggestHandle(myName),
      hint: l10n.hubHandleHint,
      confirm: l10n.hubJoin,
      cancel: l10n.commonCancel,
    );
    if (handle == null || !context.mounted) return;
  }
  await _withProgress(context, () => services.hub.joinWithInvite(link, handle: handle));
}

/// Kopplung per gescanntem Link (anderes Gerät/andere Mai-App).
Future<void> linkHubDevice(BuildContext context, DeviceLink link) =>
    _withProgress(context, () => context.services.hub.linkDevice(link));

Future<void> _withProgress(
  BuildContext context,
  Future<void> Function() f,
) async {
  final l10n = context.l10n;
  final navigator = Navigator.of(context);
  unawaited(
    showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        content: Row(
          children: [
            const CircularProgressIndicator(),
            const SizedBox(width: 20),
            Expanded(child: Text(l10n.joinConnecting)),
          ],
        ),
      ),
    ),
  );
  String? error;
  try {
    await f();
  } on HubException catch (e) {
    error = hubErrorText(l10n, e.code);
  } catch (_) {
    error = l10n.hubErrorServer;
  }
  navigator.pop();
  if (!context.mounted) return;
  showMessage(context, error ?? l10n.hubJoined);
}
