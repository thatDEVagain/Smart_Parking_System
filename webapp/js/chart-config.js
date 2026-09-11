/**
 * Chart.js configurations for Smart Parking Analytics
 */

function initOccupancyChart(canvasId, available, occupied, reserved, maintenance) {
    const ctx = document.getElementById(canvasId);
    if (!ctx) return;

    new Chart(ctx, {
        type: 'doughnut',
        data: {
            labels: ['Available', 'Occupied', 'Reserved', 'Maintenance'],
            datasets: [{
                data: [available, occupied, reserved, maintenance],
                backgroundColor: [
                    '#10B981', // Emerald green
                    '#3B82F6', // Blue
                    '#F59E0B', // Amber
                    '#EF4444'  // Rose
                ],
                borderWidth: 2,
                borderColor: '#0B132B'
            }]
        },
        options: {
            responsive: true,
            maintainAspectRatio: false,
            plugins: {
                legend: {
                    position: 'bottom',
                    labels: {
                        color: '#94A3B8',
                        font: { family: 'Plus Jakarta Sans', size: 12 },
                        padding: 16
                    }
                }
            },
            cutout: '72%'
        }
    });
}

function initTrendsChart(canvasId, labels, dataPoints) {
    const ctx = document.getElementById(canvasId);
    if (!ctx) return;

    new Chart(ctx, {
        type: 'bar',
        data: {
            labels: labels,
            datasets: [{
                label: 'Bookings',
                data: dataPoints,
                backgroundColor: 'rgba(0, 245, 212, 0.65)',
                borderColor: '#00F5D4',
                borderWidth: 1.5,
                borderRadius: 8
            }]
        },
        options: {
            responsive: true,
            maintainAspectRatio: false,
            scales: {
                y: {
                    beginAtZero: true,
                    ticks: { color: '#64748B', stepSize: 1 },
                    grid: { color: 'rgba(255, 255, 255, 0.05)' }
                },
                x: {
                    ticks: { color: '#64748B' },
                    grid: { display: false }
                }
            },
            plugins: {
                legend: { display: false }
            }
        }
    });
}

function initVehicleDistributionChart(canvasId, labels, counts) {
    const ctx = document.getElementById(canvasId);
    if (!ctx) return;

    new Chart(ctx, {
        type: 'pie',
        data: {
            labels: labels,
            datasets: [{
                data: counts,
                backgroundColor: ['#00B4D8', '#00F5D4', '#6366F1', '#EC4899'],
                borderWidth: 2,
                borderColor: '#0B132B'
            }]
        },
        options: {
            responsive: true,
            maintainAspectRatio: false,
            plugins: {
                legend: {
                    position: 'bottom',
                    labels: {
                        color: '#94A3B8',
                        font: { family: 'Plus Jakarta Sans', size: 12 },
                        padding: 12
                    }
                }
            }
        }
    });
}
