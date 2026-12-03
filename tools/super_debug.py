# SPDX-License-Identifier: PolyForm-Noncommercial-1.0.0
"""Install the C1 debug panel and the OpenMemories Tweak native helpers."""
from __future__ import annotations

import re
import shutil
from pathlib import Path

DEBUG_PKG = 'org/hongen/sonylutprobe'
TWEAK_PKG = 'com/github/ma1co/openmemories/tweak'
HOOK_CLASS = 'Lorg/hongen/sonylutprobe/SuperDebug;'


def install_super_debug(work: Path, root: Path):
    source = root / 'tools' / 'super_debug' / 'smali'
    if not (source / DEBUG_PKG / 'SuperDebug.smali').is_file():
        raise SystemExit('SuperDebug smali missing; run tools/super_debug/regen_smali.sh')
    for pkg in (DEBUG_PKG, TWEAK_PKG):
        dest = work / 'smali' / pkg
        dest.mkdir(parents=True, exist_ok=True)
        for path in (source / pkg).glob('*.smali'):
            shutil.copyfile(path, dest / path.name)
    lib = work / 'lib' / 'armeabi'
    lib.mkdir(parents=True, exist_ok=True)
    for name in ('libtweak.so', 'libadbd.so', 'libsonylut.so'):
        source_lib = root / 'tools' / 'super_debug' / 'lib' / name
        if source_lib.is_file():
            shutil.copyfile(source_lib, lib / name)
    for source_name, dest_name in (
        ('LICENSE-OpenMemories-Tweak-MIT.txt', 'LICENSE-OpenMemories-Tweak-MIT.txt'),
        ('LICENSE-adbd-Apache-2.0.txt', 'LICENSE-adbd-Apache-2.0.txt'),
    ):
        src = root / 'tools' / 'super_debug' / 'legal' / source_name
        if src.is_file():
            legal = work / 'assets' / 'legal'
            legal.mkdir(parents=True, exist_ok=True)
            shutil.copyfile(src, legal / dest_name)


def patch_film_picker_keys(work: Path):
    """Movie standby center opens ApplicationTop.

    Do not replace the still-state pushedCenterKey: the base method already
    opens ApplicationTop, but it also sets PictureEffectEEState.mMenuStateAdd
    and updates FUNC_NAME. The earlier replacement dropped that state update,
    which left the still menu/film state wedged. Only the movie standby
    handler lacks the shortcut, so only that handler is patched here.
    """
    movie = (work / 'smali/com/sony/imaging/app/base/shooting/movie/trigger/'
             'MovieRecStandbyStateKeyHandler.smali')
    access = ('    new-instance v0, Landroid/os/Bundle;\n'
              '    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V\n'
              '    const-string v1, "ItemId"\n'
              '    const-string v2, "ApplicationTop"\n'
              '    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putString('
              'Ljava/lang/String;Ljava/lang/String;)V\n')
    movie_body = ('.method public pushedCenterKey()I\n'
                  '    .locals 3\n'
                  '    invoke-static {}, Lcom/sony/imaging/app/base/shooting/movie/'
                  'MovieShootingExecutor;->isMovieRecording()Z\n'
                  '    move-result v0\n'
                  '    if-nez v0, :done\n' + access +
                  '    invoke-virtual {p0, v0}, Lcom/sony/imaging/app/base/shooting/'
                  'movie/trigger/MovieRecStandbyStateKeyHandler;'
                  '->openMenu(Landroid/os/Bundle;)V\n'
                  '    :done\n'
                  '    const/4 v0, 0x1\n'
                  '    return v0\n'
                  '.end method')
    text = movie.read_text(encoding='utf-8')
    text, n = re.subn(r'^\.method public pushedCenterKey\(\)I\n[\s\S]*?^\.end method',
                      lambda _: movie_body, text, count=1, flags=re.M)
    if n != 1:
        raise SystemExit('movie center key anchor missing')
    movie.write_text(text, encoding='utf-8')


def patch_focus_down_keys(work: Path):
    """Down opens the direct flexible-spot selector in still and movie states."""
    import re
    body = ('.method public pushedDownKey()I\n'
            '    .locals 2\n'
            '    iget-object v0, p0, Lcom/sony/imaging/app/fw/BaseKeyHandler;'
            '->target:Lcom/sony/imaging/app/fw/KeyReceiver;\n'
            '    invoke-virtual {v0}, Lcom/sony/imaging/app/fw/KeyReceiver;'
            '->getActivity()Landroid/app/Activity;\n'
            '    move-result-object v0\n'
            '    invoke-static {v0}, Lorg/hongen/sonylutprobe/SuperFocusPoint;'
            '->show(Landroid/app/Activity;)V\n'
            '    const/4 v0, 0x1\n'
            '    return v0\n'
            '.end method')
    paths = (
        'com/yuki/imaging/app/pictureeffectplus/shooting/trigger/'
        'PictureEffectPlusS1OffEEStateKeyHandler.smali',
        'com/sony/imaging/app/base/shooting/movie/trigger/'
        'MovieRecStandbyStateKeyHandler.smali',
        'com/sony/imaging/app/base/shooting/movie/trigger/'
        'MovieRecStateKeyHandler.smali',
        'com/sony/imaging/app/base/shooting/movie/trigger/'
        'MovieCaptureStateKeyHandler.smali',
    )
    for rel in paths:
        path = work / 'smali' / rel
        if not path.is_file():
            continue
        text = path.read_text(encoding='utf-8')
        text, n = re.subn(r'^\.method public pushedDownKey\(\)I\n[\s\S]*?^\.end method',
                          lambda _: body, text, count=1, flags=re.M)
        if n == 0:
            text += '\n' + body + '\n'
        path.write_text(text, encoding='utf-8')


def patch_movie_apsc_keys(work: Path):
    """Left key in movie standby/recording toggles APS-C / full frame."""
    import re
    body = ('.method public pushedLeftKey()I\n'
            '    .locals 2\n'
            '    iget-object v0, p0, Lcom/sony/imaging/app/fw/BaseKeyHandler;'
            '->target:Lcom/sony/imaging/app/fw/KeyReceiver;\n'
            '    invoke-virtual {v0}, Lcom/sony/imaging/app/fw/KeyReceiver;'
            '->getActivity()Landroid/app/Activity;\n'
            '    move-result-object v0\n'
            '    invoke-static {v0}, Lorg/hongen/sonylutprobe/SuperApsc;'
            '->toggle(Landroid/app/Activity;)V\n'
            '    const/4 v0, 0x1\n'
            '    return v0\n'
            '.end method')
    for rel in ('com/sony/imaging/app/base/shooting/movie/trigger/'
                'MovieRecStandbyStateKeyHandler.smali',
                'com/sony/imaging/app/base/shooting/movie/trigger/'
                'MovieRecStateKeyHandler.smali'):
        path = work / 'smali' / rel
        if not path.is_file():
            continue
        text = path.read_text(encoding='utf-8')
        text, n = re.subn(r'^\.method public pushedLeftKey\(\)I\n[\s\S]*?^\.end method',
                          lambda _: body, text, count=1, flags=re.M)
        if n != 1:
            raise SystemExit('movie left key anchor missing: ' + rel)
        path.write_text(text, encoding='utf-8')


def patch_super_debug_key(work: Path):
    path = work / 'smali' / 'com' / 'sony' / 'imaging' / 'app' / 'fw' / 'AppRoot.smali'
    text = path.read_text(encoding='utf-8')
    if ':super_debug_try_start' in text:
        return
    anchor = '    :super_transfer_not_consumed\n'
    if text.count(anchor) != 1:
        raise SystemExit('AppRoot transfer hook anchor not found exactly once')
    hook = (
        '    const/4 v12, 0x0\n'
        '    :super_debug_try_start\n'
        f'    invoke-static/range {{p0 .. p1}}, {HOOK_CLASS}->handleKey('
        'Landroid/app/Activity;Landroid/view/KeyEvent;)Z\n'
        '    move-result v12\n'
        '    :super_debug_try_end\n'
        '    .catch Ljava/lang/Throwable; {:super_debug_try_start .. '
        ':super_debug_try_end} :super_debug_catch\n'
        '    if-eqz v12, :super_debug_not_consumed\n'
        '    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J\n'
        '    move-result-wide v13\n'
        '    move-object/from16 v0, p0\n'
        '    iput-wide v13, v0, Lcom/sony/imaging/app/fw/AppRoot;->mFinishTime:J\n'
        '    const/4 v10, 0x1\n'
        '    goto/16 :cond_3\n'
        '    :super_debug_catch\n'
        '    const/4 v12, 0x0\n'
        '    :super_debug_not_consumed\n'
    )
    text = text.replace(anchor, anchor + hook, 1)
    path.write_text(text, encoding='utf-8')


def verify_super_debug(apk: Path):
    import zipfile
    with zipfile.ZipFile(apk) as z:
        names = set(z.namelist())
        dex = z.read('classes.dex')
    if 'lib/armeabi/libtweak.so' not in names or 'lib/armeabi/libadbd.so' not in names:
        raise SystemExit('Tweak native helpers missing')
    if b'Lorg/hongen/sonylutprobe/SuperDebug;' not in dex:
        raise SystemExit('SuperDebug class missing')
    if b'com/github/ma1co/openmemories/tweak/NativeProperty' not in dex:
        raise SystemExit('Tweak classes missing')


def patch_event_log_install(work: Path):
    """Install the SD-card crash/event logger as early as AppRoot allows."""
    path = work / 'smali/com/sony/imaging/app/fw/AppRoot.smali'
    text = path.read_text(encoding='utf-8')
    if 'SuperEventLog;->install' in text:
        return
    method = re.search(r'^\.method protected onCreate\(Landroid/os/Bundle;\)V\n'
                       r'[\s\S]*?^\.end method', text, re.M)
    if not method:
        raise SystemExit('AppRoot.onCreate event-log anchor missing')
    body = method.group()
    # AppRoot installs its own AppUncaughtExceptionHandler *after* super.onCreate.
    # Installing ours at the prologue would be overwritten. Put ours directly
    # after the base handler assignment, so it wraps (and delegates to) it.
    anchor = ('    invoke-static {v1}, Ljava/lang/Thread;->'
              'setDefaultUncaughtExceptionHandler('
              'Ljava/lang/Thread$UncaughtExceptionHandler;)V\n')
    if body.count(anchor) != 1:
        raise SystemExit('AppRoot uncaught-handler anchor missing')
    inject = anchor + ('    invoke-static {p0}, Lorg/hongen/sonylutprobe/'
                       'SuperEventLog;->install(Landroid/content/Context;)V\n')
    text = text.replace(body, body.replace(anchor, inject, 1), 1)
    path.write_text(text, encoding='utf-8')


def patch_menu_logs(work: Path):
    """Log chooser lifecycle/key values so a native crash has context."""
    path = (work / 'smali/com/yuki/imaging/app/pictureeffectplus/shooting/layout/'
            'PictureEffectPlusOptionMenuLayout.smali')
    text = path.read_text(encoding='utf-8')
    if 'SuperEventLog;->logMenuValue' in text:
        return
    for name, event in (('onResume', 'resume'),
                        ('pushedCenterKey', 'center'),
                        ('pushedMenuKey', 'menu')):
        method = re.search(r'^\.method public ' + name + r'\(\)[^\n]*\n'
                           r'[\s\S]*?^\.end method', text, re.M)
        if not method:
            raise SystemExit('chooser log anchor missing: ' + name)
        body = method.group()
        if body.count('    .prologue\n') != 1:
            raise SystemExit('chooser log prologue missing: ' + name)
        inject = ('    .prologue\n'
                  f'    const-string v0, "{event}"\n'
                  '    iget-object v1, p0, Lcom/sony/imaging/app/'
                  'pictureeffectplus/shooting/layout/'
                  'PictureEffectPlusOptionMenuLayout;->mSelectedItemId:'
                  'Ljava/lang/String;\n'
                  '    invoke-static {v0, v1}, Lorg/hongen/sonylutprobe/'
                  'SuperEventLog;->logMenuValue(Ljava/lang/String;'
                  'Ljava/lang/String;)V\n')
        text = text.replace(method.group(),
                            body.replace('    .prologue\n', inject, 1), 1)
    path.write_text(text, encoding='utf-8')
