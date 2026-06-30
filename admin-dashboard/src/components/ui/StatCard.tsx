import type { ReactNode } from 'react';
import clsx from 'clsx';

interface Props {
  icon: ReactNode;
  iconVariant?: 'purple' | 'green' | 'red' | 'amber' | 'sky';
  label: string;
  value: string | number;
  delta?: string;
  deltaVariant?: 'up' | 'down' | 'urgent' | 'stable';
  sub?: string;
}

export default function StatCard({ icon, iconVariant = 'purple', label, value, delta, deltaVariant = 'up', sub }: Props) {
  return (
    <div className="stat-card">
      <div className="stat-card-top">
        <div className={clsx('stat-card-icon', iconVariant)}>{icon}</div>
        {delta && (
          <span className={clsx('stat-card-delta', deltaVariant)}>{delta}</span>
        )}
      </div>
      <div>
        <div className="stat-card-label">{label}</div>
        <div className="stat-card-value">{value}</div>
        {sub && <div className="stat-card-sub">{sub}</div>}
      </div>
    </div>
  );
}
