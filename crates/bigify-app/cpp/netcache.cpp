// SPDX-License-Identifier: GPL-3.0-or-later
#include "bigify/cpp/netcache.h"

#include <QNetworkAccessManager>
#include <QNetworkDiskCache>
#include <QQmlNetworkAccessManagerFactory>

namespace {

class CachingFactory : public QQmlNetworkAccessManagerFactory
{
public:
    explicit CachingFactory(QString dir) : m_dir(std::move(dir)) {}

    QNetworkAccessManager *create(QObject *parent) override
    {
        auto *nam = new QNetworkAccessManager(parent);
        // Each manager (one per loader thread) gets its own cache object on
        // the same directory; QNetworkDiskCache handles concurrent files.
        auto *cache = new QNetworkDiskCache(nam);
        cache->setCacheDirectory(m_dir);
        // Covers are ~50-150 KB; 256 MiB keeps a large library warm without
        // filling a handheld's disk.
        cache->setMaximumCacheSize(256LL * 1024 * 1024);
        nam->setCache(cache);
        return nam;
    }

private:
    QString m_dir;
};

} // namespace

void bigifyInstallNetworkCache(QQmlEngine &engine, const QString &dir)
{
    // The engine does not take ownership; the factory lives for the process.
    static CachingFactory *factory = nullptr;
    if (!factory)
        factory = new CachingFactory(dir);
    engine.setNetworkAccessManagerFactory(factory);
}
