// Firebase Cloud Messaging service worker (needed for web push notifications).
importScripts('https://www.gstatic.com/firebasejs/11.10.0/firebase-app-compat.js');
importScripts('https://www.gstatic.com/firebasejs/11.10.0/firebase-messaging-compat.js');

firebase.initializeApp({
  apiKey: 'AIzaSyAIPytks_k82wzLgbvm4IVZDkrFwSSvSpg',
  appId: '1:213413638616:web:2215ca5e9098741b4502ad',
  messagingSenderId: '213413638616',
  projectId: 'ky-trade-mark',
  authDomain: 'ky-trade-mark.firebaseapp.com',
  storageBucket: 'ky-trade-mark.firebasestorage.app',
});

firebase.messaging();
