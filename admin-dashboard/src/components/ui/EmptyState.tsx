import type { ReactNode } from 'react';
import { Inbox } from 'lucide-react';

interface Props { title?: string; sub?: string; action?: ReactNode }
export default function EmptyState({ title = 'No results found', sub = 'Try adjusting your filters or search.', action }: Props) {
  return (
    <div className="empty-state">
      <Inbox size={48} className="empty-state-icon" />
      <div className="empty-state-title">{title}</div>
      <div className="empty-state-sub">{sub}</div>
      {action && <div style={{ marginTop: 16 }}>{action}</div>}
    </div>
  );
}
