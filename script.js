// IP Lookup Tool - Main JavaScript

// DOM Elements
const ipAddressElement = document.getElementById('ipAddress');
const cityElement = document.getElementById('city');
const countryElement = document.getElementById('country');
const ispElement = document.getElementById('isp');
const timezoneElement = document.getElementById('timezone');
const latitudeElement = document.getElementById('latitude');
const longitudeElement = document.getElementById('longitude');

// API endpoints (free, no API key required)
const API_ENDPOINTS = [
    'https://api.ipify.org?format=json',  // Get IP only
    'https://ipapi.co/json/',             // Get IP and location details
    'https://api.ipgeolocation.io/ipgeo?apiKey=free' // Backup API
];

// Initialize the tool
document.addEventListener('DOMContentLoaded', function() {
    fetchIPInfo();
});

// Main function to fetch IP information
async function fetchIPInfo() {
    showLoading();

    try {
        // First, get the IP address
        const ipResponse = await fetch('https://api.ipify.org?format=json');
        if (!ipResponse.ok) throw new Error('Failed to fetch IP address');

        const ipData = await ipResponse.json();
        const ipAddress = ipData.ip;

        // Then get detailed information
        const detailsResponse = await fetch(`https://ipapi.co/${ipAddress}/json/`);
        if (!detailsResponse.ok) throw new Error('Failed to fetch IP details');

        const details = await detailsResponse.json();

        // Display the information
        displayIPInfo(details);

    } catch (error) {
        console.error('Error fetching IP info:', error);
        showError('Unable to fetch IP information. Please try again later.');
    }
}

// Display IP information
function displayIPInfo(data) {
    // IP Address
    if (data.ip) {
        ipAddressElement.textContent = data.ip;
        ipAddressElement.classList.remove('loading', 'error');
    } else {
        ipAddressElement.textContent = 'Unknown';
    }

    // City
    if (data.city) {
        cityElement.textContent = data.city;
    } else {
        cityElement.textContent = 'Not available';
    }

    // Country
    if (data.country_name) {
        countryElement.textContent = `${data.country_name} (${data.country_code || ''})`;
    } else {
        countryElement.textContent = 'Not available';
    }

    // ISP
    if (data.org) {
        ispElement.textContent = data.org;
    } else {
        ispElement.textContent = 'Not available';
    }

    // Timezone
    if (data.timezone) {
        timezoneElement.textContent = data.timezone;
    } else {
        timezoneElement.textContent = 'Not available';
    }

    // Latitude
    if (data.latitude) {
        latitudeElement.textContent = data.latitude.toFixed(4);
    } else {
        latitudeElement.textContent = 'Not available';
    }

    // Longitude
    if (data.longitude) {
        longitudeElement.textContent = data.longitude.toFixed(4);
    } else {
        longitudeElement.textContent = 'Not available';
    }

    // Remove loading state
    hideLoading();
}

// Show loading state
function showLoading() {
    const elements = [
        ipAddressElement,
        cityElement,
        countryElement,
        ispElement,
        timezoneElement,
        latitudeElement,
        longitudeElement
    ];

    elements.forEach(el => {
        el.classList.add('loading');
    });
}

// Hide loading state
function hideLoading() {
    const elements = [
        ipAddressElement,
        cityElement,
        countryElement,
        ispElement,
        timezoneElement,
        latitudeElement,
        longitudeElement
    ];

    elements.forEach(el => {
        el.classList.remove('loading');
    });
}

// Show error message
function showError(message) {
    ipAddressElement.textContent = 'Error';
    ipAddressElement.classList.add('error');

    const elements = [
        cityElement,
        countryElement,
        ispElement,
        timezoneElement,
        latitudeElement,
        longitudeElement
    ];

    elements.forEach(el => {
        el.textContent = 'Error';
        el.classList.add('error');
    });

    hideLoading();

    // Show alert
    alert(message);
}

// Refresh IP information
function refreshIP() {
    fetchIPInfo();
}

// Additional utility functions

// Format number with commas
function formatNumber(num) {
    return num.toString().replace(/\B(?=(\d{3})+(?!\d))/g, ",");
}

// Validate IP address format
function isValidIP(ip) {
    const ipPattern = /^(?:(?:25[0-5]|2[0-4][0-9]|[01]?[0-9][0-9]?)\.){3}(?:25[0-5]|2[0-4][0-9]|[01]?[0-9][0-9]?)$/;
    return ipPattern.test(ip);
}

// Get browser information (for future features)
function getBrowserInfo() {
    const ua = navigator.userAgent;
    let browserName = "Unknown";

    if (ua.indexOf("Chrome") > -1) {
        browserName = "Chrome";
    } else if (ua.indexOf("Safari") > -1) {
        browserName = "Safari";
    } else if (ua.indexOf("Firefox") > -1) {
        browserName = "Firefox";
    } else if (ua.indexOf("MSIE") > -1 || ua.indexOf("Trident/") > -1) {
        browserName = "Internet Explorer";
    }

    return browserName;
}

// Get device type
function getDeviceType() {
    const width = window.innerWidth;
    if (width < 768) {
        return 'Mobile';
    } else if (width < 1024) {
        return 'Tablet';
    } else {
        return 'Desktop';
    }
}

// Log analytics (for future integration)
function logEvent(eventName, data = {}) {
    console.log(`Event: ${eventName}`, data);
    // Future: Send to Google Analytics or other analytics service
}

// Track page view
function trackPageView() {
    logEvent('page_view', {
        page: 'ip-lookup',
        device: getDeviceType(),
        browser: getBrowserInfo(),
        timestamp: new Date().toISOString()
    });
}

// Track IP lookup
function trackIPLookup(ipData) {
    logEvent('ip_lookup', {
        ip: ipData.ip,
        country: ipData.country_name,
        city: ipData.city,
        device: getDeviceType(),
        timestamp: new Date().toISOString()
    });
}

// Initialize tracking
trackPageView();

// Add error handling for network errors
window.addEventListener('offline', function() {
    showError('You appear to be offline. Please check your internet connection.');
});

window.addEventListener('online', function() {
    // Auto-refresh when coming back online
    refreshIP();
});

// Add keyboard shortcut for refresh
document.addEventListener('keydown', function(e) {
    if (e.key === 'r' && (e.ctrlKey || e.metaKey)) {
        // Allow browser refresh with Ctrl/Cmd + R
        return;
    }
    if (e.key === 'r' && !e.ctrlKey && !e.metaKey) {
        // Custom refresh with just 'r' key
        e.preventDefault();
        refreshIP();
    }
});

// Service Worker registration for offline support (optional)
if ('serviceWorker' in navigator) {
    window.addEventListener('load', function() {
        // Future: Register service worker for offline functionality
        // navigator.serviceWorker.register('/sw.js').then(function(registration) {
        //     console.log('ServiceWorker registration successful');
        // }).catch(function(err) {
        //     console.log('ServiceWorker registration failed: ', err);
        // });
    });
}

// Export functions for potential external use
window.IPLookupTool = {
    refreshIP: refreshIP,
    fetchIPInfo: fetchIPInfo,
    getBrowserInfo: getBrowserInfo,
    getDeviceType: getDeviceType
};

console.log('IP Lookup Tool loaded successfully');
console.log('Press "R" to refresh IP information');
