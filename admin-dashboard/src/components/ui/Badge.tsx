import clsx from 'clsx';
import type { PlaceStatus, SubmissionStatus, UserStatus } from '../../types';

type StatusVariant = PlaceStatus | SubmissionStatus | UserStatus | 'published' | 'under-review' | 'changes-requested';

interface Props {
  status: StatusVariant;
  noDot?: boolean;
}

const labelMap: Record<string, string> = {
  verified: 'Verified',
  pending: 'Pending',
  flagged: 'Flagged',
  draft: 'Draft',
  published: 'Published',
  under_review: 'Under Review',
  'under-review': 'Under Review',
  approved: 'Approved',
  rejected: 'Rejected',
  changes_requested: 'Changes Requested',
  'changes-requested': 'Changes Requested',
  active: 'Active',
  banned: 'Banned',
  suspended: 'Suspended',
};

const classMap: Record<string, string> = {
  verified: 'badge verified',
  pending: 'badge pending',
  flagged: 'badge flagged',
  draft: 'badge draft',
  published: 'badge published',
  under_review: 'badge under-review',
  'under-review': 'badge under-review',
  approved: 'badge approved',
  rejected: 'badge rejected',
  changes_requested: 'badge changes-requested',
  'changes-requested': 'badge changes-requested',
  active: 'badge active',
  banned: 'badge banned',
  suspended: 'badge suspended',
};

export default function Badge({ status, noDot }: Props) {
  const safeStatus = status || 'draft';
  const key = safeStatus.replace(/_/g, '-');
  const cls = classMap[safeStatus] ?? classMap[key] ?? 'badge draft';
  const label = labelMap[safeStatus] ?? labelMap[key] ?? safeStatus;
  return (
    <span className={clsx(cls, noDot && 'no-dot')}>
      {label}
    </span>
  );
}

interface CategoryBadgeProps { category: string }
export function CategoryBadge({ category }: CategoryBadgeProps) {
  const lower = (category || '').toLowerCase();
  let variant = 'default';
  if (lower.includes('historical') || lower.includes('fort') || lower.includes('palace') || lower.includes('mosque') || lower.includes('site')) variant = 'historical';
  else if (lower.includes('artifact')) variant = 'artifact';
  else if (lower.includes('landmark') || lower.includes('monument')) variant = 'landmark';
  else if (lower.includes('nature') || lower.includes('garden')) variant = 'nature';
  return <span className={`badge-category ${variant}`}>{category}</span>;
}
