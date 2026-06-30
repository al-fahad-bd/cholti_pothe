import type { ActivityLog, DashboardStats, AppSettings } from '../types';

export const mockActivityLogs: ActivityLog[] = [
  { id: 'a1', type: 'verify', actor: 'Admin Zahir', subject: 'Lalbagh Fort', subjectId: 'PL-5512', description: 'Admin Zahir verified Lalbagh Fort expansion details.', timestamp: '2024-01-23T11:00:00Z' },
  { id: 'a2', type: 'flag', actor: 'System', subject: 'PL-9882', subjectId: 'PL-9882', description: 'System auto-flagged PL-9882 for invalid coordinates.', timestamp: '2024-01-23T09:00:00Z' },
  { id: 'a3', type: 'update', actor: 'Contributor Anika', subject: 'Mahasthangarh', description: 'Contributor Anika updated description for Mahasthangarh.', timestamp: '2024-01-22T14:00:00Z' },
  { id: 'a4', type: 'approve', actor: 'Admin Karim', subject: '12 submissions', description: 'Admin Karim approved 12 new pending entries.', timestamp: '2024-01-21T10:00:00Z' },
  { id: 'a5', type: 'register', actor: 'System', subject: 'Elena Rodriguez', description: 'New user Elena Rodriguez registered and verified email.', timestamp: '2024-01-20T08:30:00Z' },
  { id: 'a6', type: 'reject', actor: 'Admin Zahir', subject: 'Duplicate Entry', subjectId: 'sub-006', description: 'Admin Zahir rejected duplicate Dhakeshwari Temple submission.', timestamp: '2024-01-19T14:00:00Z' },
  { id: 'a7', type: 'create', actor: 'Admin Karim', subject: 'Somapura Mahavihara', subjectId: 'PL-8820', description: 'Admin Karim added Somapura Mahavihara to the database.', timestamp: '2024-01-18T09:00:00Z' },
  { id: 'a8', type: 'verify', actor: 'Admin Zahir', subject: 'Sixty Dome Mosque', subjectId: 'PL-1052', description: 'Admin Zahir re-verified Sixty Dome Mosque coordinates.', timestamp: '2024-01-17T11:00:00Z' },
];

export const monthlySubmissions = [
  { month: 'Jul', submissions: 45, approved: 38 },
  { month: 'Aug', submissions: 62, approved: 51 },
  { month: 'Sep', submissions: 55, approved: 44 },
  { month: 'Oct', submissions: 80, approved: 65 },
  { month: 'Nov', submissions: 95, approved: 78 },
  { month: 'Dec', submissions: 110, approved: 88 },
  { month: 'Jan', submissions: 124, approved: 96 },
];

export const categoryDistribution = [
  { name: 'Mosque', value: 32, color: '#5B5FCF' },
  { name: 'Fort', value: 18, color: '#10B981' },
  { name: 'Temple', value: 15, color: '#F59E0B' },
  { name: 'Archaeological', value: 22, color: '#EF4444' },
  { name: 'Landmark', value: 13, color: '#7C3AED' },
];

export const dashboardStats: DashboardStats = {
  totalPlaces: 1284,
  totalPlacesDelta: '+12.5%',
  activeUsers: 45200,
  activeUsersDelta: '+3.1%',
  pendingReview: 18,
  pendingUrgent: true,
  systemAlerts: 2,
  newRegistrations24h: 124,
  flaggedUsers: 3,
  totalSubmissions: 1248,
  approvedSubmissions: 1106,
  rejectedSubmissions: 142,
  avgReviewTime: '4.2h',
  topContributorRegion: 'Old Dhaka',
  topContributorRegionCount: 42,
};

export const defaultSettings: AppSettings = {
  general: {
    appName: 'Cholti Pothe',
    appDescription: 'A crowd-sourced historical places discovery platform for Bangladesh and beyond.',
    contactEmail: 'admin@choltipothe.app',
    contactPhone: '+880 1700-000000',
    websiteUrl: 'https://choltipothe.app',
  },
  notifications: {
    emailOnNewSubmission: true,
    emailOnApproval: true,
    emailOnRejection: false,
    pushNotifications: true,
    weeklyDigest: true,
  },
  moderation: {
    autoApproveVerifiedContributors: false,
    requireImagesForSubmission: true,
    minDescriptionLength: 100,
    maxPendingPerUser: 5,
    aiScreeningEnabled: false,
  },
  features: {
    userSubmissions: true,
    mapView: true,
    offlineMode: false,
    socialSharing: true,
    contributorBadges: true,
    historicalComparison: true,
  },
};
