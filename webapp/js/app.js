/**
 * Smart Parking Reservation System - Client Scripts
 */

document.addEventListener('DOMContentLoaded', function () {
    // 1. Auto dismiss alerts after 6 seconds
    const alerts = document.querySelectorAll('.smart-alert');
    alerts.forEach(function (alert) {
        setTimeout(function () {
            alert.style.transition = 'opacity 0.6s ease, transform 0.6s ease';
            alert.style.opacity = '0';
            alert.style.transform = 'translateY(-10px)';
            setTimeout(function () {
                alert.remove();
            }, 600);
        }, 6000);
    });

    // 2. Client-side Interactive Filter for Parking Slots
    const filterFloor = document.getElementById('filterFloor');
    const filterVehicle = document.getElementById('filterVehicle');
    const filterArea = document.getElementById('filterArea');
    const searchSlotInput = document.getElementById('searchSlotInput');
    const slotCards = document.querySelectorAll('.slot-card-item');

    function applySlotFilters() {
        if (!slotCards.length) return;

        const selectedFloor = filterFloor ? filterFloor.value.toLowerCase() : 'all';
        const selectedVehicle = filterVehicle ? filterVehicle.value.toLowerCase() : 'all';
        const selectedArea = filterArea ? filterArea.value.toLowerCase() : 'all';
        const searchKeyword = searchSlotInput ? searchSlotInput.value.trim().toLowerCase() : '';

        let visibleCount = 0;

        slotCards.forEach(function (card) {
            const cardFloor = (card.getAttribute('data-floor') || '').toLowerCase();
            const cardVehicle = (card.getAttribute('data-vehicle') || '').toLowerCase();
            const cardArea = (card.getAttribute('data-area') || '').toLowerCase();
            const cardNumber = (card.getAttribute('data-number') || '').toLowerCase();

            const matchFloor = (selectedFloor === 'all' || cardFloor === selectedFloor);
            const matchVehicle = (selectedVehicle === 'all' || cardVehicle === selectedVehicle);
            const matchArea = (selectedArea === 'all' || cardArea === selectedArea);
            const matchKeyword = (!searchKeyword || cardNumber.includes(searchKeyword) || cardArea.includes(searchKeyword));

            if (matchFloor && matchVehicle && matchArea && matchKeyword) {
                card.style.display = '';
                visibleCount++;
            } else {
                card.style.display = 'none';
            }
        });

        const counterEl = document.getElementById('visibleSlotsCount');
        if (counterEl) {
            counterEl.textContent = visibleCount;
        }

        const noResultsEl = document.getElementById('noSlotsFoundMessage');
        if (noResultsEl) {
            noResultsEl.style.display = visibleCount === 0 ? 'block' : 'none';
        }
    }

    if (filterFloor) filterFloor.addEventListener('change', applySlotFilters);
    if (filterVehicle) filterVehicle.addEventListener('change', applySlotFilters);
    if (filterArea) filterArea.addEventListener('change', applySlotFilters);
    if (searchSlotInput) searchSlotInput.addEventListener('input', applySlotFilters);

    // Floor navigation pill tabs
    const floorPills = document.querySelectorAll('.floor-tab-btn');
    floorPills.forEach(function (pill) {
        pill.addEventListener('click', function () {
            floorPills.forEach(p => p.classList.remove('active'));
            this.classList.add('active');
            const targetFloor = this.getAttribute('data-floor');
            if (filterFloor) {
                filterFloor.value = targetFloor;
                applySlotFilters();
            }
        });
    });

    // 3. Reservation Form Validation
    const reserveForm = document.getElementById('reserveSlotForm');
    if (reserveForm) {
        const dateInput = document.getElementById('reservationDate');
        const startTimeInput = document.getElementById('startTime');
        const endTimeInput = document.getElementById('endTime');
        const errorContainer = document.getElementById('clientReserveError');

        // Set min date to today
        if (dateInput && !dateInput.value) {
            const today = new Date().toISOString().split('T')[0];
            dateInput.min = today;
            dateInput.value = today;
        }

        reserveForm.addEventListener('submit', function (e) {
            if (errorContainer) errorContainer.style.display = 'none';

            const dateVal = dateInput ? dateInput.value : '';
            const startVal = startTimeInput ? startTimeInput.value : '';
            const endVal = endTimeInput ? endTimeInput.value : '';

            if (!dateVal || !startVal || !endVal) {
                showError('Please specify date, start time, and end time.');
                e.preventDefault();
                return;
            }

            // Check end > start
            if (endVal <= startVal) {
                showError('End time must be after start time.');
                e.preventDefault();
                return;
            }

            // Check past time if today
            const now = new Date();
            const todayStr = now.toISOString().split('T')[0];
            if (dateVal === todayStr) {
                const currentHourMin = String(now.getHours()).padStart(2, '0') + ':' + String(now.getMinutes()).padStart(2, '0');
                if (startVal < currentHourMin) {
                    showError('Reservation start time cannot be in the past.');
                    e.preventDefault();
                    return;
                }
            }
        });

        function showError(msg) {
            if (errorContainer) {
                errorContainer.textContent = msg;
                errorContainer.style.display = 'block';
                errorContainer.scrollIntoView({ behavior: 'smooth', block: 'center' });
            } else {
                alert(msg);
            }
        }
    }
});
