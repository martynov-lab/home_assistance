package com.martynovlab.home_assistance

import android.content.Context
import android.net.nsd.NsdManager
import android.net.nsd.NsdServiceInfo
import android.os.Handler
import android.os.Looper
import java.net.Inet6Address
import java.util.concurrent.atomic.AtomicBoolean

/** Finds the meteo station by its mDNS service `_meteo._tcp`. */
class StationDiscovery(context: Context) {
    private val nsd = context.getSystemService(Context.NSD_SERVICE) as NsdManager
    private val main = Handler(Looper.getMainLooper())

    /** Calls [onResult] on the main thread with `host` or `host:port`, or null on timeout. */
    fun discover(timeoutMs: Long, onResult: (String?) -> Unit) {
        val done = AtomicBoolean(false)
        lateinit var listener: NsdManager.DiscoveryListener
        lateinit var timeout: Runnable

        fun finish(address: String?) {
            if (!done.compareAndSet(false, true)) return
            main.removeCallbacks(timeout)
            try {
                nsd.stopServiceDiscovery(listener)
            } catch (_: IllegalArgumentException) {
                // Discovery never started.
            }
            main.post { onResult(address) }
        }

        timeout = Runnable { finish(null) }
        listener = object : NsdManager.DiscoveryListener {
            override fun onDiscoveryStarted(serviceType: String) = Unit
            override fun onDiscoveryStopped(serviceType: String) = Unit
            override fun onStopDiscoveryFailed(serviceType: String, errorCode: Int) = Unit
            override fun onServiceLost(service: NsdServiceInfo) = Unit
            override fun onStartDiscoveryFailed(serviceType: String, errorCode: Int) = finish(null)
            override fun onServiceFound(service: NsdServiceInfo) {
                resolve(service) { address -> if (address != null) finish(address) }
            }
        }
        main.postDelayed(timeout, timeoutMs)
        nsd.discoverServices(SERVICE_TYPE, NsdManager.PROTOCOL_DNS_SD, listener)
    }

    @Suppress("DEPRECATION")
    private fun resolve(service: NsdServiceInfo, onResolved: (String?) -> Unit) {
        nsd.resolveService(service, object : NsdManager.ResolveListener {
            override fun onResolveFailed(info: NsdServiceInfo, errorCode: Int) = onResolved(null)
            override fun onServiceResolved(info: NsdServiceInfo) = onResolved(addressOf(info))
        })
    }

    @Suppress("DEPRECATION")
    private fun addressOf(info: NsdServiceInfo): String? {
        val host = info.host ?: return null
        val name = if (host is Inet6Address) "[${host.hostAddress?.substringBefore('%')}]" else host.hostAddress
        return if (info.port == HTTP_PORT) name else "$name:${info.port}"
    }

    private companion object {
        const val SERVICE_TYPE = "_meteo._tcp"
        const val HTTP_PORT = 80
    }
}
