package com.martynovlab.home_assistance

import android.content.Context
import androidx.work.Constraints
import androidx.work.ExistingPeriodicWorkPolicy
import androidx.work.ExistingWorkPolicy
import androidx.work.NetworkType
import androidx.work.OneTimeWorkRequestBuilder
import androidx.work.PeriodicWorkRequestBuilder
import androidx.work.WorkManager
import androidx.work.Worker
import androidx.work.WorkerParameters
import es.antonborri.home_widget.HomeWidgetPlugin
import org.json.JSONObject
import java.net.HttpURLConnection
import java.net.URL
import java.util.concurrent.TimeUnit

/** Polls the station `/state` in the background and redraws the widget. */
class MeteoRefreshWorker(context: Context, params: WorkerParameters) : Worker(context, params) {

    override fun doWork(): Result {
        val prefs = HomeWidgetPlugin.getData(applicationContext)
        val baseUrl = prefs.getString(MeteoWidgetData.BASE_URL, null) ?: return Result.success()
        return try {
            val state = JSONObject(fetch("$baseUrl/state"))
            MeteoWidgetData.save(prefs, state, System.currentTimeMillis())
            Result.success()
        } catch (error: Exception) {
            // The station is unreachable: keep the old readings until the next run.
            Result.success()
        } finally {
            MeteoWidgetProvider.updateAll(applicationContext)
        }
    }

    private fun fetch(url: String): String {
        val connection = URL(url).openConnection() as HttpURLConnection
        return try {
            connection.connectTimeout = TIMEOUT_MS
            connection.readTimeout = TIMEOUT_MS
            connection.inputStream.bufferedReader().use { it.readText() }
        } finally {
            connection.disconnect()
        }
    }

    companion object {
        private const val PERIODIC_WORK = "meteo_widget_periodic"
        private const val ONE_TIME_WORK = "meteo_widget_now"
        private const val TIMEOUT_MS = 6000

        /** WorkManager does not run periodic work more often than every 15 minutes. */
        private const val PERIOD_MINUTES = 15L

        private val constraints = Constraints.Builder()
            .setRequiredNetworkType(NetworkType.CONNECTED)
            .build()

        fun schedule(context: Context) {
            val request = PeriodicWorkRequestBuilder<MeteoRefreshWorker>(PERIOD_MINUTES, TimeUnit.MINUTES)
                .setConstraints(constraints)
                .build()
            WorkManager.getInstance(context)
                .enqueueUniquePeriodicWork(PERIODIC_WORK, ExistingPeriodicWorkPolicy.KEEP, request)
        }

        fun refreshNow(context: Context) {
            val request = OneTimeWorkRequestBuilder<MeteoRefreshWorker>()
                .setConstraints(constraints)
                .build()
            WorkManager.getInstance(context)
                .enqueueUniqueWork(ONE_TIME_WORK, ExistingWorkPolicy.REPLACE, request)
        }

        fun cancel(context: Context) {
            WorkManager.getInstance(context).cancelUniqueWork(PERIODIC_WORK)
        }
    }
}
