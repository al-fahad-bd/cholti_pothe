import { useState, useMemo } from 'react';
import { useNavigate } from 'react-router-dom';
import { Filter, Bot } from 'lucide-react';
import StatCard from '../../components/ui/StatCard';
import Avatar from '../../components/ui/Avatar';
import { CategoryBadge } from '../../components/ui/Badge';
import Pagination from '../../components/ui/Pagination';
import EmptyState from '../../components/ui/EmptyState';
import { mockSubmissions, submissionStats } from '../../data/mockSubmissions';
import { usePagination } from '../../hooks/usePagination';
import { useDebounce } from '../../hooks/useDebounce';
import { format } from 'date-fns';
import { Clock, MapPin, Users } from 'lucide-react';

export default function SubmissionQueuePage() {
  const navigate = useNavigate();
  const [statusFilter, setStatusFilter] = useState<string>('all');
  const [search, setSearch] = useState('');
  const debouncedSearch = useDebounce(search, 250);

  const filtered = useMemo(() => {
    return mockSubmissions.filter(s => {
      const matchStatus = statusFilter === 'all' || s.status === statusFilter;
      const matchSearch = !debouncedSearch ||
        s.placeName.toLowerCase().includes(debouncedSearch.toLowerCase()) ||
        s.contributor.name.toLowerCase().includes(debouncedSearch.toLowerCase());
      return matchStatus && matchSearch;
    });
  }, [statusFilter, debouncedSearch]);

  const { page, totalPages, paginated, goTo } = usePagination(filtered, 6);

  return (
    <div>
      <div className="page-header">
        <div>
          <h1 className="page-title">Pending Submissions</h1>
          <p className="page-subtitle">Review and manage content contributions from the community.</p>
        </div>
        {/* Reviewers online */}
        <div className="reviewers-online">
          <div className="reviewer-avatars">
            {[{ initials: 'AZ', color: '#5B5FCF' }, { initials: 'NK', color: '#10B981' }, { initials: 'RK', color: '#F59E0B' }].map((r, i) => (
              <div key={i} className="avatar-initials avatar-sm" style={{ background: r.color }}>{r.initials}</div>
            ))}
          </div>
          <span className="reviewers-label">
            <span style={{ color: 'var(--success)', fontWeight: 700 }}>{submissionStats.reviewersOnline}</span> reviewers online
          </span>
        </div>
      </div>

      {/* Stats */}
      <div className="stats-grid stats-grid-3" style={{ marginBottom: 20 }}>
        <StatCard icon={<Users size={17} />} iconVariant="purple" label="Total Pending" value={submissionStats.totalPending} delta="+12% vs last week" deltaVariant="up" />
        <StatCard icon={<Clock size={17} />} iconVariant="sky" label="Avg. Review Time" value={submissionStats.avgReviewTime} sub="Target: < 6.0h" />
        <StatCard icon={<MapPin size={17} />} iconVariant="green" label="Top Contributor Region" value={submissionStats.topContributorRegion} sub={`${submissionStats.topContributorRegionCount} submissions this month`} />
      </div>

      {/* Table */}
      <div className="table-wrapper">
        <div className="table-toolbar">
          <div className="table-toolbar-left">
            <button className="btn btn-secondary btn-sm"><Filter size={12} /> Filter</button>
            <select
              className="form-input form-select"
              style={{ width: 'auto', padding: '6px 32px 6px 10px', fontSize: 12.5 }}
              value={statusFilter}
              onChange={e => { setStatusFilter(e.target.value); goTo(1); }}
            >
              <option value="all">All Status</option>
              <option value="pending">Pending</option>
              <option value="under_review">Under Review</option>
              <option value="approved">Approved</option>
              <option value="rejected">Rejected</option>
              <option value="changes_requested">Changes Requested</option>
            </select>
            <input
              className="form-input"
              style={{ width: 180, fontSize: 12.5, padding: '6px 10px' }}
              placeholder="Search submissions…"
              value={search}
              onChange={e => { setSearch(e.target.value); goTo(1); }}
            />
          </div>
          <span className="toolbar-count">Showing {Math.min((page-1)*6+1, filtered.length)}–{Math.min(page*6, filtered.length)} of {filtered.length} results</span>
        </div>

        {paginated.length === 0 ? (
          <EmptyState title="No submissions found" sub="Try changing the status filter or search query." />
        ) : (
          <table>
            <thead>
              <tr>
                <th>Submitter</th>
                <th>Place Name</th>
                <th>Category</th>
                <th>Date Submitted</th>
                <th>Priority</th>
                <th>Action</th>
              </tr>
            </thead>
            <tbody>
              {paginated.map(sub => (
                <tr key={sub.id}>
                  <td>
                    <div style={{ display: 'flex', alignItems: 'center', gap: 10 }}>
                      <Avatar name={sub.contributor.name} initials={sub.contributor.initials} color={sub.contributor.color} size="sm" />
                      <div>
                        <div style={{ fontWeight: 600, fontSize: 13.5 }}>{sub.contributor.name}</div>
                        <div style={{ fontSize: 11.5, color: 'var(--text-muted)' }}>{sub.contributor.role}</div>
                      </div>
                    </div>
                  </td>
                  <td>
                    <div style={{ fontWeight: 600, fontSize: 13.5 }}>{sub.placeName}</div>
                    <div style={{ fontSize: 11.5, color: 'var(--text-muted)' }}>{sub.categoryLabel}</div>
                  </td>
                  <td><CategoryBadge category={sub.categoryLabel} /></td>
                  <td style={{ color: 'var(--text-secondary)', fontSize: 12.5 }}>
                    <div>{format(new Date(sub.submittedAt), 'yyyy-MM-dd')}</div>
                    <div>{format(new Date(sub.submittedAt), 'HH:mm')}</div>
                  </td>
                  <td>
                    <span className={`priority-dot ${sub.priority}`}>
                      {sub.priority.charAt(0).toUpperCase() + sub.priority.slice(1)}
                    </span>
                  </td>
                  <td>
                    <button className="btn btn-primary btn-sm" onClick={() => navigate(`/submission-queue/${sub.id}`)}>
                      Review
                    </button>
                  </td>
                </tr>
              ))}
            </tbody>
          </table>
        )}

        <div className="table-footer">
          <span className="table-footer-text">Page {page} of {totalPages}</span>
          <Pagination page={page} totalPages={totalPages} onGoTo={goTo} />
        </div>
      </div>

      {/* Bottom panels */}
      <div style={{ display: 'grid', gridTemplateColumns: '1fr 1fr', gap: 20, marginTop: 20 }}>
        {/* AI automation */}
        <div style={{ background: 'linear-gradient(135deg, #5B5FCF 0%, #7C3AED 100%)', borderRadius: 'var(--radius-lg)', padding: 24, display: 'flex', alignItems: 'center', justifyContent: 'space-between', gap: 20 }}>
          <div>
            <div style={{ color: '#fff', fontWeight: 700, fontSize: 15, marginBottom: 6 }}>Automate Repetitive Reviews?</div>
            <div style={{ color: 'rgba(255,255,255,0.8)', fontSize: 12.5, lineHeight: 1.5 }}>Enable AI-assisted screening for common duplicates and low-quality images to speed up your workflow.</div>
          </div>
          <button className="btn" style={{ background: '#fff', color: 'var(--primary)', fontWeight: 700, whiteSpace: 'nowrap', flexShrink: 0 }}>
            <Bot size={14} /> Configure AI
          </button>
        </div>

        {/* Weekly report */}
        <div className="card" style={{ display: 'flex', alignItems: 'center', justifyContent: 'space-between', gap: 20 }}>
          <div>
            <div style={{ fontWeight: 700, fontSize: 14.5, marginBottom: 4 }}>Weekly Impact Report</div>
            <div style={{ fontSize: 12.5, color: 'var(--text-muted)', lineHeight: 1.5 }}>See how your review activity helped grow the Cholti Pothe database this week.</div>
          </div>
          <button className="btn btn-ghost btn-sm" style={{ color: 'var(--primary)', fontWeight: 700, flexShrink: 0 }}>
            View Report →
          </button>
        </div>
      </div>
    </div>
  );
}
