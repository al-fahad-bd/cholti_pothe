import { useEffect } from 'react';
import { BrowserRouter, Routes, Route, Navigate } from 'react-router-dom';
import { Toaster } from 'react-hot-toast';
import { signInAdminAnonymously } from './lib/firebase';
import AppLayout from './components/layout/AppLayout';
import OverviewPage from './pages/Overview/OverviewPage';
import HistoricalPlacesPage from './pages/HistoricalPlaces/HistoricalPlacesPage';
import AddEditPlaceForm from './pages/HistoricalPlaces/AddEditPlaceForm';
import SubmissionQueuePage from './pages/SubmissionQueue/SubmissionQueuePage';
import ReviewDetailPage from './pages/SubmissionQueue/ReviewDetailPage';
import UsersPage from './pages/Users/UsersPage';
import SettingsPage from './pages/Settings/SettingsPage';

export default function App() {
  useEffect(() => {
    signInAdminAnonymously().catch(console.error);
  }, []);

  return (
    <BrowserRouter>
      <Toaster
        position="top-right"
        toastOptions={{
          style: {
            borderRadius: '10px',
            border: '1px solid #E5E7EB',
            fontSize: '13.5px',
            fontFamily: 'Inter, sans-serif',
            boxShadow: '0 4px 16px rgba(0,0,0,0.10)',
          },
          success: { iconTheme: { primary: '#10B981', secondary: '#fff' } },
          error: { iconTheme: { primary: '#EF4444', secondary: '#fff' } },
        }}
      />
      <Routes>
        <Route element={<AppLayout />}>
          <Route index element={<OverviewPage />} />
          <Route path="historical-places" element={<HistoricalPlacesPage />} />
          <Route path="historical-places/new" element={<AddEditPlaceForm />} />
          <Route path="historical-places/:id/edit" element={<AddEditPlaceForm />} />
          <Route path="submission-queue" element={<SubmissionQueuePage />} />
          <Route path="submission-queue/:id" element={<ReviewDetailPage />} />
          <Route path="users" element={<UsersPage />} />
          <Route path="settings" element={<SettingsPage />} />
          {/* Catch-all redirect */}
          <Route path="*" element={<Navigate to="/" replace />} />
        </Route>
      </Routes>
    </BrowserRouter>
  );
}
