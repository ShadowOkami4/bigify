// SPDX-License-Identifier: GPL-3.0-or-later
#pragma once

#include <QtQml/QQmlEngine>
#include <QtCore/QString>

// Give every network access manager the QML engine creates (cover art,
// artist images) a shared on-disk HTTP cache in `dir`, so artwork shown
// before loads from disk on the next launch instead of the network.
// Must be called before the engine loads any QML.
void bigifyInstallNetworkCache(QQmlEngine &engine, const QString &dir);
