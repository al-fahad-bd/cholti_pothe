// ─── Historical Place ──────────────────────────────────────────────────────────
export type PlaceStatus = 'verified' | 'pending' | 'flagged' | 'draft';
export type PlaceCategory =
  | 'Mosque'
  | 'Fort'
  | 'Palace'
  | 'Temple'
  | 'Church'
  | 'Mosque & Architecture'
  | 'Archaeological Site'
  | 'Monument'
  | 'Museum'
  | 'Landmark'
  | 'Artifact'
  | 'Nature'
  | 'Historical Site';

export interface PlaceImage {
  id: string;
  url: string;
  type: 'archival' | 'modern';
  year?: string;
  yearEn?: string;
  caption?: string;
}

export interface HistoricalPlace {
  id: string;
  placeId: string; // e.g. PL-2941
  name: string;
  nameEn: string;
  descriptionBn: string;
  descriptionEn?: string;
  district: string;
  districtBn?: string;
  division: string;
  country: string;
  location: string; // human-readable (English)
  locationBn?: string; // human-readable (Bangla)
  latitude: number;
  longitude: number;
  category: PlaceCategory;
  categoryBn?: string;
  historicalImportance: string; // English
  historicalImportanceBn?: string; // Bangla
  constructionYear: string; // Bangla
  constructionYearEn?: string; // English
  conditionNotes?: string; // Bangla
  conditionNotesEn?: string; // English
  images: PlaceImage[];
  sourceReferences: string[];
  status: PlaceStatus;
  tags: string[];
  tagsBn?: string[];
  audioGuideUrl?: string;
  audioGuideName?: string;
  galleryImages?: string[];
  createdAt: string;
  updatedAt: string;
}

// ─── Submission ────────────────────────────────────────────────────────────────
export type SubmissionStatus =
  | 'pending'
  | 'under_review'
  | 'approved'
  | 'rejected'
  | 'changes_requested';

export type SubmissionPriority = 'high' | 'medium' | 'low';

export interface Contributor {
  id: string;
  name: string;
  username: string;
  email: string;
  avatarUrl?: string;
  initials: string;
  color: string;
  role: string; // e.g. "Verified Local Guide"
  totalSubmissions: number;
  approvedSubmissions: number;
}

export interface ReviewNote {
  id: string;
  reviewerId: string;
  reviewerName: string;
  note: string;
  createdAt: string;
}

export interface Submission {
  id: string;
  placeId?: string;
  contributor: Contributor;
  placeName: string;
  placeDescription: string;
  location: string;
  latitude: number;
  longitude: number;
  category: PlaceCategory;
  categoryLabel: string;
  images: PlaceImage[];
  status: SubmissionStatus;
  priority: SubmissionPriority;
  submittedAt: string;
  reviewedAt?: string;
  reviewedBy?: string;
  reviewNotes: ReviewNote[];
  moderatorNote?: string;
  district: string;
  division: string;
}

// ─── User ──────────────────────────────────────────────────────────────────────
export type UserStatus = 'active' | 'banned' | 'pending' | 'suspended';
export type UserRole = 'super_admin' | 'admin' | 'moderator' | 'contributor' | 'explorer' | 'curator';

export interface User {
  id: string;
  name: string;
  email: string;
  username: string;
  avatarUrl?: string;
  initials: string;
  color: string;
  role: UserRole;
  status: UserStatus;
  joinDate: string;
  lastActive: string;
  totalSubmissions: number;
  approvedSubmissions: number;
  isPremium: boolean;
  avgEngagement: string;
}

// ─── Activity Log ──────────────────────────────────────────────────────────────
export type ActivityType =
  | 'verify'
  | 'flag'
  | 'update'
  | 'approve'
  | 'reject'
  | 'register'
  | 'delete'
  | 'create';

export interface ActivityLog {
  id: string;
  type: ActivityType;
  actor: string;
  actorRole?: string;
  subject: string;
  subjectId?: string;
  description: string;
  timestamp: string;
}

// ─── Settings ──────────────────────────────────────────────────────────────────
export interface AppSettings {
  general: {
    appName: string;
    appDescription: string;
    contactEmail: string;
    contactPhone: string;
    websiteUrl: string;
  };
  notifications: {
    emailOnNewSubmission: boolean;
    emailOnApproval: boolean;
    emailOnRejection: boolean;
    pushNotifications: boolean;
    weeklyDigest: boolean;
  };
  moderation: {
    autoApproveVerifiedContributors: boolean;
    requireImagesForSubmission: boolean;
    minDescriptionLength: number;
    maxPendingPerUser: number;
    aiScreeningEnabled: boolean;
  };
  features: {
    userSubmissions: boolean;
    mapView: boolean;
    offlineMode: boolean;
    socialSharing: boolean;
    contributorBadges: boolean;
    historicalComparison: boolean;
  };
}

// ─── Dashboard Stats ───────────────────────────────────────────────────────────
export interface DashboardStats {
  totalPlaces: number;
  totalPlacesDelta: string;
  activeUsers: number;
  activeUsersDelta: string;
  pendingReview: number;
  pendingUrgent: boolean;
  systemAlerts: number;
  newRegistrations24h: number;
  flaggedUsers: number;
  totalSubmissions: number;
  approvedSubmissions: number;
  rejectedSubmissions: number;
  avgReviewTime: string;
  topContributorRegion: string;
  topContributorRegionCount: number;
}
