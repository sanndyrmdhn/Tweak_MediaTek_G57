#!/system/bin/sh
# Target: MediaTek Mali-G57 devices, Android 12+ (SDK >= 31)
SDK=$(getprop ro.build.version.sdk)
[ -n "$SDK" ] && [ "$SDK" -ge 31 ] 2>/dev/null || exit 0

while [ "$(getprop sys.boot_completed)" != "1" ]; do
    sleep 3
done

# Helper: write only if node exists and is writable
w() {
    [ -w "$2" ] && echo "$1" > "$2" 2>/dev/null
}

# Auto-detect Mali GPU sysfs path
MALI=""
for path in /sys/devices/platform/13000000.mali /sys/class/misc/mali0/device; do
    if [ -d "$path" ]; then
        MALI="$path"
        break
    fi
done

if [ -n "$MALI" ]; then
    w always_on "$MALI/power_policy"
    w 1 "$MALI/js_ctx_scheduling_mode"
    w 25 "$MALI/dvfs_period"
    w 25 "$MALI/js_scheduling_period"
    w 5000 "$MALI/soft_job_timeout"
    w 3000 "$MALI/reset_timeout"
    w "32768 32768 32768 32768 32768 32768 32768 32768 32768 32768 32768 32768 32768 32768 32768 32768" "$MALI/mem_pool_max_size"
    w "64 64 64 64 64 64 64 64 64 64 64 64 64 64 64 64" "$MALI/lp_mem_pool_max_size"
    w none "$MALI/scheduling/serialize_jobs"
fi

# Kernel CPU Scheduler Tweaks (gaming profile for Mali-G57)
w 0 /proc/sys/kernel/sched_child_runs_first
w 0 /proc/sys/kernel/sched_energy_aware
w 0 /proc/sys/kernel/sched_cstate_aware
w 8000000 /proc/sys/kernel/sched_latency_ns
w 1000000 /proc/sys/kernel/sched_min_granularity_ns
w 1500000 /proc/sys/kernel/sched_wakeup_granularity_ns
w 50000 /proc/sys/kernel/sched_migration_cost_ns
w 1000000 /proc/sys/kernel/sched_rt_period_us
w 950000 /proc/sys/kernel/sched_rt_runtime_us
w 1 /proc/sys/kernel/sched_sync_hint_enable
w 1024 /proc/sys/kernel/sched_util_clamp_max
w 32 /proc/sys/kernel/sched_nr_migrate
